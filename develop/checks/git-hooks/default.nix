{
  inputs,
  pkgs,
  system,
  ...
}:
let
  toolchain = pkgs.rustToolchain;
in
inputs.git-hooks.lib.${system}.run {
  src = ../../..;

  # Vendored crates for the cargo hooks, which have no network in the sandbox.
  settings.rust.check.cargoDeps = pkgs.rustPlatform.importCargoLock {
    lockFile = ../../../Cargo.lock;
  };

  hooks = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;

    cargo-check = {
      enable = true;
      package = toolchain;
      extraPackages = inputs.self.packages.${system}.default.buildDeps;
    };
    clippy = {
      enable = true;
      packageOverrides = {
        cargo = toolchain;
        clippy = toolchain;
      };
    };
    rustfmt = {
      enable = true;
      packageOverrides = {
        cargo = toolchain;
        rustfmt = toolchain;
      };
    };
  };
}
