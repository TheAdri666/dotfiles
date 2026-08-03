---@module 'hl'

local scriptsDir = "~/.config/hypr/scripts"

--###############
--## MONITORS ###
--###############

hl.monitor({
    output   = "DP-2",
    mode     = "preferred",
    position = "0x0",
    scale    = 1,
})

hl.monitor({
    output   = "DP-1",
    mode     = "1920x1080@144",
    position = "1920x0",
    scale    = 1,
})


--##################
--## MY PROGRAMS ###
--##################

local terminal = "kitty"
-- local fileManager = scriptsDir .. "/open-ranger.sh " .. terminal
local fileManager = "thunar"
local menu = "~/.config/hypr/scripts/launch-wofi.sh -Iia --show drun -W 35%"
local browser = "firefox"
local music = "env --chdir /tmp spotify"
local messaging = "telegram-desktop"
local mail = "thunderbird"
local programming = "code --enable-features=UseOzonePlatform --ozone-platform=wayland"
local emoji = "bemoji -n"
local refreshBar = "killall waybar; waybar & disown"
local audioControl = "GDK_BACKEND=x11 pavucontrol -t 3"
local takeScreenshot = "grimblast --freeze copy area"
local saveScreenshot = "grimblast --freeze --notify save area ~/Pictures/Screenshots/Screenshot_$(date +'%d-%m-%y_%T.png')"
local streaming = "stremio"
-- local calling = discord
-- local calling = vesktop --enable-features=UseOzonePlatform --ozone-platform=wayland
local calling = "teamspeak --ozone-platform=x11 --ozone-platform-hint=x11"
local passwordManager = "keepassxc"


--################
--## AUTOSTART ###
--################

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper &")
    -- hl.exec_cmd("waybar &")
    hl.exec_cmd("dunst &")
    hl.exec_cmd("systemctl --user start plasma-polkit-agent &")
    hl.exec_cmd("udiskie &")
    -- hl.exec_cmd("/usr/local/bin/launch-minecraft-server.sh &")
    hl.exec_cmd("sway-audio-idle-inhibit &")
    -- hl.exec_cmd(mail .. " &")
    hl.exec_cmd("hypridle &")
    -- hl.exec_cmd(scriptsDir .. "/lock-screen-daemon.sh &")
    hl.exec_cmd(scriptsDir .. "/paula-telegram-bot.sh &")
    hl.exec_cmd(scriptsDir .. "/connect-sinks.sh &")
    hl.exec_cmd("systemctl --user restart hyprland-session.target")
end)


--############################
--## ENVIRONMENT VARIABLES ###
--############################

hl.env("XCURSOR_THEME", "adri_cursors")
hl.env("XCURSOR_SIZE", 24)
hl.env("HYPRCURSOR_THEME", "adri_cursors")
hl.env("HYPRCURSOR_SIZE", 24)


--####################
--## LOOK AND FEEL ###
--####################

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 20,
        border_size = 2,
        -- Set to true enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
        col = {
            active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
    },
})

hl.config({
    decoration = {
        rounding = 10,
        -- Change transparency of focused and unfocused windows
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },
})

hl.config({
    animations = {
        enabled = true,
    },
})

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    misc = {
        force_default_wallpaper = 0,
        -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = true,
        -- If true disables the random hyprland logo / anime girl background. :(
        disable_splash_rendering = true,
    },
})


--############
--## INPUT ###
--############

