-- Lazy restores plugins synchronously. Mason and Tree-sitter start separate jobs.
local function restore()
  vim.cmd("Lazy! restore")
  local lazy = require("lazy")
  lazy.load({ plugins = { "mason.nvim", "nvim-treesitter" } })

  local registry = require("mason-registry")
  local failed = {}
  registry:on("package:install:failed", function(pkg)
    failed[pkg.name] = true
  end)

  local ready = false
  registry.refresh(function()
    ready = true
  end)
  assert(vim.wait(90000, function() return ready end, 200), "Mason registry unavailable")

  local packages = registry.get_all_packages()
  local pending = {}
  local function finished()
    pending = {}
    for _, pkg in ipairs(packages) do
      if pkg:is_installing() then
        table.insert(pending, pkg.name)
      end
    end
    LazyVim.treesitter.get_installed(true)
    for _, lang in ipairs(LazyVim.opts("nvim-treesitter").ensure_installed or {}) do
      if not LazyVim.treesitter.have(lang) then
        table.insert(pending, lang)
      end
    end
    return #pending == 0
  end

  -- Let deferred plugin setup enqueue jobs before checking for completion.
  vim.wait(1500)
  if not vim.wait(600000, finished, 500) then
    error("Unfinished installs: " .. table.concat(pending, ", "))
  end
  for _, name in ipairs(LazyVim.opts("mason.nvim").ensure_installed or {}) do
    if not registry.get_package(name):is_installed() then
      failed[name] = true
    end
  end
  if next(failed) then
    error("Mason install failed: " .. table.concat(vim.tbl_keys(failed), ", "))
  end
end

local ok, message = pcall(restore)
if not ok then
  vim.api.nvim_err_writeln(tostring(message))
  vim.cmd("cquit 1")
end
vim.cmd("qa!")
