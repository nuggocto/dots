-- Input devices.

hl.config({
  input = {
    kb_layout = "us",
    kb_options = "compose:caps",
    numlock_by_default = true,
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      natural_scroll = false,
      clickfinger_behavior = true,
      disable_while_typing = true,
    },
  },
})

-- Three-finger swipe switches workspaces.
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