hl.config({
    input = {
        kb_layout = "es",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = -0.35,
        -- -1.0 - 1.0, 0 means no modification.
        accel_profile = "flat",
        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.config({
    gestures = {
    },
})


--##################
--## KEYBINDINGS ###
--##################

-- Sets "Windows" key as main modifier
local mainMod = "SUPER"

hl.bind(mainMod .. " + " .. "RETURN", hl.dsp.exec_cmd(terminal)) -- Open terminal.
hl.bind(mainMod .. " + " .. "Q", hl.dsp.window.close()) -- Kill active window.
hl.bind("ALT" .. " + " .. "F4", hl.dsp.window.close()) -- Kill active window.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "ESCAPE", hl.dsp.exit()) -- Exit hyprland.
hl.bind(mainMod .. " + " .. "ESCAPE", hl.dsp.exec_cmd(refreshBar)) -- Refresh top bar.
hl.bind(mainMod .. " + " .. "E", hl.dsp.exec_cmd(fileManager)) -- Open file manager.
hl.bind(mainMod .. " + " .. "T", hl.dsp.window.float()) -- Toggle floating state of active window.
hl.bind(mainMod .. " + " .. "P", hl.dsp.window.pseudo()) -- Toggle pseudotiling of active window.
hl.bind(mainMod .. " + " .. "W", hl.dsp.exec_cmd(browser)) -- Open browser.
hl.bind(mainMod .. " + " .. "F", hl.dsp.window.fullscreen()) -- Toggle fullscreen of active window.
hl.bind(mainMod .. " + " .. "I", hl.dsp.workspace.toggle_special(nil)) -- Toggle special workspace.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "M", hl.dsp.window.fullscreen()) -- Toggle maximized state of active window.
hl.bind(mainMod .. " + " .. "R", hl.dsp.exec_cmd("steam")) -- Open steam.
hl.bind(mainMod .. " + " .. "U", hl.dsp.exec_cmd(music)) -- Open music player.
hl.bind(mainMod .. " + " .. "M", hl.dsp.exec_cmd(messaging)) -- Open messaging app.
hl.bind(mainMod .. " + " .. "V", hl.dsp.exec_cmd(programming)) -- Open code editor.
hl.bind(mainMod .. " + " .. "D", hl.dsp.exec_cmd(calling)) -- Open voice calling app.
hl.bind(mainMod .. " + " .. "S", hl.dsp.exec_cmd(streaming)) -- Open torrent streaming app.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "S", hl.dsp.exec_cmd(takeScreenshot)) -- Take screenshot and copy to clipboard.
hl.bind(mainMod .. " + " .. "CTRL + SHIFT" .. " + " .. "S", hl.dsp.exec_cmd(saveScreenshot)) -- Take screenshot and save.
hl.bind(mainMod .. " + " .. "PERIOD", hl.dsp.exec_cmd(emoji)) -- Open emoji picker.
hl.bind(mainMod .. " + " .. "C", hl.dsp.exec_cmd("hyprpicker -a")) -- Open color picker.
hl.bind(mainMod .. " + " .. "A", hl.dsp.exec_cmd(audioControl)) -- Open audio control.
hl.bind(mainMod .. " + " .. "B", hl.dsp.exec_cmd(mail)) -- Open mail client.
hl.bind(mainMod .. " + " .. "F1", hl.dsp.focus({ monitor="DP-1" })) -- Focus monitor 1.
hl.bind(mainMod .. " + " .. "F2", hl.dsp.focus({ monitor="DP-2" })) -- Focus monitor 2.
hl.bind(mainMod .. " + " .. "L", hl.dsp.exec_cmd("wlogout -b 6")) -- Open logout menu.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "F1", hl.dsp.workspace.move({ monitor="DP-1" })) -- Move current workspace to monitor 1.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "F2", hl.dsp.workspace.move({ monitor="DP-2" })) -- Move current workspace to monitor 2.
hl.bind(mainMod .. " + " .. "K", hl.dsp.exec_cmd(passwordManager)) -- Open password manager.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "W", hl.dsp.exec_cmd(scriptsDir .. "/connect-sinks.sh")) -- Reconnect custom sinks.
hl.bind(mainMod .. " + " .. "G", hl.dsp.exec_cmd(scriptsDir .. "/kill-ryujinx.sh")) -- Kill all ryujinx instances.
hl.bind("ALT" .. " + " .. "Tab", hl.dsp.window.cycle_next()) -- Cycle to next window in workspace.
hl.bind("ALT" .. " + " .. "Tab", hl.dsp.window.bring_to_top()) -- Bring active window to top of workspace.
hl.bind("ALT + SHIFT" .. " + " .. "Tab", hl.dsp.window.cycle_next({ next = false })) -- Cycte to previous window in workspace.
hl.bind("ALT + SHIFT" .. " + " .. "Tab", hl.dsp.window.bring_to_top()) -- Bring active window to top of workspace.
hl.bind("CTRL + SHIFT" .. " + " .. "ESCAPE", hl.dsp.exec_cmd(scriptsDir .. "/start-btop-fullscreen.sh")) -- Open task manager.
hl.bind(mainMod .. " + " .. "SPACE", hl.dsp.exec_cmd(menu)) -- Open app menu.

