{ ... }:
{
  virtualisation = {
    libvirtd.enable = true;
    docker.enable = true;
  };
  
  programs.dconf.enable = true; # virt-manager requires dconf to save settings
}