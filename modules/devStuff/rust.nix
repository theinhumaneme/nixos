{
  config,
  lib,
  pkgsUnstable,
  ...
}:
{
  options.dev.rust.enable = lib.mkEnableOption "Rust tooling";

  config = lib.mkIf config.dev.rust.enable {
    home.packages = with pkgsUnstable; [
      rustc
      cargo
      rust-analyzer
      clippy
      rustfmt
      cargo-bump
    ];
  };
}
