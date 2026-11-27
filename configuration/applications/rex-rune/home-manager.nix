{ pkgs, inputs, ... }:

let
  rexPkg = inputs.rex.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  home.packages = [
    rexPkg
  ];

  systemd.user.services.rex-server = {
    Unit = {
      Description = "Rex terminal multiplexer server";
      After = [ "default.target" ];
    };
    Service = {
      ExecStart = "${pkgs.bash}/bin/bash -lc 'exec ${rexPkg}/bin/rex server run'";
      Restart = "on-failure";
      RestartSec = 2;
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
  };
}
