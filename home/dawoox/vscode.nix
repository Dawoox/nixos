{ pkgs, unstable, ... }:
let
  palenight-theme = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
    mktplcRef = {
      name = "material-palenight-theme";
      publisher = "whizkydee";
      version = "2.0.5";
      sha256 = "sha256-GuHPycE9uYz2BCwTffpI/i4PpnYwov2b6x8fArz7loA=";
    };
  };
  material-icons = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
    mktplcRef = {
      name = "a-file-icon-vscode";
      publisher = "atommaterial";
      version = "2.0.1";
      sha256 = "sha256-56AA4YUPFtHhy/ZdjEAjEJaDTvGHxX+mjy+C8VnPi70=";
    };
  };
  nix-plugins = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
    mktplcRef = {
      name = "nix-extension-pack";
      publisher = "pinage404";
      version = "3.0.0";
      sha256 = "sha256-cWXd6AlyxBroZF+cXZzzWZbYPDuOqwCZIK67cEP5sNk=";
    };
  };
  nix-ide = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
    mktplcRef = {
      name = "nix-ide";
      publisher = "jnoortheen";
      version = "0.5.13";
      sha256 = "sha256-0pMMnYFX+Ghs42Tvfcv9QqwhrEhCjIa7+6xJ51Fa0Dk=";
    };
  };
in
{
  programs.vscode = {
    enable = true;
    package = unstable.vscode;
    mutableExtensionsDir = false;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        palenight-theme
        material-icons
        nix-plugins
        nix-ide
      ];
      userSettings = {
        "window.titleBarStyle" = "custom";
        "workbench.iconTheme" = "a-file-icon-vscode";
        "workbench.colorTheme" = "Palenight (Mild Contrast)";
        "editor.fontSize" = 14;

        "files.autoSave" = "onFocusChange";
        "files.readonlyFromPermissions" = true;

        "update.mode" = "none";
        "extensions.autoUpdate" = false;
      };
    };
  };
}
