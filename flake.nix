{
  description = "Hermes Antares Bridge — RabbitMQ gateway plugin for Hermes Agent";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          name = "hermes-antares-bridge-dev";
          packages = [
            (pkgs.python311.withPackages (ps: [
              ps.aio-pika
            ]))
          ];
          shellHook = ''
            echo "🐇 Hermes Antares Bridge dev shell"
            echo "Python: $(python --version)"
          '';
        };

        packages.default = pkgs.callPackage ./package.nix { };
      }
    );
}
