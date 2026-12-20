-- Programs
local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "rofi -show drun"
local browser     = "firefox"

local mainMod = "SUPER"

local function key(k)
    return mainMod .. " + " .. k
end

-- Apps and window actions
hl.bind(key("RETURN"), hl.dsp.exec_cmd(terminal))
hl.bind(key("B"),      hl.dsp.exec_cmd(browser))
hl.bind(key("Q"),      hl.dsp.window.close())
hl.bind(key("N"),      hl.dsp.exec_cmd("hyprctl hyprsunset temperature 5000k"))
hl.bind(key("M"),      hl.dsp.exec_cmd("hyprctl hyprsunset identity"))
hl.bind(key("L"),      hl.dsp.exec_cmd("~/.config/hypr/Scripts/hyprlock/hyprlock.sh"))
hl.bind(key("S"),         hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures"))
hl.bind(key("SHIFT + S"), hl.dsp.exec_cmd("hyprshot -m output -o ~/Pictures"))
hl.bind(key("E"),      hl.dsp.exec_cmd(fileManager))
hl.bind(key("V"),      hl.dsp.window.float({ action = "toggle" }))
hl.bind(key("D"),      hl.dsp.exec_cmd(menu))
hl.bind(key("P"),      hl.dsp.window.pseudo()) -- dwindle
hl.bind(key("F"),      hl.dsp.window.fullscreen())

-- Move focus with mainMod + arrow keys (was commented out in your old config)
-- hl.bind(key("left"),  hl.dsp.focus({ direction = "left" }))
-- hl.bind(key("right"), hl.dsp.focus({ direction = "right" }))
-- hl.bind(key("up"),    hl.dsp.focus({ direction = "up" }))
-- hl.bind(key("down"),  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local k = i % 10 -- workspace 10 is on key 0
    hl.bind(key(k),              hl.dsp.focus({ workspace = i }))
    hl.bind(key("SHIFT + " .. k), hl.dsp.window.move({ workspace = i }))
end

-- Scratchpad.
-- CONFLICT: your old config also bound SUPER+S here, on top of the screenshot
-- bind above, so both fired at once. Kept as in the original, commented out;
-- pick a free key (e.g. SUPER + grave) and uncomment.
-- hl.bind(key("grave"), hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(key("SHIFT + grave"), hl.dsp.window.move({ workspace = "special:magic" }))

-- Cycle through existing workspaces
hl.bind(key("left"),  hl.dsp.focus({ workspace = "e-1" }))
hl.bind(key("right"), hl.dsp.focus({ workspace = "e+1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(key("mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key("mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness (bindel = locked + repeating)
local el = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), el)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      el)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     el)
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   el)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  el)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  el)

-- Media (bindl = locked). Requires playerctl
local l = { locked = true }
hl.bind(key("PERIOD"), hl.dsp.exec_cmd("playerctl next"),       l)
hl.bind(key("SLASH"),  hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind(key("COMMA"),  hl.dsp.exec_cmd("playerctl previous"),   l)

hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       l) -- doesnt work with my airpods
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   l) -- doesnt work with my airpods
