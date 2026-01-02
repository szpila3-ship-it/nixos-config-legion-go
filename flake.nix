{
  description = "Legion Go NixOS Configuration - Modular";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations = {
      legion-go = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        
        modules = [
          ./configuration.nix
          ./hosts/legion-go/default.nix
          
          {
            nixpkgs.config.allowUnfree = true;
          }
        ];
      };
    };
  };
}
