hl.window_rule({
  match = {},
  rounding = 14,
  no_shadow = false,
})

hl.window_rule({
  name = "pvc",
  match = {
    initial_class = "org.pulseaudio.pavucontrol"
  },
  float = true,
  min_size = { 900, 900 },
  max_size = { 900, 900 }
})

hl.window_rule({ match = { class = "firefox", class = "zen" }, no_blur = true, opaque = true })

hl.window_rule({ match = { initial_class = "discord" }, workspace = "special:discord" })
hl.window_rule({ match = { initial_class = "steam" }, workspace = 9 })
