{
  description = "Hermes Antares Bridge — RabbitMQ gateway plugin for Hermes Agent";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      forAllSystems = function:
        nixpkgs.lib.genAttrs
          [
            "x86_64-linux"
            "aarch64-linux"
            "x86_64-darwin"
            "aarch64-darwin"
          ]
          (system:
            function (import nixpkgs { inherit system; })
          );
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          name = "hermes-antares-bridge-dev";
          packages = [
            (pkgs.python312.withPackages (ps: [
              ps.aio-pika
            ]))
          ];
          shellHook = ''
            echo "🐇 Hermes Antares Bridge dev shell"
            echo "Python: $(python --version)"
          '';
        };
      });

      packages = forAllSystems (pkgs: {
        default = pkgs.callPackage ./package.nix { };
      });
    };
}
