inputs:
{ pkgs, ... }:
{
  wayland.windowManager.hyprland.plugins = [
    (pkgs.callPackage inputs.shadows-plus-plus { })
  ];

  wayland.windowManager.hyprland.extraLuaFiles."appearance" = {
    content = ./appearance.lua;
    autoLoad = true;
  };
}
