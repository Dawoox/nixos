{ pkgs, hyprland, ... }:
{
  imports = [
    ./users/dawoox.nix
    ./boot.nix
    ./gaming.nix
    ./graphical.nix
    ./hardware-configuration.nix
    ./security.nix
    ./virt.nix
  ];

  system.stateVersion = "26.05";

  networking = {
    hostName = "neutron";
    networkmanager.enable = true;
    firewall = {
      allowedTCPPorts = [ 27016 ];
      allowedUDPPorts = [ 27016 ];
    };
  };

  hardware = {
    bluetooth.enable = true;
  };

  console.keyMap = "fr";
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "fr_FR.UTF-8";
      LC_IDENTIFICATION = "fr_FR.UTF-8";
      LC_MEASUREMENT = "fr_FR.UTF-8";
      LC_MONETARY = "fr_FR.UTF-8";
      LC_NAME = "fr_FR.UTF-8";
      LC_NUMERIC = "fr_FR.UTF-8";
      LC_PAPER = "fr_FR.UTF-8";
      LC_TELEPHONE = "fr_FR.UTF-8";
      LC_TIME = "fr_FR.UTF-8";
    };
  };

  time = {
    timeZone = "America/Vancouver"; # Europe/Paris
    hardwareClockInLocalTime = true;
  };

  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      trusted-users = [ "root" "@whell" ];
      auto-optimise-store = true;
      warn-dirty = false;
    };
    optimise.automatic = true;
  };

  nixpkgs = {
    config.allowUnfree = true;
  };

  zramSwap = {
    enable = true;
    memoryPercent = 15;
  };

  services = {
    openssh.enable = true;

    fwupd.enable = true;
    upower.enable = true;

    tailscale.enable = true;
  };

  environment = {
    shells = with pkgs; [ zsh ];
    pathsToLink = [ "/share/nix-direnv" ];
    etc.issue.text = (builtins.readFile ../assets/issue.txt);
  };

  # Don't wait for NetworkManager initialization to continue the rebuild
  # This prevent waiting the 60 timeout for NetworkManager
  # This condition trigger with some edge-cases network configurations
  # For example, having a bridge with a wireguard VPN connection in it
  systemd.services.NetworkManager-wait-online.enable = false;
}
