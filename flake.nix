{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    bolcshell = {
      url = "github:AugustoMegener/bolcshell";
      flake = false;
    };
    walker = {
      url = "github:abenz1267/walker";
    };
  };
  outputs =
    inputs@{ home-manager, nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      nixosModules.greeter = import ./config/greeter inputs;

      homeModules.default = { pkgs, ... }: {
        imports = [ inputs.walker.homeManagerModules.default (import ./config inputs) ];
        home.packages = [
          pkgs.quickshell
        ];
      };

      homeConfigurations = forAllSystems (
        system:
        home-manager.lib.homeManagerConfiguration {
          extraSpecialArgs = { inherit inputs; };
          modules = [
            (import ./config inputs)
          ];
        }
      );
    };
}
