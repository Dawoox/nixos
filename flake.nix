{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/master";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs-unstable";
        home-manager.follows = "home-manager";
      };
    };

    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=v0.8.0";
    };
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      cfg = {
        system = "x86_64-linux";
        config = {
          allowUnfree = true;
          permittedInsecurePackages = [
            "clion-2026.2.4.1"
          ];
        };
      };

      pkgs = import inputs.nixpkgs {
        system = cfg.system;
        config = cfg.config;
      };

      unstable = import inputs.nixpkgs-unstable {
        system = cfg.system;
        config = cfg.config;
      };

      extraArgs = {
        inherit unstable;
        zenBrowser = inputs.zen-browser;
      };

      nix-flatpak = inputs.nix-flatpak.nixosModules.nix-flatpak;
      hardware = inputs.nixos-hardware.nixosModules;

      defaultConfig = {
        system = cfg.system;
        specialArgs = extraArgs;
        modules = [
          inputs.home-manager.nixosModules.home-manager
          { home-manager.extraSpecialArgs = extraArgs; }
        ];
      };
    in
    {
      formatter.${cfg.system} = pkgs.nixpkgs-fmt;

      homeConfigurations = {
        "dawoox" = inputs.home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = extraArgs;
          modules = [ ./home/dawoox ];
        };
      };

      nixosConfigurations."neutron" = inputs.nixpkgs.lib.nixosSystem (defaultConfig // {
        modules = defaultConfig.modules ++ [
          { nixpkgs.config = cfg.config; }
          nix-flatpak
          ./nixos/default.nix
          hardware.framework-16-7040-amd
        ];
      });
    };
}
