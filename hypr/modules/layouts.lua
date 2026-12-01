-- Layouts are a way to define how windows are arranged on the screen. Hyprland comes with a few layouts built-in, and you can also create your own.

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,

        -- When moving focus away from a fullscreen window, Hyprland by default focuses the next monitor. To move the tape instead,
        -- like niri, see https://wiki.hypr.land/configuring/layouts/scrolling-layout/#layout-handled-fullscreen
    },
})