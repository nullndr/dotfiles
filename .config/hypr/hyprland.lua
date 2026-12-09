
local modules = {
    "modules.monitors",
    "modules.environment",
    "modules.permissions",
    "modules.appearance",
    "modules.animations",
    "modules.input",
    "modules.keybindings",
    "modules.rules",
    "modules.autostart",
    "modules.layout",
}

for _, module in ipairs(modules) do
    local ok, err = pcall(require, module)

    if not ok then
        print("[hyprland] " .. module .. ": " .. tostring(err))
    end
end