{ config, pkgs, ... }:
let
  shadows-plus-plus = {
    url = "github:ttoino/shadows-plus-plus/0924bcc7b97831bedb350172c6c00365d31cb2e9";
    flake = false;
  };
in
{
  wayland.windowManager.hyprland.plugins = [
    (pkgs.callPackage "${shadows-plus-plus}/default.nix" {
      hyprland = config.wayland.windowManager.hyprland.package;
    })
  ];

  wayland.windowManager.hyprland.extraLuaFiles."appearance" = {
    content = ./appearance.lua;
    autoLoad = true;
  };
}
