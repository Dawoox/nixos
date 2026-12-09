{ pkgs, config, unstable, zenBrowser, ... }:
let
  username = "dawoox";
in
{
  imports = [
    zenBrowser.homeModules.beta

    ./shell
    ./git
    ./vim
    ./ssh.nix
    ./vscode.nix
    ./direnv.nix
    ./kitty.nix
    ./firefox.nix
    ./exa.nix
  ];

  programs.zen-browser = {
    enable = true;
    #setAsDefaultBrowser = true;
  };

  xdg.systemDirs.data = [
    "/var/lib/flatpak/exports/bin"
  ];

  gtk.gtk4.theme = config.gtk.theme;

  home = {
    stateVersion = "26.05";

    file = {
      "assets".source = ../../assets;
    };

    packages = with pkgs; [
      # === System ===
      wget # Download utility
      tree # Display directory tree
      kitty # Terminal
      apfs-fuse # Support for Apple File System
      swtpm # TPM emulator for qemu vm

      # === Utils ===
      bat # Just like cat but in a vim buffer
      qemu # QEMU emulation system
      man-pages # Who doesn't know these ?
      croc # P2P file transfer
      lazygit # Git TUI Client
      nvtopPackages.amd # GPU Monitoring
      btop # System Monitoring
      unar # Better archiver/unarchiver
      nh # Nix helper
      _1password-cli
      rclone

      # === GUI/Desktop ===
      virt-manager # Virtual machine manager
      pycharm
      clion
      rust-rover
      goland
      webstorm
      obsidian # Note taking / global text editor
      vesktop # Discord third-party client, fix screenshare
      termius # SSH Client
      parsec-bin
      unstable.orca-slicer
      cider-2
      _1password-gui
      prismlauncher
      obs-studio
      easyeffects
      unstable.mistral-vibe

      # Temporary
      # Those packages may stop working at any time
      trashy
      onlyoffice-desktopeditors
      mongodb-compass
      samba
    ];
  };
}
