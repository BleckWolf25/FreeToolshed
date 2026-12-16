# @file flake.nix
#
# @version 1.0.0
# @author BleckWolf25
# @license MIT
#
# @summary Reproducible Nix development environment and site build for FreeToolshed.
#
# @description
# Pins the Node.js and pnpm toolchain required by package.json (node >=22,
# pnpm >=9, lockfileVersion 9.0) and exposes a dev shell (`nix develop`), a
# derivation that builds the production site (`nix build`), and the official
# Nix formatter (`nix fmt`). nixpkgs is pinned to a specific nixos-unstable
# commit so evaluation is deterministic; flake.lock is committed alongside.
#
# @since 15/12/2026

# ---------- ARGUMENTS
{
  description = "FreeToolshed — a collection of free and useful tools for everyone! No ads, robust tested.";

  # ---------- INPUTS
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/39b5f66b5e5b20ccd09f8bb68dfb44126068fe94";
  };

  # ---------- OUTPUTS
  outputs =
    { nixpkgs, ... }:
    let
      # ---------- LET BINDINGS
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems =
        f:
        nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      # ---------- DEV SHELLS
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          # DEVELOPMENT
          # pnpm_10 over the default pnpm (12.x): the 12.x package no longer
          # ships fetchDeps/configHook, and 10.x reads the project's
          # lockfileVersion 9.0 lockfile natively.
          packages = with pkgs; [
            nodejs_22
            pnpm_10
            git
          ];

          shellHook = ''
            echo "FreeToolshed dev shell — node $(node --version), pnpm $(pnpm --version)"
            echo "Run 'pnpm install --frozen-lockfile' first; e2e browsers via 'pnpm exec playwright install'."
          '';
        };
      });

      # ---------- PACKAGES
      packages = forAllSystems (pkgs: {
        default = pkgs.stdenv.mkDerivation (finalAttrs: {
          pname = "freetoolshed";
          version = "1.1.0";

          src = ./.;

          # The pnpm dependency closure is fetched and fingerprinted
          # separately so the sandbox build never touches the network.
          # TODO(bleckwolf): refresh the hash whenever pnpm-lock.yaml changes;
          # a mismatched `nix build` reports the expected hash.
          pnpmDeps = pkgs.fetchPnpmDeps {
            inherit (finalAttrs)
              pname
              version
              src
              ;
            pnpm = pkgs.pnpm_10;
            fetcherVersion = 5;
            hash = "sha256-KNijr4qmTFunYaiwddQiUQnIlimnJY4ZtZNymHgPSE8=";
          };

          nativeBuildInputs = with pkgs; [
            nodejs_22
            pnpm_10
            pnpmConfigHook
          ];

          # BUILD
          buildPhase = ''
            runHook preBuild
            pnpm build
            runHook postBuild
          '';

          # INSTALL
          installPhase = ''
            runHook preInstall
            mkdir -p $out/share/freetoolshed
            cp -r dist/. $out/share/freetoolshed/
            runHook postInstall
          '';

          # META
          meta = with pkgs.lib; {
            description = "A collection of free and useful tools for everyone! No ads, robust tested.";
            homepage = "https://freetoolshed.vercel.app";
            license = licenses.mit;
            platforms = platforms.unix;
          };
        });
      });

      # ---------- FORMATTER
      formatter = forAllSystems (pkgs: pkgs.nixfmt-tree);
    };
}
