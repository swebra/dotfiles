{
  config,
  inputs,
  private,
  ...
}: {
  imports = [inputs.sops-nix.homeManagerModules.sops];

  config = {
    sops = {
      defaultSopsFile = "${builtins.toString private}/secrets.yaml";
      age.sshKeyFile = "${config.home.homeDirectory}/.ssh/id_ed25519";
    };
  };
}
