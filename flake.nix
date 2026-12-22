{
  description = "A flake packaging [grawlix](https://codeberg.org/islet/grawlix)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";

    grawlix = {
      url = "git+https://codeberg.org/islet/grawlix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-utils.follows = "flake-utils";
      };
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
