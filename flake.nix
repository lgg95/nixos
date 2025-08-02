{
  description = "A very basic flake";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };
  outputs = { self, nixpkgs, home-manager, ... } : 
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
       modules = [ ./configuration.nix ];
    };
    homeConfigurations = {
       lgg = home-manager.lib.homeManagerConfigurarion {
           pkgs = nixpkgs.legacyPackages. "x86_64-linux";
           modules = [ ./home.nix ];
       };
    };   
  };
}
