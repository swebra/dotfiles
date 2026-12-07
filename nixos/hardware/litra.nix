{
  lib,
  pkgs,
  ...
}:
/*
MANUAL UPDATE: Custom build
- https://github.com/timrogers/litra-rs
- https://github.com/timrogers/litra-autotoggle
- Based on https://github.com/NixOS/nixpkgs/pull/408988
*/
let
  litra = pkgs.rustPlatform.buildRustPackage rec {
    pname = "litra";
    version = "3.3.0";

    src = pkgs.fetchFromGitHub {
      owner = "timrogers";
      repo = "litra-rs";
      tag = "v${version}";
      hash = "sha256-cd6fg1rH7ZkUmYfdQoVQsypJgGwkvpmCvPrRpduMxSg=";
    };
    cargoHash = "sha256-Y7H448hG0/I7Ym6U+oX17XWTnVPW7ZA9l2w4fys6IhU=";

    nativeBuildInputs = [pkgs.pkg-config];
    buildInputs = [pkgs.udev];

    postInstall = ''
      mkdir -p $out/etc/udev/rules.d
      cp *.rules $out/etc/udev/rules.d
    '';

    meta.mainProgram = "litra";
  };

  litra-autotoggle = pkgs.rustPackages.rustPlatform.buildRustPackage rec {
    pname = "litra-autotoggle";
    version = "1.4.1";

    src = pkgs.fetchFromGitHub {
      owner = "timrogers";
      repo = "litra-autotoggle";
      tag = "v${version}";
      hash = "sha256-KKcFGyG93aJefD3ETyVAvRheSxfLWWsWvjm0ldG7ZWM=";
    };

    cargoHash = "sha256-60lFLDaatmr+35i1tjUBpeE8pMMF7+8P5XeL+qjkd0w=";

    nativeBuildInputs = [pkgs.pkg-config];

    buildInputs = [pkgs.udev];

    postInstall = ''
      mkdir -p $out/etc/udev/rules.d
      cp *.rules $out/etc/udev/rules.d
    '';

    meta.mainProgram = "litra-autotoggle";
  };

  frontSerial = "2232FE601HF8";
  biasSerial = "2232FE600UD8";
in {
  environment.systemPackages = [
    litra
    litra-autotoggle
  ];

  services.udev.packages = [
    litra
    litra-autotoggle
  ];
  systemd.services = {
    litra-autotoggle = {
      description = "Turns on front Logitech Litra when webcam turns on";
      wantedBy = ["multi-user.target"];

      serviceConfig = {
        Restart = "on-failure";
        RestartSec = "5";
        ExecStart = "${lib.getExe litra-autotoggle} --delay 1000 -s ${frontSerial}";
      };
    };

    litra-sleep = {
      description = "Turn off bias litra on sleep, turn on on wake";
      wantedBy = ["sleep.target"];
      before = ["sleep.target"]; # Run script before sleep
      unitConfig.StopWhenUnneeded = "yes"; # Stop when sleep.target has ended, running preStop
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = "yes"; # Stay "running/active" after script completes
      };
      script = "${lib.getExe litra} off --serial-number ${biasSerial}";
      preStop = "${lib.getExe litra} on --serial-number ${biasSerial}";
    };
  };
}
