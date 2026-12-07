-- Window and workspace rules.
-- https://wiki.hypr.land/configuring/core/rules/

-- Ignore maximize requests from apps.
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- Fix some dragging issues with XWayland.
hl.window_rule({
  match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
  no_focus = true,
})

--------------------------
--- SMART GAPS / BORDERS ---
--------------------------

-- No gaps or borders when only one tiled window, and on workspace 1.
-- https://wiki.hypr.land/configuring/core/rules/workspace-rules/
for _, ws in ipairs({ "w[tv1]", "f[1]", "1" }) do
  hl.workspace_rule({ workspace = ws, gaps_in = 0, gaps_out = 0, border_size = 0, no_rounding = true })
end

--------------
--- SCRATCHPAD ---
--------------

hl.window_rule({
  match = { class = "^(btop|calcure|pulsemixer|wifi)$" },
  workspace = "special:magic",
  opacity = "0.8 0.8",
  animation = "slide 400 ease-in",
})

-----------
--- STEAM ---
-----------

hl.window_rule({ match = { class = "steam", title = "Friends List" }, size = { 460, 800 } })
hl.window_rule({ match = { class = "^(steam_app_306130)$" }, float = true, no_initial_focus = true })


-----------
--- MPV ---
-----------

hl.window_rule({ match = { class = "^(mpv|io\\.mpv\\.Mpv)$" },
  float = true,
  size = { "monitor_w*0.5", "monitor_h*0.5" },
  center = true,
})

-----------
--- OTHER ---
-----------

hl.window_rule({ match = { class = "^(com.seafile.seafile-applet)$" }, float = true, workspace = "9 silent" })

-- File chooser dialogs from xdg-desktop-portal-gtk (browser Save as / Open).
-- GTK remembers a (too tall) size otherwise, so pin a sane floating size.
hl.window_rule({
  match = { class = "^(xdg-desktop-portal-gtk)$" },
  float = true,
  size = { 1200, 600 },
  center = true,
  -- The "smart borders" workspace rule above would hide the border here.
  border_size = 2,
})
