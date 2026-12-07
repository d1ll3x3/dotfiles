-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

local home = os.getenv("HOME") or ""

-- Hyprland recommends require() for split Lua configs. These two roots let us
-- load user modules from ~/.config and Omarchy defaults from $OMARCHY_PATH.
package.path = home .. "/.config/?.lua;" .. (os.getenv("OMARCHY_PATH") or (home .. "/.local/share/omarchy")) .. "/?.lua;" .. package.path

local paths = require("default.hypr.paths")

-- Carga el global `o` que usan los defaults de Omarchy (sin esto fallan los require siguientes).
require("default.hypr.helpers")

-- Use Omarchy defaults, but don't edit these directly.
require("default.hypr.autostart")
require("default.hypr.bindings.media")
require("default.hypr.bindings.clipboard")
require("default.hypr.bindings.tiling-v2")
require("default.hypr.bindings.utilities")
require("default.hypr.envs")
require("default.hypr.looknfeel")
require("default.hypr.input")
require("default.hypr.windows")

-- Current theme overrides.
do
  local theme = io.open(paths.config_home .. "/omarchy/current/theme/hyprland.lua", "r")
  if theme then
    theme:close()
    require("omarchy.current.theme.hyprland")
  end
end

-- Change your own setup in these files and override defaults.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- hl.window_rule({ match = { class = "qemu" }, workspace = "5" })

-- VIctory (juego): abrir en el monitor principal (DP-2), a pantalla completa y sin bloqueo de pantalla.
hl.window_rule({
  name = "victory-juego",
  match = { class = "^steam_proton$", initial_title = "^VIctory$" },
  monitor = "DP-2",
  fullscreen = true,
  idle_inhibit = "fullscreen",
  -- El juego pide ventana normal despues de abrirse; se ignora esa peticion.
  suppress_event = "fullscreen maximize",
})

-- Steam: la ventana principal en mosaico (Omarchy la flota por defecto).
-- Los diálogos, la lista de amigos, etc. siguen flotando.
hl.window_rule({
  name = "steam-mosaico",
  match = { class = "^steam$", title = "^Steam$" },
  float = false,
})
