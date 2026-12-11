{
  config,
  inputs,
  lib,
  private,
  ...
}: {
  imports = [inputs.sops-nix.nixosModules.sops];

  options = {
    myOS.secretsFile = lib.mkOption {
      type = lib.types.str;
      default = "${builtins.toString private}/secrets.yaml";
      description = "The SOPS secrets file used for server secrets.";
    };
    myOS.serverSecretsFile = lib.mkOption {
      type = lib.types.str;
      default = "${builtins.toString private}/server-secrets.yaml";
      description = "The SOPS secrets file used for server secrets.";
    };
  };

  config = {
    sops = {
      defaultSopsFile = config.myOS.secretsFile;
      age.sshKeyFile = "${config.users.users.${config.myOS.user}.home}/.ssh/id_ed25519";
    };
  };
}
