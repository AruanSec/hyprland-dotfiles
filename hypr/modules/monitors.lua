
-- Monitor configuration

-- Automatically use the preferred resolution,
-- automatic positioning and automatic scaling.

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@60",
    position = "auto",
    scale = "1.25",
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1360x768@60",
    position = "auto",
    scale = "1.0",
})