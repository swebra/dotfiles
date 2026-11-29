{
  description = "swebra's NixOS/home-manager configuration flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Secrets, personal private repo
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    private = {
      url = "git+ssh://git@github.com/swebra/dotfiles-private?ref=main&shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Apps not available in nixpkgs
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    luciole.url = "github:noctalia-dev/luciole/cachix";
  };

  outputs = {...} @ inputs:
    with (import ./myLib/make-outputs.nix inputs); {
      nixosConfigurations = {
        build-two = makeSystem "x86_64-linux" ./hosts/build-two/configuration.nix;
        fw13pro = makeSystem "x86_64-linux" ./hosts/fw13pro/configuration.nix;
        julia-three = makeSystem "x86_64-linux" ./hosts/julia-three/configuration.nix;
        the-cube = makeSystem "x86_64-linux" ./hosts/the-cube/configuration.nix;
      };

      homeConfigurations = {
        default = makeHome "x86_64-linux" ./hosts/default/home.nix;
        "eric@build-two" = makeHome "x86_64-linux" ./hosts/build-two/home.nix;
        "eric@fw13pro" = makeHome "x86_64-linux" ./hosts/fw13pro/home.nix;
        "julia@julia-three" = makeHome "x86_64-linux" ./hosts/julia-three/home.nix;
        "eric@the-cube" = makeHome "x86_64-linux" ./hosts/the-cube/home.nix;
      };
    };
}
