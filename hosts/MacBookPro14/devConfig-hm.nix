{
  imports = [
    ../../modules/devStuff
    ./home.nix
  ];

  dev = {
    c.enable = true;
    tools.enable = true;
    java.enable = true;
    nodejs.enable = false;
    python.enable = true;
    rust.enable = true;
    podman.enable = false;
    jetbrains.enable = true;
    r.enable = true;
    vscode.enable = true;
    zed.enable = false;
  };
}
