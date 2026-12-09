local vars = require("variables")

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
  hl.exec_cmd("qs")

  hl.exec_cmd("systemctl --user import-environment DISPLAY WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE SSH_AUTH_SOCK")

  hl.exec_cmd(vars.scriptDir .. "/start-polkit-agent.sh")

  hl.exec_cmd("systemctl --user start hyprpaper.service")

  hl.exec_cmd("hyprpm reload")
end)
