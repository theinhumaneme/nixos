{
  config,
  lib,
  pkgsUnstable,
  ...
}:
# Python projects are managed through uv, following the nixpkgs manual:
# https://nixos.org/manual/nixpkgs/unstable/#sec-uv
#
# uv is pointed at a Python from nixpkgs (UV_PYTHON) and forbidden from
# downloading its own interpreters (UV_PYTHON_DOWNLOADS=never). Those
# downloads are built for generic Linux and fail to run on NixOS; using the
# nixpkgs Python keeps every machine pure, with no nix-ld needed.
#
#   - `uv init` / `uv add` / `uv sync` for project dependencies
#   - `uv tool install <pkg>` for global CLI tools (lands in ~/.local/bin)
#   - `uvx <pkg>` to run a tool once without installing it
# The nixpkgs `uv` package ships both the `uv` and `uvx` binaries.
#
# PyPI wheels that bundle native libraries (numpy, etc.) may need
# LD_LIBRARY_PATH on NixOS. Per the manual, set it per project in a
# shell.nix with lib.makeLibraryPath rather than globally here.
let
  python = pkgsUnstable.python3;
in
{
  options.dev.python.enable = lib.mkEnableOption "Python tooling";

  config = lib.mkIf config.dev.python.enable {
    programs.uv = {
      enable = true;
      package = pkgsUnstable.uv;
    };

    home.packages = [ python ];

    home.sessionVariables = {
      UV_PYTHON = "${python}/bin/python3";
      UV_PYTHON_DOWNLOADS = "never";
    };

    home.sessionPath = [ "$HOME/.local/bin" ];
  };
}
