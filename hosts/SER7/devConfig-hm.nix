{
  imports = [
    ../../modules/devStuff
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
    r.enable = false;
    vscode.enable = true;
    zed.enable = false;
  };
}
