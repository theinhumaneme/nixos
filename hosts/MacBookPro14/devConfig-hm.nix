{
  imports = [
    ../../modules/devStuff
    ./home.nix
  ];

  dev = {
    c.enable = false;
    tools.enable = true;
    java.enable = false;
    nodejs.enable = false;
    python.enable = false;
    rust.enable = false;
    podman.enable = false;
    jetbrains.enable = false;
    r.enable = false;
    vscode.enable = true;
    zed.enable = true;
  };
}
