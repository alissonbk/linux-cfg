{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ./system.nix
  ];

  networking.hostName = "lenovo";

  console.keyMap = "br-abnt2";

  services.xserver.xkb = {
    layout = "br";
    model = "abnt2";
  };

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "usb_storage" "usbhid" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  hardware.graphics.enable32Bit = true;

  #Filesystem
  fileSystems."/" =
    { device = "/dev/disk/by-uuid/0d2d1f23-05ab-4cef-89a4-be097d0188e2";
      fsType = "ext4";
    };
  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/2FC3-08A2";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };
  swapDevices =
    [ { device = "/dev/disk/by-uuid/e430dfc7-c0ba-42ab-a05b-e7f0e17ea12e"; } 
    ];

  # Gaming
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  programs.gamemode.enable = true;  

  environment.systemPackages = with pkgs; [
    mangohud
    heroic
    lutris
  ];
}