-- Move focus with mainMod + [HJKL]
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "H", hl.dsp.focus({ direction = "left" })) -- Move focus to the left.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "L", hl.dsp.focus({ direction = "right" })) -- Move focus to the right.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "K", hl.dsp.focus({ direction = "up" })) -- Move focus upwards.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "J", hl.dsp.focus({ direction = "down" })) -- Move focus downwards.

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + " .. 1, hl.dsp.focus({ workspace = 1 })) -- Switch to workspace 1.
hl.bind(mainMod .. " + " .. 2, hl.dsp.focus({ workspace = 2 })) -- Switch to workspace 2.
hl.bind(mainMod .. " + " .. 3, hl.dsp.focus({ workspace = 3 })) -- Switch to workspace 3.
hl.bind(mainMod .. " + " .. 4, hl.dsp.focus({ workspace = 4 })) -- Switch to workspace 4.
hl.bind(mainMod .. " + " .. 5, hl.dsp.focus({ workspace = 5 })) -- Switch to workspace 5.
hl.bind(mainMod .. " + " .. 6, hl.dsp.focus({ workspace = 6 })) -- Switch to workspace 6.
hl.bind(mainMod .. " + " .. 7, hl.dsp.focus({ workspace = 7 })) -- Switch to workspace 7.
hl.bind(mainMod .. " + " .. 8, hl.dsp.focus({ workspace = 8 })) -- Switch to workspace 8.
hl.bind(mainMod .. " + " .. 9, hl.dsp.focus({ workspace = 9 })) -- Switch to workspace 9.
hl.bind(mainMod .. " + " .. 0, hl.dsp.focus({ workspace = 10 })) -- Switch to workspace 10.

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 1, hl.dsp.window.move({ workspace = 1 })) -- Move active window to workspace 1.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 2, hl.dsp.window.move({ workspace = 2 })) -- Move active window to workspace 2.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 3, hl.dsp.window.move({ workspace = 3 })) -- Move active window to workspace 3.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 4, hl.dsp.window.move({ workspace = 4 })) -- Move active window to workspace 4.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 5, hl.dsp.window.move({ workspace = 5 })) -- Move active window to workspace 5.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 6, hl.dsp.window.move({ workspace = 6 })) -- Move active window to workspace 6.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 7, hl.dsp.window.move({ workspace = 7 })) -- Move active window to workspace 7.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 8, hl.dsp.window.move({ workspace = 8 })) -- Move active window to workspace 8.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 9, hl.dsp.window.move({ workspace = 9 })) -- Move active window to workspace 9.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. 0, hl.dsp.window.move({ workspace = 10 })) -- Move active window to workspace 10.
hl.bind(mainMod .. " + " .. "SHIFT" .. " + " .. "I", hl.dsp.window.move({ workspace = "special" })) -- Move active window to special workspace.

-- Scroll through existing workspaces with mainMod + scroll.
hl.bind(mainMod .. " + " .. "mouse_down", hl.dsp.focus({ workspace = "e+1" })) -- Go to next workspace.
hl.bind(mainMod .. " + " .. "mouse_up", hl.dsp.focus({ workspace = "e-1" })) -- Go to previous workspace.

-- Move/resize windows with mainMod + LMB/RMB and dragging.
hl.bind(mainMod .. " + " .. "mouse:272", hl.dsp.window.drag(), { mouse = true }) -- Move window.
hl.bind(mainMod .. " + " .. "mouse:273", hl.dsp.window.resize(), { mouse = true }) -- Resize window.

-- Audio control with multimedia keys.
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true }) -- Next track.
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true }) -- Previous track.
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true }) -- Play/pause.
hl.bind("XF86AudioStop", hl.dsp.exec_cmd("playerctl stop"), { locked = true }) -- Stop playback.
hl.bind("CTRL + SHIFT" .. " + " .. 1, hl.dsp.exec_cmd("pactl set-default-sink sunshine-audio"), { locked = true }) -- Switch audio sink to headphones and sunshine.
hl.bind("CTRL + SHIFT" .. " + " .. 2, hl.dsp.exec_cmd("pactl set-default-sink speakers-audio"), { locked = true }) -- Switch audio sink to speakers.

