# Home Manager dev tooling. Every module here declares its own
# dev.<name>.enable option (off by default); hosts switch them on in
# hosts/<host>/devConfig-hm.nix. docker.nix is a NixOS module and is
# imported from devConfig-nixos.nix instead.
{
  imports = [
    ./c.nix
    ./common.nix
    ./java.nix
    ./jetbrains.nix
    ./nodejs.nix
    ./podman.nix
    ./python.nix
    ./r.nix
    ./rust.nix
    ./vscode.nix
    ./zed.nix
  ];
}
