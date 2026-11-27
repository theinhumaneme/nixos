{
  config,
  lib,
  pkgsUnstable,
  ...
}:
let
  enableIntelijIdeaUltimate = true;
  enablePyCharmProfessional = false;
  enableRustRover = false;
  enableWebStorm = false;
  enableDataGrip = false;
in
{
  options.dev.jetbrains.enable = lib.mkEnableOption "JetBrains IDEs";

  config = lib.mkIf config.dev.jetbrains.enable {
    home.packages =
      lib.optionals enableIntelijIdeaUltimate [ pkgsUnstable.jetbrains.idea ]
      ++ lib.optionals enablePyCharmProfessional [ pkgsUnstable.jetbrains.pycharm ]
      ++ lib.optionals enableRustRover [ pkgsUnstable.jetbrains.rust-rover ]
      ++ lib.optionals enableWebStorm [ pkgsUnstable.jetbrains.webstorm ]
      ++ lib.optionals enableDataGrip [ pkgsUnstable.jetbrains.datagrip ];
  };
}
