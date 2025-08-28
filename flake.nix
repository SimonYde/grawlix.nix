{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";

    grawlix = {
      url = "github:jo1gi/grawlix";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      grawlix,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.default = self.packages.${system}.grawlix;
        packages.grawlix = pkgs.callPackage ./package.nix { inherit grawlix; };
      }
    );
}
