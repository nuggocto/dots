-- Key bindings. Terminal-first setup: ghostty, wofi, nautilus, helium.
-- Layout follows Omarchy v4 defaults where the underlying app exists here.
local M = "SUPER"
local config = CONFIG_DIR

local terminal = "ghostty"
local launcher = "wofi --show drun --allow-images"
local files = config .. "/hypr/scripts/files"
local browser = os.getenv("HOME") .. "/.local/bin/helium-guard"

-- ---------- session ----------
hl.bind(M .. " + W", hl.dsp.window.close(), { description = "Close window" })
hl.bind(M .. " + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind(M .. " + ESCAPE", hl.dsp.exec_cmd(config .. "/hypr/scripts/power-menu"),
  { description = "System menu" })
hl.bind(M .. " + CTRL + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })
hl.bind(M .. " + K", hl.dsp.exec_cmd(config .. "/hypr/scripts/keybindings"),
  { description = "Keybindings" })

-- ---------- apps ----------
hl.bind(M .. " + RETURN", hl.dsp.exec_cmd(terminal), { description = "Terminal" })
hl.bind(M .. " + R", hl.dsp.exec_cmd(launcher), { description = "Launcher" })
hl.bind(M .. " + SPACE", hl.dsp.exec_cmd(launcher), { description = "Launcher" })
hl.bind(M .. " + ALT + SPACE", hl.dsp.exec_cmd(launcher), { description = "Apps menu" })
hl.bind(M .. " + E", hl.dsp.exec_cmd(files), { description = "File manager" })
hl.bind(M .. " + SHIFT + ALT + F", hl.dsp.exec_cmd(files .. " --cwd"),
  { description = "File manager in terminal directory" })
hl.bind(M .. " + B", hl.dsp.exec_cmd(browser), { description = "Browser" })
hl.bind(M .. " + O", hl.dsp.exec_cmd("obsidian"), { description = "Obsidian" })
hl.bind(M .. " + CTRL + T", hl.dsp.exec_cmd("ghostty --title=btop -e btop"),
  { description = "Activity (btop)" })

-- ---------- tools ----------
hl.bind(M .. " + SHIFT + V", hl.dsp.exec_cmd(config .. "/hypr/scripts/clipboard"),
  { description = "Clipboard history" })
hl.bind(M .. " + CTRL + E", hl.dsp.exec_cmd(config .. "/hypr/scripts/emoji"),
  { description = "Emoji picker" })
hl.bind(M .. " + CTRL + Q", hl.dsp.exec_cmd(config .. "/hypr/scripts/calc"),
  { description = "Calculator" })
hl.bind(M .. " + SHIFT + C", hl.dsp.exec_cmd(config .. "/hypr/scripts/calc-quick"),
  { description = "Quick calculator (result to clipboard)" })
hl.bind(M .. " + SHIFT + D", hl.dsp.exec_cmd("ghostty --title=lazydocker -e lazydocker"),
  { description = "Docker (lazydocker)" })
hl.bind(M .. " + SHIFT + T", hl.dsp.exec_cmd("~/.local/bin/theme toggle"),
  { description = "Toggle light/dark theme" })
hl.bind(M .. " + SHIFT + W", hl.dsp.exec_cmd(config .. "/hypr/scripts/wallpaper"),
  { description = "Wallpaper picker" })
hl.bind(M .. " + CTRL + W", hl.dsp.exec_cmd(config .. "/hypr/scripts/wallpaper next"),
  { description = "Next wallpaper" })
hl.bind(M .. " + CTRL + SHIFT + W", hl.dsp.exec_cmd(config .. "/hypr/scripts/wallpaper prev"),
  { description = "Previous wallpaper" })

-- ---------- window state ----------
hl.bind(M .. " + T", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })
hl.bind(M .. " + P", hl.dsp.window.pseudo({ action = "toggle" }), { description = "Pseudo tile" })
hl.bind(M .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle split" })
hl.bind(M .. " + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }),
  { description = "Fullscreen" })
hl.bind(M .. " + ALT + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "maximized" }),
  { description = "Full width" })
hl.bind(M .. " + ALT + V", hl.dsp.window.pin({ action = "toggle" }), { description = "Pin window" })
hl.bind("ALT + TAB", hl.dsp.window.cycle_next(), { description = "Next window" })

-- ---------- focus ----------
hl.bind(M .. " + left", hl.dsp.focus({ direction = "left" }), { description = "Focus left" })
hl.bind(M .. " + right", hl.dsp.focus({ direction = "right" }), { description = "Focus right" })
hl.bind(M .. " + up", hl.dsp.focus({ direction = "up" }), { description = "Focus up" })
hl.bind(M .. " + down", hl.dsp.focus({ direction = "down" }), { description = "Focus down" })

-- ---------- move / resize ----------
hl.bind(M .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }), { description = "Move left" })
hl.bind(M .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }), { description = "Move right" })
hl.bind(M .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }), { description = "Move up" })
hl.bind(M .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }), { description = "Move down" })

