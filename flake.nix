{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    packages.${system}.roland = pkgs.rustPlatform.buildRustPackage {
      pname = "roland";
      version = "9999";

      src = pkgs.fetchFromGitHub {
        owner = "oknozor";
        repo = "roland";
        tag = "78351b998528bd335947fb59ea3e10c331c33331";
        hash = "sha256-gyWnahj1A+iXUQlQ1O1H1u7K5euYQOld9qWm99Vjaeg=";
      };

      cargoHash = "sha256-9atn5qyBDy4P6iUoHFhg+TV6Ur71fiah4oTJbBMeEy4=";

      meta = {
        description = "A simple touch gesture recognizer for Linux, built on top of the input crate.";
        homepage = "https://github.com/oknozor/roland";
        #license = nixpkgs.lib.licenses.unfree;
        maintainers = [ ];
      };
    };

    packages.${system}.default = self.packages.${system}.roland;
    formatter.${system} = pkgs.nixpkgs-fmt;

  };
}
