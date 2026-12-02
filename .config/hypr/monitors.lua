-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and resolutions possible: hyprctl monitors all

local omarchy_gdk_scale = 2
local omarchy_monitor_scale = "auto"

-- Optimized for retina-class 2x displays, like 13" 2.8K, 27" 5K, 32" 6K.
-- local omarchy_gdk_scale = 2
-- local omarchy_monitor_scale = "auto"

-- Good compromise for 27" or 32" 4K monitors (but fractional!): monitor scale 1.6, GDK scale 1.75.
-- local omarchy_gdk_scale = 1.75
-- local omarchy_monitor_scale = 1.6

--
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and resolutions possible: hyprctl monitors all

-- Configuración de la pantalla principal (DP-2)
hl.monitor({
	output = "DP-2",
	mode = "2560x1440@240",
	position = "0x0",
	scale = 1.0,
})

-- Evitar que Hyprland active HDR automáticamente al poner apps o juegos en pantalla completa
hl.config({
	render = {
		cm_auto_hdr = 0,
	},
})

-- Configuración de la pantalla secundaria (HDMI-A-2)
-- Incluye la rotación de 90 grados (transform = 1)
-- y se posiciona a la derecha de la principal (2560x0)
hl.monitor({
	output = "HDMI-A-2",
	mode = "2560x1440@60",
	position = "2560x0",
	scale = 1.0,
	transform = 1, -- 1 = rotación de 90 grados
})

-- Puedes dejar el resto del archivo comentado o borrarlo
-- hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))
--

-- Straight 1x setup for low-resolution displays like 1080p, 1440p, or ultrawides: both 1.
-- local omarchy_gdk_scale = 1
-- local omarchy_monitor_scale = 1

hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })

-- Portrait/rotated secondary monitor (transform: 1 = 90°, 3 = 270°)
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1, transform = 1 })

-- Example for Framework 13 w/ 6K XDR Apple display.
-- hl.monitor({ output = "DP-5", mode = "6016x3384@60", position = "auto", scale = 2 })
-- hl.monitor({ output = "eDP-1", mode = "2880x1920@120", position = "auto", scale = 2 })

-- Disable the second ghost monitor on an Apple 6K XDR over Thunderbolt.
-- hl.monitor({ output = "DP-2", disabled = true })
