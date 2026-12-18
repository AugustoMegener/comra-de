{ ... }:
{
  services.hyprpaper = {
    enable = false;
    settings = {
      preload = [ "~/Pictures/Backgrounds/bg-1.png" ];
      wallpaper = [
        {
          monitor = "";
         path = "~/Pictures/Backgrounds/bg-1.png";
        }
      ];
      splash = true;
    };
  };
}
