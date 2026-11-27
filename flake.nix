{
  description = "My NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.kronus = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ ./hosts/kronus/configuration.nix ];
    };
  };
}