{
  config,
  lib,
  pkgsUnstable,
  ...
}:
# Python projects are managed through uv, which downloads and manages its own
# Python versions (`uv python install 3.12`, `uv venv --python 3.12`).
# On NixOS those downloads run through nix-ld, which hosts/common/common.nix
# enables whenever this option is on.
#
#   - `uv init` / `uv add` / `uv sync` for project dependencies
#   - `uv tool install <pkg>` for global CLI tools (lands in ~/.local/bin)
#   - `uvx <pkg>` to run a tool once without installing it
# The nixpkgs `uv` package ships both the `uv` and `uvx` binaries.
{
  options.dev.python.enable = lib.mkEnableOption "Python tooling";

  config = lib.mkIf config.dev.python.enable {
    programs.uv = {
      enable = true;
      package = pkgsUnstable.uv;
    };

    # Plain `python3` outside of any project.
    home.packages = [ pkgsUnstable.python3 ];

    home.sessionPath = [ "$HOME/.local/bin" ];
  };
}
