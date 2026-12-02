{
  description = "smkuehnhold's Swift AOC 2026";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.xz";
  };

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      inherit (pkgs) fetchSwiftPMDeps swift swiftpm;
      inherit (pkgs.lib) fileset;
      inherit (pkgs.stdenv) mkDerivation;
    in
    {
      packages.${system}.default = mkDerivation (finalAttrs: {
        pname = "swift-aoc-2026";
        version = "0.0.1";

        doCheck = true;

        src = fileset.toSource {
          root = ./.;
          fileset = fileset.unions [
            ./Package.swift
            ./Package.resolved
            ./Sources
            ./Tests
          ];
        };

        nativeBuildInputs = [
          swift
          swiftpm
        ];

        swiftpmDeps = fetchSwiftPMDeps {
          inherit (finalAttrs) pname version;
          src = fileset.toSource {
            root = ./.;
            fileset = fileset.unions [
              ./Package.swift
              ./Package.resolved
            ];
          };
          hash = "sha256-/BQY9A9z58o2hBOxNi53OKfxIxM1kSiiJCHTQ8aSQ0c=";
        };
      });
    };
}
