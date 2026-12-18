{
  description = "NixOS configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      nixos-hardware,
      self,
      ...
    }:
    let
      system = "x86_64-linux";
    in
    {
      apps.${system} = {
        default = {
          type = "app";
          program = "${self.nixosConfigurations.vm.config.system.build.vm}/bin/run-nixvm-vm";
        };
      };

      nixosConfigurations = {
        # nix build  ./#nixosConfigurations.vm.config.system.build.vm
        vm = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./vm.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.users."nixvm" = import ./home.nix;
            }
          ];
        };

        # sudo nixos-rebuild switch --flake .#lenovo
        lenovo = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./lenovo.nix
            nixos-hardware.nixosModules.lenovo-ideapad-15arh05
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.users."lenovo" = import ./home.nix;
            }
          ];
        };
      };
    };
}
