local packaged = {
  ["ansible-lint"] = "ansible-lint",
  ["bash-language-server"] = "bash-language-server",
  deno = "deno",
  ["dockerfile-language-server"] = "docker-langserver",
  gofumpt = "gofumpt",
  goimports = "goimports",
  ["golangci-lint"] = "golangci-lint",
  gopls = "gopls",
  ["lua-language-server"] = "lua-language-server",
  oxfmt = "oxfmt",
  oxlint = "oxlint",
  ruff = "ruff",
  shfmt = "shfmt",
  sqlfluff = "sqlfluff",
  stylua = "stylua",
  ["tailwindcss-language-server"] = "tailwindcss-language-server",
  tflint = "tflint",
  tsc = "tsc",
  ty = "ty",
  ["typescript-language-server"] = "typescript-language-server",
  ["yaml-language-server"] = "yaml-language-server",
  zls = "zls",
}

return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.PATH = "append"
      opts.ensure_installed = vim.tbl_filter(function(name)
        if name == "vtsls" or name == "tsc" then
          return false
        end
        local command = packaged[name]
        if name == "oxfmt" or name == "oxlint" then
          return vim.fn.executable(command) == 0
        end
        return not command or vim.fn.executable("/usr/bin/" .. command) == 0
      end, opts.ensure_installed or {})
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        astro = {
          mason = false,
          before_init = function(_, config)
            config.init_options = config.init_options or {}
            config.init_options.typescript = config.init_options.typescript or {}
            config.init_options.typescript.tsdk = "/usr/lib/node_modules/typescript/lib"
          end,
        },
        -- Keep Arch's TypeScript JavaScript API for Svelte/Astro. The native
        -- TypeScript 7 package is not a drop-in replacement for that library.
        ts_ls = { enabled = true, mason = false, cmd = { "/usr/bin/typescript-language-server", "--stdio" } },
        tsc = { enabled = false },
        tsgo = { enabled = false },
        vtsls = { enabled = false },
        bashls = { mason = false },
        clangd = { mason = false },
        dockerls = { mason = false },
        gopls = { mason = false },
        lua_ls = { mason = false },
        ols = { mason = false },
        ruff = { mason = false },
        rust_analyzer = { mason = false },
        -- The LazyVim Svelte extra looks for a Mason plugin for vtsls, which we disable.
        svelte = { mason = false },
        tailwindcss = { mason = false },
        ty = { mason = false },
        yamlls = { mason = false },
        zls = { mason = false },
      },
    },
  },
}
