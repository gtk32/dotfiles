-- Monitor configuration.
-- https://wiki.hypr.land/configuring/core/monitors/

hl.monitor({
  output = "DP-1",
  mode = "3840x2160@144",
  position = "0x0",
  scale = 2,
  bitdepth = 8,
  cm = "srgb",
  supports_hdr = -1,
  supports_wide_color = -1,
})

-- Unscale XWayland.
hl.config({
  xwayland = {
    force_zero_scaling = true,
  },
})
