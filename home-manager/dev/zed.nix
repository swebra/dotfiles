{config, ...}: {
  programs.zed-editor = {
    enable = true;
  };

  xdg.configFile = let
    parentDir = "${config.myHome.dotfilesDir}/home-manager/dev";
    mkOutOfStoreSymlink = path: config.lib.file.mkOutOfStoreSymlink "${parentDir}/${path}";
  in {
    "zed/settings.json".source = mkOutOfStoreSymlink "zed-config/settings.jsonc";
    "zed/keymap.json".source = mkOutOfStoreSymlink "zed-config/keymap.jsonc";
  };

  programs.git.ignores = [".zed"];
}
