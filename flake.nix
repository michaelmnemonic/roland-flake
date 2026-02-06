{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: {

    packages.x86_64-linux.roland = nixpkgs.legacyPackages.x86_64-linux.pkgs.rustPlatform.buildRustPackage {
      pname = "roland";
      version = "9999";

      src = nixpkgs.legacyPackages.x86_64-linux.pkgs.fetchFromGitHub {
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

    packages.x86_64-linux.default = self.packages.x86_64-linux.roland;

  };
}
