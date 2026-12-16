-- Colours come from ~/.config/themes/current/nvim.lua (written by ~/.local/bin/theme).
local config_dir = vim.env.XDG_CONFIG_HOME or (vim.env.HOME .. "/.config")
local theme_file = config_dir .. "/themes/current/nvim.lua"

local ok, spec = pcall(dofile, theme_file)
if ok and type(spec) == "table" then
  return spec
end

-- The standalone Neovim component keeps its full palette inside its own config.
return dofile(vim.fn.stdpath("config") .. "/lua/config/kanagawa-dragon.lua")
