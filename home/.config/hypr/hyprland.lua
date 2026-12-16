-- Hyprland configuration — standalone Arch Linux, no Omarchy.
-- Entry point: ~/.config/hypr/hyprland.lua

local home = os.getenv("HOME")
local config = os.getenv("XDG_CONFIG_HOME") or (home .. "/.config")
local hypr = config .. "/hypr/"

-- Match terminals, desktop launchers and systemd user services. Mise is opt-in.
hl.env("PATH", "/usr/local/sbin:/usr/local/bin:/usr/bin:" .. home .. "/.local/bin")
local editor = home .. "/.local/bin/zed-wait"
local launcher = io.open(editor, "r")
if launcher then
  launcher:close()
  hl.env("EDITOR", editor)
  hl.env("VISUAL", editor)
end

-- Values shared with the files below.
CONFIG_DIR = config
THEME_DIR = config .. "/themes/current"

-- Palette + mode ("dark" / "light") published by ~/.local/bin/theme.
local ok, palette = pcall(dofile, THEME_DIR .. "/hypr.lua")
if ok and type(palette) == "table" then
  THEME = palette
else
  THEME = {
    mode = "dark",
    background = "#181616",
    foreground = "#c5c9c5",
    accent = "#8ba4b0",
    active_border = "#8ba4b0",
    inactive_border = "#393836",
  }
end

dofile(hypr .. "monitors.lua")
dofile(hypr .. "input.lua")
dofile(hypr .. "looknfeel.lua")
dofile(hypr .. "bindings.lua")
dofile(hypr .. "autostart.lua")
