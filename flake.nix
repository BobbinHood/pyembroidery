{
  description = "pyembroidery — Embroidery IO library";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        python = pkgs.python3;

        pyembroidery = python.pkgs.buildPythonPackage {
          pname = "pyembroidery";
          version = "1.5.1";
          format = "pyproject";

          src = ./.;

          nativeBuildInputs = [ python.pkgs.setuptools ];
          propagatedBuildInputs = [];

          # No test suite is bundled; skip the check phase.
          doCheck = false;

          meta = {
            description = "Embroidery IO library";
            homepage = "https://github.com/EmbroidePy/pyembroidery";
            license = pkgs.lib.licenses.mit;
            maintainers = [];
          };
        };
      in
      {
        packages = {
          default = pyembroidery;
          pyembroidery = pyembroidery;
        };

        # `nix develop` shell with the package and a Python interpreter available.
        devShells.default = pkgs.mkShell {
          packages = [
            (python.withPackages (ps: [ pyembroidery ]))
          ];
        };
      }
    );
}