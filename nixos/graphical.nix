{ pkgs, ... }:
{
  console = {
    font = "Lat2-Terminus16";
  };

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-cosmic
    ];
  };

  services = {
    desktopManager.cosmic.enable = true;
    displayManager.cosmic-greeter.enable = true;

    printing.enable = true;
    lact.enable = true;
    flatpak.enable = true;
    libinput.enable = true;

    mullvad-vpn = {
      enable = true;
      gui.enable = true;
    };

    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };

    xserver = {
      enable = true;
      xkb.layout = "fr";
      videoDrivers = [ "amdgpu" ];
    };
  };

  security.rtkit.enable = true;
}
