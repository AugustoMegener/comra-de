inputs:
{ pkgs, ... }:
{
  imports = [
    (import ./hyprland inputs)
    ./xdg
    ./programs-styles
  ];

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    gtk4 = {
      enable = true;

      theme = {
        name = "adw-gtk3-dark";
        package = pkgs.adw-gtk3;
      };
    };
  };

  qt.enable = true;

  xdg.configFile."quickshell".source = inputs.bolcshell;
}
