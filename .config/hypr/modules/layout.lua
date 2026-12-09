local vars = require("variables")
local mainMod = vars.mainMod
local directions = vars.directions

hl.config({
    general = { layout = "dwindle" },
    -- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
    dwindle = {
        force_split = 2,
        preserve_split = true,
        smart_resizing = false,
    },

    -- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
    master = {
        new_status = "master",
    },

    -- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

local bindings = {}

for key, direction in pairs(directions) do
    bindings[mainMod .. " + " .. key] = hl.dsp.focus({ direction = direction })
    bindings[mainMod .. " + SHIFT + " .. key] = hl.dsp.window.move({ direction = direction })
end

for i = 1, 10 do
    bindings[mainMod .. " + SHIFT + " .. (i % 10)] =
        hl.dsp.window.move({ workspace = i, follow = false })
end

if vars.enableHy3 then
    local ok, pluginBindings = pcall(require, "plugins.hy3")
    if ok and type(pluginBindings) == "table" then
        for key, dispatcher in pairs(pluginBindings) do
            bindings[key] = dispatcher
        end
        hl.config({ general = { layout = "hy3" } })
    elseif not ok then
        print("[hyprland] hy3: " .. tostring(pluginBindings))
    end
end

for key, dispatcher in pairs(bindings) do
    hl.bind(key, dispatcher)
end
