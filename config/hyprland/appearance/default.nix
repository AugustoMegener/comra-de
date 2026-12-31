inputs:
{ pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    plugins = [
      ((pkgs.callPackage inputs.shadows-plus-plus { }).overrideAttrs {
        patches = [ ./no-notification.patch ];
      })
    ];

    extraConfig = ''
      hl.permission(".*shadows-plus-plus.*", "plugin", "allow")
    '';

    extraLuaFiles."appearance" = {
      content = ./appearance.lua;
      autoLoad = true;
    };
  };
}
