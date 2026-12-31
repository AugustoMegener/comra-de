{ ... }:
{
  wayland.windowManager.hyprland.extraConfig = ''
    hl.on("hyprland.start", function()
      hl.exec_cmd("quickshell --daemonize")
      hl.exec_cmd("sleep 2; obsidian")
    end)
  '';
}
