{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.opencode;

  args = [
    "serve"
    "--service"
    "--print-logs"
  ];
in
{
  options.services.opencode = {
    enable = lib.mkEnableOption "OpenCode server";
    password = lib.mkOption { type = lib.types.str; };
    package = lib.mkPackageOption pkgs "opencode" { };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];

    systemd.user.services.opencode = {
      Unit = {
        Description = "OpenCode server";
        After = [ "network-online.target" ];
      };
      Service = {
        Type = "simple";
        ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs args}";
        WorkingDirectory = "%h";
        Restart = "always";
        RestartSec = 5;
        Environment = [
          "OPENCODE_PASSWORD=${cfg.password}"
        ];
      };
      Install = {
        WantedBy = [ "default.target" ];
      };
    };
  };
}
