{
  lib,
  config,
  pkgs,
  ...
}:
let
  # machine name doubles as username (set via networking.hostName in each host file)
  username = config.networking.hostName;
  locale_en = "en_US.UTF-8";
  locale_ptbr = "pt_BR.UTF-8";
in
{
  # Set your time zone.
  time.timeZone = "America/Sao_Paulo";

  # Select internationalisation properties.
  i18n.defaultLocale = locale_en;

  i18n.extraLocaleSettings = {
    LANG = locale_en;
    LC_ADDRESS = locale_ptbr;
    LC_IDENTIFICATION = locale_ptbr;
    LC_MEASUREMENT = locale_ptbr;
    LC_MONETARY = locale_ptbr;
    LC_NAME = locale_en;
    LC_NUMERIC = locale_ptbr;
    LC_PAPER = locale_ptbr;
    LC_TELEPHONE = locale_ptbr;
    LC_TIME = locale_ptbr;
  };

  # networking
  networking.networkmanager.enable = true;
  networking.wireless.enable = true; # wpa_supplicant
  networking.firewall = {
    trustedInterfaces = [ "tailscale0" ];
    allowedUDPPorts = [ 
      41641 # tailscale wireguard peer-to-peer port
    ]; 
    allowedTCPPorts = [ 
      8000 
    ];
  };  

  users.groups.${username} = { };

  # User with wheel permission
  users.users.${username} = {
    isNormalUser = true;
    description = username;
    group = username;
    shell = pkgs.zsh;
    ignoreShellProgramCheck = true; # because the shell is imported from the home.nix
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "podman"
      "dialout"
      "input"
    ];
  };
  security.sudo.wheelNeedsPassword = false;

  # Root-owned dirs under $HOME (legacy ansible `become: true` era) block
  # home-manager activation, which runs as the user. Repair ownership as
  # root during system activation, before home-manager-<user>.service.
  system.activationScripts.ensureHomeOwnership = {
    deps = [ "users" ];
    text = ''
      if [ -d /home/${username} ]; then
        ${pkgs.findutils}/bin/find /home/${username} -maxdepth 4 \
          ! -user ${username} \
          -exec ${pkgs.coreutils}/bin/chown ${username}:${username} {} + || true
      fi
    '';
  };

  # X configuration
  services.xserver = {
    enable = true;
    desktopManager = {
      xterm.enable = false;
    };
    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        dmenu
        i3status
        i3lock
        i3blocks
      ];
      configFile = null;
    };
    displayManager.lightdm = {
      enable = true;
      greeters.gtk = {
        enable = true;
        theme.name = "Adwaita";
        iconTheme.name = "Adwaita";
        cursorTheme.name = "Adwaita";
      };
    };
  };
  # System-level i3 for session only (config handled by Home Manager)
  programs.dconf.enable = true;
  services.xserver.windowManager.i3.package = pkgs.i3;
  services.printing.enable = true; # Enable CUPS to print documents.
  services.displayManager.autoLogin.user = username;
  services.displayManager.defaultSession = "none+i3";
  services.gvfs.enable = true; # Mount, trash, and other functionalities
  services.tumbler.enable = true; # Thumbnail support for images
  services.tailscale.enable = true;  


  # GNOME Keyring (Secret Service) for git-credential-manager
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;
  security.pam.services.lightdm.enableGnomeKeyring = true;


  # Enable ssh
  services.sshd.enable = true;

  # Included packages here
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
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
    i3lock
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
    adwaita-icon-theme
    gnome-themes-extra
    dmenu
    i3status
    i3lock
    i3blocks
    element-desktop
    tailscale
    brightnessctl
  ];

  fonts.packages = with pkgs; [
    dejavu_fonts
    meslo-lgs-nf
    # fira-code
    noto-fonts
  ];

  # Driver stuff
  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;
  hardware.bluetooth.enable = true;

  # services.picom = {
  #   enable = true;
  #   fade = true;
  #   vSync = true;
  #   shadow = true;
  #   fadeDelta = 4;
  #   inactiveOpacity = 0.8;
  #   activeOpacity = 1;
  #   # glx - xrender
  #   backend = "glx";
  #   settings = {
  #     blur = {
  #       method = "dual_kawase";
  #       background = true;
  #       strength = 5;
  #     };
  #   };
  # };

  system.stateVersion = "26.11";
}
