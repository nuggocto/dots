-- Monitors. Check with: hyprctl monitors all
-- This laptop: Samsung eDP-1 2880x1800 @ 60 Hz, 2x scale.

-- No GDK_SCALE: Hyprland already scales XWayland windows by the monitor scale,
-- setting it too would double-scale GTK/X11 apps.
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.monitor({
  output = "eDP-1",
  mode = "2880x1800@60",
  position = "auto",
  scale = 2,
})
