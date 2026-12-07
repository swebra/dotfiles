{
  lib,
  pkgs,
  ...
}: {
  /*
  MANUAL UPDATE: Custom build
  - https://github.com/goweiwen/silverbullet-plus-flake/blob/main/flake.nix
  - https://github.com/NixOS/nixpkgs/pull/594075
  */
  home.packages = let
    pname = "silverbullet";
    version = "2.12.1";

    src = pkgs.fetchurl {
      url = "https://release.silverbullet.md/electron/artifacts/${version}/linux/x64/SilverBullet-${version}-linux-x86_64.AppImage";
      hash = "sha256-cg6PDGRxi+NNGX4CJGnBX+/wuSXJ/8vP3wboWjONd28=";
    };

    silverbullet = pkgs.appimageTools.wrapType2 (finalAttrs: {
      inherit pname version src;

      extraInstallCommands = ''
        install -m 444 -D ${finalAttrs.contents}/silverbullet.desktop \
          $out/share/applications/${pname}.desktop
        substituteInPlace $out/share/applications/${pname}.desktop \
          --replace-fail 'Exec=AppRun' 'Exec=${pname}'
        cp -r ${finalAttrs.contents}/usr/share/icons $out/share/
      '';

      meta = {
        license = lib.licenses.unfree;
        mainProgram = pname;
      };
    });
  in [
    silverbullet
  ];
}
