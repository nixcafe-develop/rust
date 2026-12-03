# The one toolchain used by the package, the dev shell and the git hooks.
final: _: {
  rustToolchain = final.rust-bin.stable.latest.default.override {
    extensions = [ "rust-src" ];
  };
}
