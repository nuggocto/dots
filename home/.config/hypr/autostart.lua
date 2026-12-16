-- Autostart. Everything here is a plain Arch package, no Omarchy helpers.

hl.on("hyprland.start", function()
  hl.exec_cmd(os.getenv("HOME") .. "/.local/bin/gnome-keyring-start")
  hl.exec_cmd("waybar")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
  hl.exec_cmd("systemctl --user start hypridle.service")
  hl.exec_cmd(CONFIG_DIR .. "/hypr/scripts/wallpaper restore")
end)
