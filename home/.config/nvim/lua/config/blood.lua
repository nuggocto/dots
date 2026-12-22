-- Use the same grammar revision as Blood's Zed extension.
vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").blood = {
      install_info = {
        url = "https://github.com/anomalyco/tree-sitter-blood",
        revision = "53868306130cb4039580b2d12bf9d57684f93ab8",
        queries = "queries",
      },
    }
  end,
})

vim.filetype.add({ extension = { blood = "blood" } })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "blood",
  callback = function()
    vim.bo.commentstring = "// %s"
    vim.bo.expandtab = true
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
  end,
})
