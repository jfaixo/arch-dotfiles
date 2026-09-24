-- Hyprland Lua Configuration
-- Equivalent to hyprland.conf
-- Refer to https://wiki.hypr.land/configuring/ for more information

-- require("myColors")


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@239.97Hz",
    position = "0x0",
    scale    = 1,
    bitdepth = 10,
    vrr      = 3,
})

hl.monitor({
    output   = "DP-2",
    mode     = "2560x1440@143.97Hz",
    position = "2560x0",
    scale    = 1,
    vrr      = 3,
})

hl.monitor({
    output   = "DP-3",
    mode     = "2560x1440@69.92Hz",
    position = "-2560x0",
    scale    = 1,
    vrr      = 3,
})

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})


---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "alacritty"
local fileManager = "thunar"
local menu        = "fuzzel"


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/
hl.on("hyprland.start", function()
    -- hl.exec_cmd("waybar & hyprpaper & firefox")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("uwsm app -- waybar")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("wl-clip-persist --clipboard regular")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Nordzy-cursors")
hl.env("HYPRCURSOR_THEME", "Nordzy-cursors")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("LIBVA_DRIVER_NAME", "nvidia")


--------------------
---- WORKSPACES ----
--------------------

-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/
hl.workspace_rule({ workspace = "1",  monitor = "DP-1", persistent = true, default = true, default_name = "1" })
hl.workspace_rule({ workspace = "2",  monitor = "DP-1", persistent = true, default_name = "2" })
hl.workspace_rule({ workspace = "3",  monitor = "DP-1", persistent = true, default_name = "3" })
hl.workspace_rule({ workspace = "4",  monitor = "DP-1", persistent = true, default_name = "4" })
hl.workspace_rule({ workspace = "5",  monitor = "DP-1", persistent = true, default_name = "5" })
hl.workspace_rule({ workspace = "6",  monitor = "DP-2", persistent = true, default = true, default_name = "6" })
hl.workspace_rule({ workspace = "7",  monitor = "DP-2", persistent = true, default_name = "7" })
hl.workspace_rule({ workspace = "8",  monitor = "DP-2", persistent = true, default_name = "8" })
hl.workspace_rule({ workspace = "9",  monitor = "DP-2", persistent = true, default_name = "9" })
hl.workspace_rule({ workspace = "10", monitor = "DP-2", persistent = true, default_name = "10" })
hl.workspace_rule({ workspace = "11", monitor = "DP-3", persistent = true, default = true, default_name = "11" })


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    cursor = {
        -- no_hardware_cursors = true,
        no_warps = true,
        no_hardware_cursors = true,
    },

    general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 1,

        col = {
            active_border   = "rgba(515EF5ff)",
            inactive_border = "rgba(292929ff)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hyprland.org/Configuring/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    render = {
        direct_scanout = 2,
    },

    decoration = {
        rounding       = 0,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = "rgba(1a1a1aee)",
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true, -- You probably want this
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },

    xwayland = {
        force_zero_scaling = false,
    },

    input = {
        kb_layout          = "fr",
        kb_variant         = "",
        kb_model           = "",
        kb_options         = "",
        numlock_by_default = true,
        kb_rules           = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },

    gestures = {},

    binds = {
        workspace_center_on = 1,
    },
})


--------------------
---- ANIMATIONS ----
--------------------

-- Default curves, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1.0} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

hl.animation({ leaf = "global",         enabled = true,  speed = 1,    bezier = "default" })
hl.animation({ leaf = "border",         enabled = true,  speed = 2.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",        enabled = true,  speed = 2.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",      enabled = true,  speed = 2.1,  bezier = "easeOutQuint",   style = "popin 87%" })
hl.animation({ leaf = "windowsOut",     enabled = true,  speed = 2.49, bezier = "linear",          style = "popin 87%" })
hl.animation({ leaf = "fadeIn",         enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",        enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",           enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",         enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",       enabled = true,  speed = 1,    bezier = "easeOutQuint",   style = "fade" })
hl.animation({ leaf = "layersOut",      enabled = true,  speed = 1.5,  bezier = "linear",          style = "fade" })
hl.animation({ leaf = "fadeLayersIn",   enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut",  enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",     enabled = false, speed = 1.94, bezier = "almostLinear",   style = "fade" })
hl.animation({ leaf = "workspacesIn",   enabled = false, speed = 1.21, bezier = "almostLinear",   style = "fade" })
hl.animation({ leaf = "workspacesOut",  enabled = false, speed = 1.94, bezier = "almostLinear",   style = "fade" })


