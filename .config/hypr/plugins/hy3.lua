local vars = require("variables")
local mainMod = vars.mainMod
local directions = vars.directions

local hy3 = hl.plugin.hy3

if not hy3 then
  return false
end

hl.config({

  plugin = {
    hy3 = {
      tab_first_window = false,

      autotile = {
        enable = false,
      },

      tabs = {
        colors = {
          active        = "0x7aa2f7ff",
          active_border = "0xff7aa2f7",
          active_text   = "0xff000000",
        },
      }
    }
  },

})

local function get_xy(value)
    if type(value) ~= "table" then
        return nil, nil
    end

    return value.x or value[1], value.y or value[2]
end

local function contains_point(win, cursor)
    if win == nil or cursor == nil then
        return false
    end

    local wx, wy = get_xy(win.at)
    local ww, wh = win.size.x, win.size.y

    local cx, cy = cursor.x, cursor.y

    return cx >= wx and cx < wx + ww and cy >= wy and cy < wy + wh
end

local function focus_window_under_mouse(workspace)
    local cursor = hl.get_cursor_pos()
    local windows = hl.get_workspace_windows(workspace)

    if windows == nil then
        return
    end

    for _, win in ipairs(windows) do
        if contains_point(win, cursor) then
            hl.dispatch(hl.dsp.focus({ window = win }))
            return
        end
    end
end

local function hy3_move_to_workspace_and_refocus(target_ws)
    return function()
        local current_ws = hl.get_active_workspace()

        hl.dispatch(hy3.move_to_workspace(tostring(target_ws), {
            follow = false,
            warp = false,
        }))

        focus_window_under_mouse(current_ws)
    end
end

local bindings = {
    [mainMod .. " + w"] = hy3.change_group("tab"),
    [mainMod .. " + e"] = hy3.change_group("untab"),
    [mainMod .. " + b"] = hy3.make_group("h", { toggle = true }),
    [mainMod .. " + v"] = hy3.make_group("v", { toggle = true }),
}

for key, direction in pairs(directions) do
    bindings[mainMod .. " + " .. key] = assert(hy3.move_focus(direction))
    bindings[mainMod .. " + SHIFT + " .. key] = assert(hy3.move_window(direction))
end

for i = 1, 10 do
    -- Validate the factory during configuration, not just at keypress time.
    assert(hy3.move_to_workspace(tostring(i), { follow = false, warp = false }))
    bindings[mainMod .. " + SHIFT + " .. (i % 10)] = hy3_move_to_workspace_and_refocus(i)
end

assert(bindings[mainMod .. " + w"] and bindings[mainMod .. " + e"]
    and bindings[mainMod .. " + b"] and bindings[mainMod .. " + v"])

hl.config({
    plugin = {
        hy3 = {
            tab_first_window = false,

            autotile = {
                enable = false,
            },

            tabs = {
                colors = {
                    active        = "0x7aa2f7ff",
                    active_border = "0xff7aa2f7",
                    active_text   = "0xff000000",
                },
            }
        }
    },
})

return bindings
