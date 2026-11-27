{ userName, ... }:
{
  # Homebrew runs as this user.
  system.primaryUser = userName;

  # Homebrew itself, installed by nix-homebrew. Taps stay mutable so they
  # follow upstream instead of a pinned commit.
  nix-homebrew = {
    enable = true;
    user = userName;
    autoMigrate = true;
    trust = {
      formulae = [ "sass/sass/sass" ];
      taps = [ "dart-lang/dart" ];
    };
  };

  # Put Homebrew on PATH (previously in an unmanaged ~/.zprofile).
  home-manager.users.${userName}.programs.zsh.profileExtra = ''
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
  '';

  # Exactly what Homebrew installs. Every switch updates and upgrades these
  # to the latest version and uninstalls anything not listed.
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "uninstall";
    };

    taps = [
      "dart-lang/dart"
      "sass/sass"
    ];

    brews = [
      "dart-lang/dart/dart"
      "ffmpeg"
      "mole"
      "nvm"
      "sass/sass/sass"
      "watch"
    ];

    casks = [
      "brave-browser"
      "chatgpt"
      "claude"
      "claude-code"
      "codex"
      "github"
      "handy"
      "mactex"
      "microsoft-teams"
      "pearcleaner"
      "prismlauncher"
      "whatsapp"
    ];
  };
}
