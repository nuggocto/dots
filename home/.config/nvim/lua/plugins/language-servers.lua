return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = "nvim --clean -l " .. vim.fn.shellescape(vim.fn.stdpath("config") .. "/lua/config/update_parsers.lua"),
    opts = { ensure_installed = { "blood", "c", "cpp", "odin" } },
  },
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "astro-language-server",
        "debugpy",
        "docker-compose-language-service",
        "dockerfile-language-server",
        "elixir-ls",
        "helm-ls",
        "htmx-lsp",
        "js-debug-adapter",
        "kube-linter",
        "lua-language-server",
        "oxlint",
        "postgres-language-server",
        "ruff",
        "selene",
        "sqls",
        "svelte-language-server",
        "terraform-ls",
        "typescript-language-server",
        "ty",
        "yaml-language-server",
        "yamlfmt",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    init = function()
      vim.filetype.add({
        extension = {
          pgsql = "pgsql",
          psql = "pgsql",
        },
        filename = {
          ["compose.yaml"] = "yaml.docker-compose",
          ["compose.yml"] = "yaml.docker-compose",
          ["docker-compose.yaml"] = "yaml.docker-compose",
          ["docker-compose.yml"] = "yaml.docker-compose",
        },
      })
      vim.treesitter.language.register("sql", "pgsql")
    end,
    opts = {
      setup = {
        astro = function(server, opts)
          vim.lsp.config(server, opts)
          vim.lsp.enable(server)
          return true
        end,
      },
      servers = {
        -- Astro's Mason adapter currently selects its incompatible bundled TypeScript 7 SDK.
        astro = {
          mason = false,
          before_init = function(_, config)
            config.init_options = config.init_options or {}
            config.init_options.typescript = config.init_options.typescript or {}
            config.init_options.typescript.tsdk = vim.fn.stdpath("data")
              .. "/mason/packages/typescript-language-server/node_modules/typescript/lib"
          end,
        },
        blood = {
          enabled = vim.fn.executable("blood") == 1,
          mason = false,
          cmd = { "blood", "lsp" },
          filetypes = { "blood" },
          root_markers = { "workspace.blood", "package.blood" },
          workspace_required = true,
        },
        clangd = { mason = false },
        denols = {
          mason = false,
          root_dir = function(bufnr, on_dir)
            local root = vim.fs.root(bufnr, { "deno.json", "deno.jsonc" })
            if root then
              on_dir(root)
            end
          end,
          settings = {
            deno = {
              enable = true,
              lint = false,
            },
          },
        },
        gopls = { mason = false },
        expert = { enabled = false },
        htmx = {
          filetypes = { "html", "templ", "astro", "svelte", "typescriptreact", "javascriptreact" },
        },
        ols = { mason = false },
        oxlint = {
          mason = false,
          root_dir = function(bufnr, on_dir)
            local markers = { ".oxlintrc.json", ".oxlintrc.jsonc", "oxlint.config.ts" }
            local git = vim.fs.root(bufnr, ".git")
            -- Prefer a repository-wide config, then a local config. Use Oxlint's
            -- defaults in projects that have not added an Oxc config yet.
            local root = (git and vim.fs.root(git, markers))
              or vim.fs.root(bufnr, markers)
              or vim.fs.root(bufnr, { "package.json", ".git" })
            if root then
              on_dir(root)
            end
          end,
        },
        postgres_lsp = {
          filetypes = { "pgsql" },
          root_markers = { "postgres-language-server.jsonc", "postgrestools.jsonc", ".sqlfluff", ".git" },
          workspace_required = false,
        },
        sqls = { filetypes = { "sql" } },
        tsgo = { enabled = false },
        vtsls = { enabled = false },
        yamlls = { filetypes = { "yaml" } },
        zls = { mason = false },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.c = { "clang_format" }
      opts.formatters_by_ft.cpp = { "clang_format" }
      -- Native Oxfmt does not support component files; Deno is Arch-managed too.
      opts.formatters_by_ft.astro = { "deno_fmt" }
      opts.formatters_by_ft.svelte = { "deno_fmt" }
      opts.formatters_by_ft.vue = { "deno_fmt" }
      opts.formatters_by_ft.elixir = { "mix" }
      opts.formatters_by_ft.odin = { "odinfmt" }
      opts.formatters_by_ft.python = { "ruff_organize_imports", "ruff_format" }
      opts.formatters_by_ft.sql = { "sqlfluff_postgres" }
      opts.formatters_by_ft.pgsql = { "sqlfluff_postgres" }
      opts.formatters_by_ft.yaml = { "yamlfmt" }
      opts.formatters_by_ft["yaml.ansible"] = { "yamlfmt" }

      opts.formatters = opts.formatters or {}
      -- Use Oxfmt in file mode for consistent behavior across releases.
      -- Conform writes a temporary copy and reads back the formatted result.
      opts.formatters.oxfmt = {
        stdin = false,
        args = { "--write", "$FILENAME" },
      }
      opts.formatters.sqlfluff = {
        args = { "format", "--dialect=ansi", "-" },
        require_cwd = false,
      }
      opts.formatters.sqlfluff_postgres = {
        inherit = "sqlfluff",
        args = { "format", "--dialect=postgres", "-" },
        require_cwd = false,
      }
    end,
  },
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      local function add_linters(ft, names)
        opts.linters_by_ft[ft] = opts.linters_by_ft[ft] or {}
        for _, name in ipairs(names) do
          if not vim.tbl_contains(opts.linters_by_ft[ft], name) then
            table.insert(opts.linters_by_ft[ft], name)
          end
        end
      end

      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.lua = { "selene" }
      opts.linters_by_ft.sql = { "sqlfluff_postgres" }
      opts.linters_by_ft.pgsql = { "sqlfluff_postgres" }
      add_linters("terraform", { "terraform_validate", "tflint" })
      add_linters("tf", { "terraform_validate", "tflint" })
      opts.linters_by_ft["terraform-vars"] = { "tflint" }
      opts.linters_by_ft["yaml.ansible"] = { "ansible_lint" }

      opts.linters = opts.linters or {}
      opts.linters.selene = opts.linters.selene or {}
      opts.linters.selene.condition = function(ctx)
        return vim.fs.find({ "selene.toml" }, { path = ctx.filename, upward = true })[1] ~= nil
      end

      opts.linters.sqlfluff = opts.linters.sqlfluff or {}
      opts.linters.sqlfluff.args = { "lint", "--dialect=ansi", "--format=json", "-" }

      opts.linters.sqlfluff_postgres = {
        cmd = "sqlfluff",
        args = { "lint", "--dialect=postgres", "--format=json", "-" },
        stdin = true,
        ignore_exitcode = true,
        parser = function(output, bufnr)
          return require("lint.linters.sqlfluff").parser(output, bufnr)
        end,
      }
    end,
  },
}
