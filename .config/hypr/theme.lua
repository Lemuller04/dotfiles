local colors = require("colors")

hl.config({
  general = {
    border_size = 2,

    gaps_in = 6,
    gaps_out = 12,

    float_gaps = 8,

    col = {
      active_border = {
        colors = {
          colors.highlight,
          colors.cool,
        },
        angle = 35,
      },

      inactive_border = colors.borderDim,
    },
  },

  decoration = {

    rounding = 14,
    rounding_power = 2,

    active_opacity = 0.95,
    inactive_opacity = 0.92,
    fullscreen_opacity = 1.0,

    shadow = {
      enabled = true,
      range = 18,
      render_power = 3,

      color = colors.shadow,
    },

    blur = {

      enabled = true,

      size = 4,
      passes = 3,

      brightness = 0.95,
      contrast = 1.05,
      noise = 0.02,

      special = true,
      popups = true,
    },
  },
})
