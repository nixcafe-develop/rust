{
  inputs,
  pkgs,
  system,
  ...
}:
let
  gitHooks = inputs.self.checks.${system}.git-hooks;
in
pkgs.mkShell {
  inputsFrom = [ inputs.self.packages.${system}.default ];
  packages = with pkgs; [ rustToolchain ] ++ gitHooks.enabledPackages;

  env.RUST_SRC_PATH = "${pkgs.rustToolchain}/lib/rustlib/src/rust/library";

  inherit (gitHooks) shellHook;
}
