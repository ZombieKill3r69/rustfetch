{
  description = "A neofetch-like program writen in Rust";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in {
          default = pkgs.rustPlatform.buildRustPackage {
            pname = "rustfetch";
            version = "0.1.1";
            src = self;
            cargoLock.lockFile = ./Cargo.lock;

            meta = {
              description = "A neofetch-like program writen in Rust";
              mainProgram = "rustfetch";
              platforms = systems;
            };
          };
        });
    };
}
