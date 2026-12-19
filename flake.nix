{
  description = "Sharparam's personal website";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;
      systems = lib.systems.flakeExposed;
      forAllSystems =
        func:
        lib.genAttrs systems (
          system:
          let
            pkgs = nixpkgs.legacyPackages.${system};
          in
          func {
            inherit system pkgs;
            # Shared by the package and the dev shell.
            nodejs = pkgs.nodejs_26;
            pnpm = pkgs.pnpm;
          }
        );
    in
    {
      packages = forAllSystems (
        {
          pkgs,
          nodejs,
          pnpm,
          ...
        }:
        {
          default = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
            pname = "sharparam-site";
            version = (lib.importJSON ./package.json).version;

            # Only list things required for the site,
            # to avoid unnecessary rebuilds.
            src = lib.fileset.toSource {
              root = ./.;
              fileset = lib.fileset.unions [
                ./package.json
                ./pnpm-lock.yaml
                ./astro.config.mjs
                ./tsconfig.json
                ./src
                ./public
              ];
            };

            nativeBuildInputs = [
              nodejs
              pnpm
              pkgs.pnpmConfigHook
            ];

            pnpmDeps = pkgs.fetchPnpmDeps {
              inherit (finalAttrs) pname version src;
              inherit pnpm;
              fetcherVersion = 5;
              # Update when pnpm-lock.yaml changes:
              #   nix-update --flake --version=skip default
              hash = "sha256-vM7V2jIgWZhfsTclb4/EPB2Z5D6/BDsWX4IhX1R+1pw=";
            };

            env.ASTRO_TELEMETRY_DISABLED = "1";

            buildPhase = ''
              runHook preBuild
              pnpm build
              runHook postBuild
            '';

            installPhase = ''
              runHook preInstall
              cp -r dist $out
              runHook postInstall
            '';
          });
        }
      );

      devShells = forAllSystems (
        {
          pkgs,
          nodejs,
          pnpm,
          ...
        }:
        {
          default = pkgs.mkShell {
            packages = [
              nodejs
              pnpm
              pkgs.nix-update
            ];
          };
        }
      );
    };
}
