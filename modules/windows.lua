--------- WINDOW RULES ---------

hl.window_rule({
    match = {
        class = ".*"
    },
    suppress_event = "maximize"
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    match = {
        class = "^(zen)$"
    },
    workspace = "5",
    opaque = true
})

hl.window_rule({
    match = {
        class = "^(jetbrains-.*)",
        title = "^(win.*)"
    },
    float = true
})

hl.window_rule({
    match = {
        class = "^(jetbrains-.*)",
    },
    no_initial_focus = true
})

hl.window_rule({
    match = {
        title = "^(Picture-in-Picture.*)$",
    },
    float = true,
    pin = true,
    size = { 685, 385 }
})

hl.window_rule({
    match = {
        class = "^(steam)$",
        title = "^()$",
    },
    stay_focused = true,
    min_size = { 1, 1 }
})

-- hl.window_rule({
--     match = {
--         class = "^(steam_app_2828500)$"
--     },
--     float = true
-- })

-- UNITY FIXES --

hl.window_rule({
    match = {
        class = "^(Unity.*)$",
        title = "^(.*Color.*)|(Select.*)|(.*AddComponent.*)$"
    },
    float = true,
    stay_focused = true,
    min_size = { 1, 1 },
    no_blur = true,
})

-- hl.on("window.open", function(w)
--     if w.initial_title ~= "UnityEditor.ObjectSelector" and w.initial_title ~= "Color" and not w.class:find("Unity", 1, true) then return end

--     hl.timer(function()
--         local cur = hl.get_cursor_pos()
--         local sz = w.size or {}
--         local ww = sz.x or sz[1] or 600
--         hl.dispatch(hl.dsp.window.move({ x = cur.x - ww, y = cur.y, window = w }))
--     end, { timeout = 1, type = "oneshot" })
-- end)