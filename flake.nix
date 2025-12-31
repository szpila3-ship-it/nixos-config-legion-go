{
  description = "NixOS configuration for Lenovo Legion Go";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-24.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations.legion-go = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      # 👇 zostawiamy – przyda się później
      specialArgs = { inherit inputs; };

      modules = [
        # HOST
        ./hosts/legion-go/configuration.nix

        # HOME MANAGER
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;

          home-manager.users.draxmen =
            import ./home/draxmen.nix;

          # 👇 na razie tylko inputs
          home-manager.extraSpecialArgs = {
            inherit inputs;
          };

          home-manager.backupFileExtension = "backup";
        }
      ];
    };
  };
}
