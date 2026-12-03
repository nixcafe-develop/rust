{ inputs, pkgs, ... }:
let
  craneLib = (inputs.crane.mkLib pkgs).overrideToolchain (p: p.rustToolchain);

  nativeBuildInputs = [ pkgs.pkg-config ];
  buildInputs = [ pkgs.openssl ];

  commonArgs = {
    src = craneLib.cleanCargoSource ../../..;
    strictDeps = true;
    inherit nativeBuildInputs buildInputs;
  };
in
craneLib.buildPackage (
  commonArgs
  // {
    # Dependencies are built separately so source edits do not rebuild them.
    cargoArtifacts = craneLib.buildDepsOnly commonArgs;

    # Used by the cargo-check hook. Crane adds its own setup hooks to
    # nativeBuildInputs, and those must stay out of the hook sandbox.
    passthru.buildDeps = nativeBuildInputs ++ buildInputs;
  }
)
