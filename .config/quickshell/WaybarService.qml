import QtQuick
import Quickshell
import Quickshell.Io

Scope {
  Process {
    id: waybar
    running: true
    command: ["waybar", "--config", "/home/andrea/.config/waybar/hypr-config.jsonc"]
  }

  IpcHandler {
    target: "waybar"

    function reload(): void {
      waybar.signal(12);
    }

    function start(): void {
      waybar.running = true;
    }

    function stop(): void {
      waybar.running = false;
    }

    function status(): bool {
      return waybar.running;
    }
  }
}