-- Multimedia keys for volume and LCD brightness.
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume-control.sh -i"), { locked = true }) -- Raise volume.
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume-control.sh -d"), { locked = true }) -- Lower volume.
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true }) -- Toggle mute.
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true }) -- Toggle mic mute.
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true }) -- Increase brightness.
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true }) -- Decrease brightness.

-- Generic key passthrough
-- hl.bind("F1", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F1.
-- hl.bind("F2", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F2.
-- hl.bind("F3", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F3.
-- hl.bind("F4", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F4.
-- hl.bind("F5", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F5.
-- hl.bind("F6", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F6.
-- hl.bind("F7", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F7.
-- hl.bind("F8", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F8.
-- hl.bind("F9", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for F9.
-- hl.bind("F10", hl.dsp.pass({window ="class:^(.*)$"})) -- Passthrough for F10.
-- hl.bind("F11", hl.dsp.pass({window ="class:^(.*)$"})) -- Passthrough for F11.
-- hl.bind("F12", hl.dsp.pass({window ="class:^(.*)$"})) -- Passthrough for F12.
-- hl.bind("Pause", hl.dsp.pass({window = "class:^(.*)$"})) -- Passthrough for Pause.
-- hl.bind("Scroll_Lock", hl.dsp.pass({window ="class:^(.*)$"})) -- Passthrough for Scroll Lock.

-- TeamSpeak passthrough
hl.bind("F9", hl.dsp.pass({window = "class:^(TeamSpeak)$"})) -- TeamSpeak passthrough for F9.
hl.bind("F10", hl.dsp.pass({window = "class:^(TeamSpeak)$"})) -- TeamSpeak passthrough for F10.
hl.bind("F11", hl.dsp.pass({window = "class:^(TeamSpeak)$"})) -- TeamSpeak passthrough for F11.
hl.bind("F12", hl.dsp.pass({window = "class:^(TeamSpeak)$"})) -- TeamSpeak passthrough for F12.
hl.bind("Pause", hl.dsp.pass({window = "class:^(TeamSpeak)$"})) -- TeamSpeak passthrough for Pause.
hl.bind("Scroll_Lock", hl.dsp.pass({window = "class:^(TeamSpeak)$"})) -- TeamSpeak passthrough for Scroll Lock.

-- Discord passthrough
hl.bind("Pause", hl.dsp.pass({window = "class:^(discord)$"})) -- Discord passthrough for Pause.

-- Minecraft passthrough
hl.bind("F1", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F1.
hl.bind("F2", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F2.
hl.bind("F3", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F3.
hl.bind("F4", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F4.
hl.bind("F5", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F5.
hl.bind("F6", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F6.
hl.bind("F7", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F7.
hl.bind("F8", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F8.
hl.bind("F9", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F9.
hl.bind("F10", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F10.
hl.bind("F11", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F11.
hl.bind("F12", hl.dsp.pass({window = "class:^(Minecraft.*)$"})) -- Minecraft passthrough for F12.


--#############################
--## WINDOWS AND WORKSPACES ###
--#############################

-- Web Browsers
hl.window_rule({
    name  = "Firefox",
    match = {
        class = "^(firefox)$",
    },
    workspace = "1"
})

hl.window_rule({
    name  = "Google Chrome",
    match = {
        class = "^(google-chrome)$",
    },
    workspace = "1"
})

-- Code Editors
hl.window_rule({
    name  = "Visual Studio Code",
    match = {
        class = "^(code)$",
    },
    workspace = "2"
})

-- Media
hl.window_rule({
    name  = "Spotify",
    match = {
        class = "^(Spotify)$",
    },
    workspace = "3"
})

hl.window_rule({
    name  = "Stremio",
    match = {
        class = "^(com.stremio.stremio)$",
    },
    workspace = "3"
})

hl.window_rule({
    name  = "MPV",
    match = {
        class = "^(mpv)$",
    },
    workspace = "3"
})

hl.window_rule({
    name  = "OBS",
    match = {
        class = "^(com.obsproject.Studio)$",
    },
    workspace = "3"
})

-- Games
hl.window_rule({
    name  = "Minecraft",
    match = {
        class = "^(Minecraft.*)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Steam Games",
    match = {
        class = "^(steam_app.*)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Terraria",
    match = {
        class = "^(Terraria.*)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = ".NET (Wine)",
    match = {
        class = "^(dotnet)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Parsec",
    match = {
        class = "^(parsecd)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "ShadPS4",
    match = {
        class = "^(shadps4)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Moonlight",
    match = {
        class = "^(com.moonlight_stream.Moonlight)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Ryujinx",
    match = {
        class = "^(Ryujinx)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Citron",
    match = {
        class = "^(org.citron_emu.citron)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Eden",
    match = {
        class = "^(eden)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Sudachi",
    match = {
        class = "^(org.sudachi_emu.sudachi)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Hollow Knight",
    match = {
        class = "^(hollow_knight.x86_64)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Forager",
    match = {
        class = "^(forager.exe)$",
    },
    workspace = "4"
})

hl.window_rule({
    name  = "Vampire Survivors",
    match = {
        class = "^(VampireSurvivors.exe)$",
    },
    workspace = "4"
})

-- Terminal Emulators
hl.window_rule({
    name  = "Kitty",
    match = {
        class = "^(kitty)$",
    },
    workspace = "5"
})

-- Game Launchers
hl.window_rule({
    name  = "Steam",
    match = {
        class = "^(steam)$",
    },
    workspace = "6"
})

hl.window_rule({
    name  = "Heroic Games Launcher",
    match = {
        class = "^(heroic)$",
    },
    workspace = "6"
})

hl.window_rule({
    name  = "Minecraft Launcher",
    match = {
        class = "^(Minecraft Launcher)$",
    },
    workspace = "6"
})

hl.window_rule({
    name  = "Hydra Launcher",
    match = {
        class = "^(hydralauncher)$",
    },
    workspace = "6"
})

hl.window_rule({
    name  = "Modrinth",
    match = {
        class = "^(modrinth-app|ModrinthApp)$",
    },
    workspace = "6"
})

hl.window_rule({
    name  = "Lutris",
    match = {
        class = "^(net.lutris.Lutris)$",
    },
    workspace = "6"
})

hl.window_rule({
    name  = "RPCS3",
    match = {
        class = "^(rpcs3)$",
    },
    workspace = "6"
})

hl.window_rule({
    name  = "CurseForge",
    match = {
        class = "^(CurseForge)$",
    },
    workspace = "6"
})

-- Chat
hl.window_rule({
    name  = "Slack",
    match = {
        class = "^(slack)$",
    },
    workspace = "7"
})

hl.window_rule({
    name  = "Telegram",
    match = {
        class = "^(org.telegram.desktop)$",
    },
    workspace = "7"
})

hl.window_rule({
    name  = "Discord",
    match = {
        class = "^(discord)$",
    },
    workspace = "7"
})

hl.window_rule({
    name  = "Vesktop",
    match = {
        class = "^(vesktop)$",
    },
    workspace = "7"
})

hl.window_rule({
    name  = "WhatsApp",
    match = {
        class = "^(whatsapp.*)$",
    },
    workspace = "7"
})

hl.window_rule({
    name  = "WhatsApp Linux Client",
    match = {
        class = "^(walc)$",
    },
    workspace = "7"
})

hl.window_rule({
    name  = "Beeper",
    match = {
        class = "^(Beeper)$",
    },
    workspace = "7"
})

hl.window_rule({
    name  = "Signal",
    match = {
        class = "^(Signal)$",
    },
    workspace = "7"
})

hl.window_rule({
    name  = "TeamSpeak",
    match = {
        class = "^(TeamSpeak)$",
    },
    workspace = "7"
})

-- Office
hl.window_rule({
    name  = "Gimp",
    match = {
        class = "^(gimp.*)$",
    },
    workspace = "8"
})

hl.window_rule({
    name  = "Libre Office",
    match = {
        class = "^(libreoffice-startcenter)$",
    },
    workspace = "8"
})

hl.window_rule({
    name  = "Eye of Gnome",
    match = {
        class = "^(eog)$",
    },
    workspace = "8"
})

-- File Explorers
hl.window_rule({
    name  = "Thunar",
    match = {
        class = "^([tT]hunar)$",
    },
    workspace = "9"
})

-- Misc
hl.window_rule({
    name  = "qBittorrent",
    match = {
        class = "^(org.qbittorrent.qBittorrent)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "Btop",
    match = {
        class = "^(btop)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "Blueman Manager",
    match = {
        class = "^(blueman-manager)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "Nwg Look",
    match = {
        class = "^(nwg-look)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "Qt Control Center",
    match = {
        class = "^(qt[56]ct)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "SQLite Browser",
    match = {
        class = "^(sqlitebrowser)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "QpwGraph",
    match = {
        class = "^(org.rncbc.qpwgraph)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "DroidCam",
    match = {
        class = "^(droidcam)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "RQuickShare",
    match = {
        class = "^(rquickshare)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "Scrcpy",
    match = {
        class = "^(scrcpy)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "Deadlock Mod Manager",
    match = {
        class = "^(deadlock-modmanager)$",
    },
    workspace = "10"
})

hl.window_rule({
    name  = "Satisfactory Mod Manager",
    match = {
        class = "^(Satisfactory Mod Manager)$",
    },
    workspace = "10"
})

-- Always Open In Background

hl.window_rule({
    name  = "Thunderbird",
    match = {
        class = "^(org.mozilla.Thunderbird)$",
    },
    workspace = "special"
})

hl.window_rule({
    name  = "Betterbird",
    match = {
        class = "^(eu.betterbird.Betterbird)$",
    },
    workspace = "special"
})

hl.window_rule({
    name  = "KeePassXC",
    match = {
        class = "^(org.keepassxc.KeePassXC)$",
    },
    workspace = "special"
})

-- Behaviour Window Rules
hl.window_rule({
    name  = "Supress Maximize",
    match = {
        class = ".*",
    },
    suppress_event = "maximize"
})

hl.window_rule({
    name  = "XWayland Video Bridge Fixes",
    match = {
        class = "xwaylandvideobridge",
    },
    no_initial_focus = true,
    no_focus = true,
    no_anim = true,
    no_blur = true,
    max_size = { 1, 1 },
    opacity = 0.0,
})

hl.window_rule({
    name  = "Volume Control As Floating Window",
    match = {
        class = "^(pavucontrol)$",
    },
    float = true,
    pin = true,
})

hl.window_rule({
    name  = "Volume Control Size And Positioning",
    match = {
        class = "^(pavucontrol)$",
        title = "^(Volume Control)$",
    },
    size = { 800, 500 },
    move = { 1100, 60 },
})

-- Keep Steam notification from auto-focusing.
hl.window_rule({
    name  = "Steam notification no focus",
    match = {
        class = "^(steam)$",
        title = "^(notificationtoasts_.*_desktop)$",
    },
    no_initial_focus = true
})

-- Tile the main Steam window.
hl.window_rule({
    name  = "Tile main Steam window",
    match = {
        class = "^(steam)$",
        title = "^(Steam)$",
    },
    tile = true
})

-- Make popup Steam windows float.
hl.window_rule({
    name  = "Floating Steam popup windows",
    match = {
        class = "^(steam)$",
        title = "^(Steam Settings)$",
    },
    float = true
})

-- Open Minecraft in fullscreen.
hl.window_rule({
    name  = "Minecraft fullscreen",
    match = {
        class = "^(Minecraft.*)$",
    },
    fullscreen = true
})

-- Open btop maximized.
hl.window_rule({
    name  = "match_class___btop__",
    match = {
        class = "^(btop)$",
    },
    maximize = true
})

-- Workspace Rules
hl.workspace_rule({
    workspace = 1,
    monitor = "DP-1",
    default = true,
})

hl.workspace_rule({
    workspace = 2,
    monitor = "DP-1",
})

hl.workspace_rule({
    workspace = 3,
    monitor = "DP-1",
})

hl.workspace_rule({
    workspace = 4,
    monitor = "DP-1",
})

hl.workspace_rule({
    workspace = 5,
    monitor = "DP-1",
})

hl.workspace_rule({
    workspace = 6,
    monitor = "DP-2",
    default = true,
})

hl.workspace_rule({
    workspace = 7,
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = 8,
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = 9,
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = 10,
    monitor = "DP-2",
})

