local vars = require("variables")

local screenlock = vars.screenlock
local mainMod = vars.mainMod
local terminal = vars.terminal
local menu = vars.menu
local scriptDir = vars.scriptDir

---------------------
---- KEYBINDINGS ----
---------------------
hl.bind("SUPER + l", hl.dsp.exec_cmd(screenlock))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + p", hl.dsp.exec_cmd("hyprpicker"))
hl.bind(mainMod .. " + SHIFT + e",
  hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + SHIFT + q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + u", hl.dsp.exec_cmd(scriptDir .. "/run-uxplay.sh"))
hl.bind(mainMod .. " + SHIFT + Space", function()
  local win = hl.get_active_window()
  if win then
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
  end
end)

-- Switch workspaces; moving windows is handled by modules.layout.
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + s", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + s", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("qs ipc call brightness increment"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("qs ipc call brightness decrement"), { locked = true, repeating = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(scriptDir .. "/audioctl.sh @DEFAULT_SINK@ increment"),
  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(scriptDir .. "/audioctl.sh @DEFAULT_SINK@ decrement"),
  { locked = true, repeating = true })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd(scriptDir .. "/audioctl.sh @DEFAULT_SINK@ toggle"),
  { locked = true, repeating = false })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(scriptDir .. "/audioctl.sh @DEFAULT_SOURCE@ toggle"),
  { locked = true, repeating = false })

hl.bind("XF86RotateWindows", hl.dsp.exec_cmd(scriptDir .. "/toggle-screen-rotation.sh"),
  { locked = false, repeating = false })

hl.bind(mainMod .. " + r", hl.dsp.submap("Resize"))

hl.define_submap("Resize", function()
  hl.bind(mainMod .. " + l", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
  hl.bind(mainMod .. "+ h", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
  hl.bind(mainMod .. "+ k", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
  hl.bind(mainMod .. "+ j", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })

  hl.bind("escape", hl.dsp.submap("reset"))
  hl.bind(mainMod .. "+ r", hl.dsp.submap("reset"))
end)

hl.bind("Print", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh save area"), { locked = false, repeating = false })
hl.bind(mainMod .. " + Print", hl.dsp.submap("Screenshot"), { locked = false, repeating = false })

hl.define_submap("Screenshot", function()
  hl.bind(mainMod .. " + s + v", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh save active"),
    { locked = false, repeating = false })
  hl.bind(mainMod .. " + c + v", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh copy active"),
    { locked = false, repeating = false })
  hl.bind(mainMod .. " + s + a", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh save area"),
    { locked = false, repeating = false })
  hl.bind(mainMod .. " + c + a", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh copy area"),
    { locked = false, repeating = false })
  hl.bind(mainMod .. " + s + o", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh save output"),
    { locked = false, repeating = false })
  hl.bind(mainMod .. " + c + o", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh copy output"),
    { locked = false, repeating = false })
  hl.bind(mainMod .. " + s + w", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh save window"),
    { locked = false, repeating = false })
  hl.bind(mainMod .. " + c + w", hl.dsp.exec_cmd(scriptDir .. "/toggle-screenshot.sh copy window"),
    { locked = false, repeating = false })

  hl.bind("escape", hl.dsp.submap("reset"))
  hl.bind("Print", hl.dsp.submap("reset"))
end)

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
