-- Run in a fresh Neovim process so loaded parsers cannot mask a failed upgrade.
local data = vim.fn.stdpath("data")
local site = data .. "/site"
vim.opt.runtimepath:prepend(site)
vim.opt.runtimepath:append(data .. "/lazy/nvim-treesitter")
vim.opt.runtimepath:append(data .. "/lazy/nvim-treesitter-textobjects")

dofile(vim.fn.stdpath("config") .. "/lua/config/blood.lua")

local ts = require("nvim-treesitter")
local parsers = require("nvim-treesitter.parsers")
vim.api.nvim_exec_autocmds("User", { pattern = "TSUpdate" })
local incomplete = {}

-- A missing revision aborts TSUpdate before it can update any language.
-- Query-only dependencies such as ecma have no parser or revision.
for _, lang in ipairs(ts.get_installed()) do
  local info = parsers[lang] and parsers[lang].install_info
  if info and info.revision then
    local revision = site .. "/parser-info/" .. lang .. ".revision"
    local parser = site .. "/parser/" .. lang .. ".so"
    if not vim.uv.fs_stat(revision) or not vim.uv.fs_stat(parser) then
      table.insert(incomplete, lang)
    end
  end
end

if #incomplete > 0 then
  print("Repairing Tree-sitter parsers: " .. table.concat(incomplete, ", "))
  assert(ts.install(incomplete, { force = true }):wait(600000), "Tree-sitter repair failed")
end

assert(ts.update(nil, { summary = true }):wait(600000), "Tree-sitter update failed")

local checked = 0
local failures = {}
for _, lang in ipairs(ts.get_installed("parsers")) do
  for _, name in ipairs({ "injections", "highlights", "textobjects", "indents", "folds", "locals" }) do
    local ok, query = pcall(vim.treesitter.query.get, lang, name)
    if not ok then
      table.insert(failures, lang .. "/" .. name .. ": " .. tostring(query))
    elseif query then
      checked = checked + 1
    end
  end
end

assert(#failures == 0, table.concat(failures, "\n"))
print(("Verified %d Tree-sitter queries"):format(checked))
