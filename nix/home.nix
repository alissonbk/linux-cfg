{
  pkgs,
  lib,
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
    fzf
    git-credential-oauth
    adwaita-icon-theme
    gnome-themes-extra
    dejavu_fonts
    meslo-lgs-nf    
    noto-fonts
    git-credential-oauth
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

  fonts.fontconfig.enable = true;

  home.file.".xinitrc" = {
    executable = true;
    text = ''
      #!/bin/sh      
      
      while true; do
        xwallpaper --zoom "$(find ~/wallpapers -type f | shuf -n 1)"
        sleep 600
      done &
      
      #not sure needed
      exec i3
    '';
  };

  home.activation.copyFiles = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    copy_dir() {
      local src="$1" dest="$HOME/$2"
      rm -rf "$dest"
      mkdir -p "$dest"
      cp -rT --no-preserve=mode "$src" "$dest"
      chmod -R 755 "$dest"
    }
    copy_file() {
      local src="$1" dest="$HOME/$2"
      rm -rf "$dest"
      cp -rT --no-preserve=mode "$src" "$dest"
      chmod -R 755 "$dest"
    }

    copy_file "${./i3config}" ".config/i3/config"
    mkdir -p "$HOME/.config/alacritty"
    copy_file "${../dotfiles/.config/alacritty/alacritty-nix.toml}" ".config/alacritty/alacritty.toml"
    copy_dir "${../scripts}"    "Apps"
    copy_dir "${../wallpapers}" "wallpapers"
  '';
}
