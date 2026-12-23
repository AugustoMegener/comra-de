inputs:
{ pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    plugins = [ (pkgs.callPackage inputs.shadows-plus-plus { }) ];

    extraConfig = ''
      hl.permission(".*shadows-plus-plus.*", "plugin", "allow")
    '';

    extraLuaFiles."appearance" = {
      content = ./appearance.lua;
      autoLoad = true;
    };
  };
}
