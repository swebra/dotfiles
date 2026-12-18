{
  config,
  inputs,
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

  # LSP + formatter
  home.packages = with pkgs; [
    nil # TODO: Remove?
    nixd
    alejandra
  ];
  # https://github.com/nix-community/nixd/blob/main/nixd/docs/configuration.md
  nix.nixPath = ["nixpkgs=${inputs.nixpkgs}"];
  # Used in impure nixd home-manager options evaluation, see LSP settings in editor configurations
  home.sessionVariables.NIXD_FLAKE = config.myHome.dotfilesDir;
}