hl.bind(M .. " + CTRL + left", hl.dsp.window.resize({ x = -60, y = 0, relative = true }), { description = "Shrink width" })
hl.bind(M .. " + CTRL + right", hl.dsp.window.resize({ x = 60, y = 0, relative = true }), { description = "Grow width" })
hl.bind(M .. " + CTRL + up", hl.dsp.window.resize({ x = 0, y = -60, relative = true }), { description = "Shrink height" })
hl.bind(M .. " + CTRL + down", hl.dsp.window.resize({ x = 0, y = 60, relative = true }), { description = "Grow height" })

hl.bind(M .. " + SHIFT + ALT + left", hl.dsp.window.swap({ direction = "left" }), { description = "Swap left" })
hl.bind(M .. " + SHIFT + ALT + right", hl.dsp.window.swap({ direction = "right" }), { description = "Swap right" })
hl.bind(M .. " + SHIFT + ALT + up", hl.dsp.window.swap({ direction = "up" }), { description = "Swap up" })
hl.bind(M .. " + SHIFT + ALT + down", hl.dsp.window.swap({ direction = "down" }), { description = "Swap down" })

-- ---------- workspaces ----------
for i = 1, 10 do
  local key = i % 10 -- 10 maps to the 0 key
  hl.bind(M .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Workspace " .. i })
  hl.bind(M .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }),
    { description = "Move to workspace " .. i })
  -- Move the window to workspace i and follow it.
  hl.bind(M .. " + CTRL + " .. key, function()
    hl.dispatch(hl.dsp.window.move({ workspace = i }))
    hl.dispatch(hl.dsp.focus({ workspace = i }))
  end, { description = "Move and follow to workspace " .. i })
end

-- One scratchpad, like Omarchy (no per-number scratchpads that cannot be shown).
hl.bind(M .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "Scratchpad" })
hl.bind(M .. " + ALT + S", hl.dsp.window.move({ workspace = "special:magic" }),
  { description = "Move to scratchpad" })
hl.bind(M .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Next workspace" })
hl.bind(M .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous workspace" })

-- ---------- mouse ----------
hl.bind(M .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window (drag)" })
hl.bind(M .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window (drag)" })

-- ---------- screenshots ----------
hl.bind("PRINT", hl.dsp.exec_cmd(config .. "/hypr/scripts/screenshot region"),
  { description = "Screenshot region" })
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd(config .. "/hypr/scripts/screenshot full"),
  { description = "Screenshot screen" })
hl.bind("CTRL + PRINT", hl.dsp.exec_cmd(config .. "/hypr/scripts/screenshot window"),
  { description = "Screenshot window" })
hl.bind(M .. " + CTRL + C", hl.dsp.exec_cmd(config .. "/hypr/scripts/screenshot menu"),
  { description = "Capture menu" })

-- ---------- media / hardware keys ----------
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true, description = "Volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true, description = "Volume down" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, description = "Mute speakers" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, description = "Mute microphone" })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
  { locked = true, repeating = true, description = "Brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
  { locked = true, repeating = true, description = "Brightness down" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"),
  { locked = true, description = "Next track" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"),
  { locked = true, description = "Previous track" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"),
  { locked = true, description = "Play/pause" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"),
  { locked = true, description = "Play/pause" })
hl.bind("XF86PowerOff", hl.dsp.exec_cmd(config .. "/hypr/scripts/power-menu"),
  { locked = true, description = "Power menu" })

-- ---------- rules ----------
hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- Keep T3 Code slightly translucent.
hl.window_rule({
  name = "t3code-translucency",
  match = { class = "^com[.]t3tools[.]T3Code$" },
  opacity = "0.90 0.90 0.90",
})

hl.window_rule({
  name = "vesktop-translucency",
  match = { class = "^vesktop$" },
  opacity = "0.90 0.90 0.90",
})

hl.window_rule({ name = "float-pavucontrol", match = { class = "^(org.pulseaudio.pavucontrol|pavucontrol)$" }, float = true })
hl.window_rule({ name = "float-nm", match = { class = "^(nm-connection-editor|blueman-manager)$" }, float = true })
hl.window_rule({ name = "float-calc", match = { class = "^(gnome-calculator|org.gnome.Calculator|kcalc|qalculate-gtk)$" }, float = true, size = "420 620" })
hl.window_rule({ name = "float-wallpaper", match = { class = "^(org.nugg.WallpaperPicker)$" }, float = true, center = true })
hl.window_rule({ name = "float-filepicker", match = { title = "^(Open File|Open Folder|Save File)$" }, float = true })

hl.layer_rule({ name = "wofi", match = { namespace = "^(wofi)$" }, blur = true, ignore_alpha = 0.2 })
hl.layer_rule({ name = "waybar", match = { namespace = "^(waybar)$" }, blur = true, ignore_alpha = 0.2 })
hl.layer_rule({ name = "notifications", match = { namespace = "^(notifications)$" }, blur = true })
