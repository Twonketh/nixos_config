{
  description = "My NixOS config"; #Just for humans

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = { url = "github:nix-community/home-manager"; inputs.nixpkgs.follows = "nixpkgs"; };
    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    caelestia-dots = {
      url = "github:caelestia-dots/caelestia";
      flake = false;
    };
    preservation.url = "github:nix-community/preservation";
  }; # This is the flake input that provides the Nixpkgs package set. Essentially what different things my specific repo should use to build the system. In this case, it is using the unstable channel of NixOS.

  outputs = { nixpkgs, home-manager, caelestia-shell, caelestia-dots, preservation, ... }: {
    nixosConfigurations.kronus = nixpkgs.lib.nixosSystem {#nixosSystem makes the settings into a full operating system.
      system = "x86_64-linux";#Type of processor architecture. In this case, it is a 64-bit Intel/AMD processor.
      specialArgs = { inherit caelestia-dots; };
      modules = [ 
        ./hosts/kronus/configuration.nix 
        home-manager.nixosModules.home-manager
        { home-manager.sharedModules = [caelestia-shell.homeManagerModules.default ]; }
        preservation.nixosModules.preservation
        ];
      #This is the path to the configuration.nix file that contains the specific settings for this machine. More files can be added to the modules array to include more configurations.
    };
  };
}