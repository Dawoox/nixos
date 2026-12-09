{ zenBrowser, ... }:
{
  imports = [
    zenBrowser.homeModules.beta
  ];

  programs.zen-browser = {
    enable = true;
    #setAsDefaultBrowser = true;
  };
}
