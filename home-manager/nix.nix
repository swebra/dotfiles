{
  config,
  pkgs,
  ...
}: {
  nixpkgs.config.allowUnfree = true;

  programs.home-manager.enable = true;

  programs.nh = {
    enable = true;
    flake = config.myHome.dotfilesDir;
  };
  home.sessionVariables.NH_ASK = "1";
  # Reference clean example: nh clean all -k 3 -K 2w --keep-one --optimise

  home.packages = with pkgs; [
    nil
    alejandra
  ];
}
