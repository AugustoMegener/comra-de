inputs:
{ pkgs, config, ... }:
let
  knyHyprcursor = import ./kny-hyprcursor.nix { inherit pkgs; };
  dynamicCursors = pkgs.hyprlandPlugins.hypr-dynamic-cursors;

  greeterConfig = pkgs.writeText "greeter-hyprland.lua" ''
    hl.config({
      animations = { enabled = false },
      misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        background_color = "rgba(00000000)",
      },
    })

    ${builtins.readFile ../hyprland/hypr-dynamic-cursors/config.lua}

    hl.on("hyprland.start", function()
      hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
      hl.exec_cmd("${pkgs.hyprland}/bin/hyprctl plugin load ${dynamicCursors}/lib/lib${dynamicCursors.pname}.so")
      hl.exec_cmd("${pkgs.quickshell}/bin/quickshell --path ${inputs.bolcshell}/greetd.qml; ${pkgs.hyprland}/bin/hyprctl dispatch exit")
    end)
  '';
in
{
  users.users.greeter = {
    home = "/var/lib/greeter";
    createHome = true;
  };

  services.greetd = {
    enable = true;
    settings.default_session = {
      user = "greeter";
      command = "${pkgs.systemd}/bin/systemd-cat -t greeter ${pkgs.coreutils}/bin/env XDG_DATA_DIRS=${knyHyprcursor}/share:${config.services.displayManager.sessionData.desktops}/share HYPRCURSOR_THEME=kny-hyprcursor HYPRCURSOR_SIZE=30 XCURSOR_THEME=kny-hyprcursor XCURSOR_SIZE=30 ${pkgs.hyprland}/bin/start-hyprland --path ${pkgs.hyprland}/bin/Hyprland -- --config ${greeterConfig}";
    };
  };
}
