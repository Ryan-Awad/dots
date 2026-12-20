-- https://wiki.hypr.land/configuring/core/monitors/
-- Converted from monitors.conf

-- Laptop panel, sits below-left of the 4K screen (bottom edges line up)
hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60",
    position = "0x540",
    scale    = "1",
    vrr      = 0,
})

-- External 4K screen, to the right of the laptop
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "3840x2160@60",
    position = "1920x0",
    scale    = "1",
    vrr      = 0,
})

-- Fallback for any other screen (client projectors, docks, etc.)
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

