{
  config,
  inputs,
  private,
  ...
}: {
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = ["nix-command" "flakes"];

    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  # SOPS
  imports = [inputs.sops-nix.nixosModules.sops];
  sops = {
    defaultSopsFile = "${builtins.toString private}/secrets.yaml";
    age.sshKeyFile = "${config.users.users.${config.myOS.user}.home}/.ssh/id_ed25519";

    # Testing, should be readable by root in /run/secrets/my_example_secret
    secrets.my_example_secret = {};
  };
}