--------------------
---- PER-DEVICE ----
--------------------

-- See https://wiki.hypr.land/configuring/core/devices/
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

-- See https://wiki.hypr.land/configuring/core/binds/
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + C",      hl.dsp.exec_cmd("~/.config/hypr/scripts/window-kill.sh"))
hl.bind("SUPER + E",      hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + V",      hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"))

hl.bind("SUPER + f", hl.dsp.window.fullscreen())
hl.bind("SUPER + m", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind("SUPER + b", hl.dsp.window.float())
hl.bind("SUPER + P", hl.dsp.window.pseudo())

-- Launchers
hl.bind("SUPER + SPACE",        hl.dsp.exec_cmd(menu))
hl.bind("SUPER + CTRL + SPACE", hl.dsp.exec_cmd("~/.config/fuzzel/scripts/powermenu.sh"))
hl.bind("SUPER + ALT + SPACE",  hl.dsp.exec_cmd("bemoji -n"))
hl.bind("SUPER + ALT + C",      hl.dsp.exec_cmd("~/.config/fuzzel/scripts/calculator.sh"))

hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("wl-copy $(hyprpicker)"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd('grim -g "$(slurp -w 0)" - | wl-copy'))
hl.bind("SUPER + SHIFT + F", hl.dsp.exec_cmd('grim -g "$(slurp -o)" -t jpeg && thunar /home/julien/Pictures/'))

-- Move focus with SUPER + arrow keys
hl.bind("SUPER + left",  hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up",    hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down",  hl.dsp.focus({ direction = "down" }))

-- Move window with SUPER + SHIFT + arrow keys
hl.bind("SUPER + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

-- Workspaces
hl.bind("SUPER + ampersand",  hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-switch.sh 1"))
hl.bind("SUPER + eacute",     hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-switch.sh 2"))
hl.bind("SUPER + quotedbl",   hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-switch.sh 3"))
hl.bind("SUPER + apostrophe", hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-switch.sh 4"))
hl.bind("SUPER + parenleft",  hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-switch.sh 5"))

-- Send to Workspaces
hl.bind("SUPER + SHIFT + ampersand",  hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-send-to.sh 1"))
hl.bind("SUPER + SHIFT + eacute",     hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-send-to.sh 2"))
hl.bind("SUPER + SHIFT + quotedbl",   hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-send-to.sh 3"))
hl.bind("SUPER + SHIFT + apostrophe", hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-send-to.sh 4"))
hl.bind("SUPER + SHIFT + parenleft",  hl.dsp.exec_cmd("~/.config/hypr/scripts/workspace-send-to.sh 5"))

-- Scroll through existing workspaces with SUPER + scroll
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with SUPER + LMB/RMB and dragging
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+"),  { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),       { repeating = true, locked = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),      { repeating = true, locked = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),    { repeating = true, locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 10%+"),                             { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"),                             { repeating = true, locked = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


----------------------------------
---- WINDOWS AND WORKSPACES ------
----------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/window-rules/
-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/

hl.window_rule({
    name    = "game-vrr",
    match   = { class = "steam_app.*" },
    content = "game",
})

-- Ignore maximize requests from apps. You'll probably like this.
-- hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- Fix some dragging issues with XWayland
-- hl.window_rule({
--     match = {
--         class      = "^$",
--         title      = "^$",
--         xwayland   = true,
--         float      = true,
--         fullscreen = false,
--         pin        = false,
--     },
--     no_focus = true,
-- })

-- hl.window_rule({ match = { initial_title = "^Microsoft Teams$" }, tile = true })

-- Fix drag and drop
-- hl.window_rule({ match = { class = "FreeCAD" },     no_initial_focus = true })
-- hl.window_rule({ match = { class = "OrcaSlicer" },   no_initial_focus = true })
-- hl.window_rule({ match = { class = "BambuStudio" },  no_initial_focus = true })
-- hl.window_rule({ match = { class = "Code" },         no_initial_focus = true })

-- Game rules
-- hl.window_rule({ match = { class = "cs2" },          immediate = true, fullscreen = true })
-- hl.window_rule({ match = { class = "Civ6" },         immediate = true, fullscreen = true })
-- hl.window_rule({ match = { class = "steam_app.*" },  immediate = true, fullscreen = true })

hl.window_rule({
    match      = { class = "cs2" },
    fullscreen = true,
    immediate  = true,
})

hl.window_rule({
    match      = { class = "steam_app.*" },
    fullscreen = true,
    immediate  = true,
})

-- Smart gaps
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })

hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, rounding = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" },   border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "f[1]" },   rounding = 0 })
