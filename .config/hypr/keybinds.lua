local env = require("variables")

-- application keybinds
-- ---------------------
hl.bind(env.mainMod .. " + Q", hl.dsp.exec_cmd(env.terminal), { description = "Open termianl" })
hl.bind(env.mainMod .. " + B", hl.dsp.exec_cmd(env.browser), { description = "Open web broser" })
hl.bind(env.mainMod .. " + A", hl.dsp.exec_cmd("pkill " .. env.menu .. " || " .. env.menu .. " -show drun"),
  { release = true })
hl.bind(env.mainMod .. " + I", hl.dsp.exec_cmd("pkill " .. env.menu .. " || " .. env.menu .. " -show calc"),
  { release = true })
hl.bind(env.mainMod .. " + E", hl.dsp.exec_cmd(env.fileManager))
hl.bind(env.mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(env.mainMod .. " + P", hl.dsp.exec_cmd("hyprpicker -a"))

-- screenshots
-- ------------
hl.bind(env.mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region --raw --freeze | satty --filename -"))
hl.bind(env.mainMod .. " + SHIFT + P", hl.dsp.window.move({ workspace = "special", follow = true }))

-- window keybinds
-- ----------------
hl.bind(env.mainMod .. " + C", hl.dsp.window.close())
hl.bind(env.mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(env.mainMod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))

hl.bind(env.mainMod .. " + Tab", function()
  hl.dispatch(hl.dsp.window.cycle_next())
  hl.dispatch(hl.dsp.window.bring_to_top())
end, { description = "Cycle window focus" })

hl.bind(env.mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true }, { description = "Move window" })

hl.bind(env.mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true }, { description = "Resize window" })

hl.bind(env.mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(env.mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(env.mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(env.mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(env.mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(env.mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(env.mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(env.mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))

hl.bind(env.mainMod .. " + ALT + right", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })
hl.bind(env.mainMod .. " + ALT + left", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
hl.bind(env.mainMod .. " + ALT + up", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
hl.bind(env.mainMod .. " + ALT + down", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })

hl.bind(env.mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1, follow = true }))
hl.bind(env.mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2, follow = true }))
hl.bind(env.mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3, follow = true }))
hl.bind(env.mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4, follow = true }))
hl.bind(env.mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5, follow = true }))
hl.bind(env.mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6, follow = true }))
hl.bind(env.mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7, follow = true }))
hl.bind(env.mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8, follow = true }))
hl.bind(env.mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9, follow = true }))

hl.bind(env.mainMod .. " + SHIFT + D", hl.dsp.window.move({ workspace = "special:discord", follow = true }))
hl.bind(env.mainMod .. " + SHIFT + L", hl.dsp.window.move({ workspace = "special:limbo", follow = true }))
hl.bind(env.mainMod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special:music", follow = true }))

-- workspace keyBinds
-- -------------------
hl.bind(env.mainMod .. " + code:49", hl.dsp.focus({ urgent_or_last = true }))
hl.bind(env.mainMod .. " + 1", hl.dsp.focus({ workspace = 1, on_current_monitor = false }))
hl.bind(env.mainMod .. " + 2", hl.dsp.focus({ workspace = 2, on_current_monitor = false }))
hl.bind(env.mainMod .. " + 3", hl.dsp.focus({ workspace = 3, on_current_monitor = false }))
hl.bind(env.mainMod .. " + 4", hl.dsp.focus({ workspace = 4, on_current_monitor = false }))
hl.bind(env.mainMod .. " + 5", hl.dsp.focus({ workspace = 5, on_current_monitor = false }))
hl.bind(env.mainMod .. " + 6", hl.dsp.focus({ workspace = 6, on_current_monitor = false }))
hl.bind(env.mainMod .. " + 7", hl.dsp.focus({ workspace = 7, on_current_monitor = false }))
hl.bind(env.mainMod .. " + 8", hl.dsp.focus({ workspace = 8, on_current_monitor = false }))
hl.bind(env.mainMod .. " + 9", hl.dsp.focus({ workspace = 9, on_current_monitor = false }))

hl.bind(env.mainMod .. " + S", hl.dsp.workspace.toggle_special("special"))
hl.bind(env.mainMod .. " + D", hl.dsp.workspace.toggle_special("discord"))
hl.bind(env.mainMod .. " + L", hl.dsp.workspace.toggle_special("limbo"))
hl.bind(env.mainMod .. " + M", hl.dsp.workspace.toggle_special("music"))

-- volume keyBinds
-- -------------
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
