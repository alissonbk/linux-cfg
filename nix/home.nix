{
  pkgs,
  ...
}:
{
  imports = [
    ./zsh
  ];

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;


  # Packages that were previously in users.users.packages
  home.packages = with pkgs; [
    xwallpaper
    findutils
    firefox
    google-chrome
    thunderbird
    vscode
    jetbrains-toolbox
    #terminator
    alacritty
    git
    dig
    net-tools
    wget
    vim
    curl
    cmatrix
    fastfetch
    rofi    
    thunar
    htop
    git
    sxiv
    feh
    lxappearance
    imagemagick
    zip
    jq
    unzip
    qemu_kvm    
    redshift
    flameshot
    pulsemixer
    spotify
    gnome-calculator
    htop
    bat
    bat-extras.batdiff
    bat-extras.batman
    bat-extras.batgrep
    eza
    discord
    unzip
    zip
    ripgrep
    kubectl
    podman
    git-credential-oauth
    libsecret
    adwaita-icon-theme
    gnome-themes-extra
    dejavu_fonts
    meslo-lgs-nf    
    noto-fonts            
  ];

  # Picom
  services.picom = {
    enable = true;
    fade = true;
    shadow = true;
    inactiveOpacity = 0.8;
    settings.blur.strength = 5;
  };

  # File configs
  programs.alacritty = {
    enable = true;
  };

  #Git with https auth
  programs.git = {
    enable = true;

    package = pkgs.git.override {
      withLibsecret = true;
    };

    settings = {
      credential = {
        helper = [
          ""
          "libsecret"
          "oauth"
        ];
      };
    };
  };

  services.gnome-keyring.enable = true;  

  programs.fzf.enable = true;

  fonts.fontconfig.enable = true;

  xdg.configFile."i3/config".source = ./i3config;
  xdg.configFile."alacritty/alacritty.toml".source = ../dotfiles/.config/alacritty/alacritty-nix.toml;

  home.file."Apps" = {
    source = ../scripts;
    recursive = true;
  };
  home.file."wallpapers" = {
    source = ../wallpapers;
    recursive = true;
  };
}
