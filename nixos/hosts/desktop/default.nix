{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules
  ];

  networking.hostName = "desktop";

  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
  };
  environment.systemPackages = [
    pkgs.sbctl
    pkgs.efibootmgr
  ];

  fileSystems."/data" = {
    device = "/dev/disk/by-uuid/56163e61-ee52-49bf-b592-97ed3a564ae4";
    fsType = "ext4";
  };

  boot.kernelParams = [
    "ipv6.disable=1"
    "zswap.enabled=0"
  ];
  networking.enableIPv6 = false;

  # GTX 1050 is Pascal, dropped after 580; this option still selects the driver without X
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    open = false;
    modesetting.enable = true;
    powerManagement.enable = true;
  };
  boot.initrd.kernelModules = [
    "nvidia"
    "nvidia_modeset"
    "nvidia_uvm"
    "nvidia_drm"
  ];

  hardware.graphics = {
    enable = true;
    extraPackages = [ pkgs.nvidia-vaapi-driver ];
  };
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    NVD_BACKEND = "direct";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    MOZ_DISABLE_RDD_SANDBOX = "1";
  };
  programs.firefox.preferences = {
    "browser.download.dir" = "/data/Downloads";
    "browser.download.folderList" = 2;
    "media.ffmpeg.vaapi.enabled" = true;
    "media.hardware-video-decoding.force-enabled" = true;
    "media.av1.enabled" = false;
    "widget.dmabuf.force-enabled" = true;
  };

  # With power saving on, the card stops answering ARP and drops off the LAN
  networking.networkmanager.wifi.powersave = false;
  # In-kernel rtw88 keeps dropping this card, even with deep LPS and ASPM disabled
  boot.extraModulePackages = [ (config.boot.kernelPackages.callPackage ./rtl8821ce.nix { }) ];
  boot.blacklistedKernelModules = [
    "rtw88_8821ce"
    "rtw88_8821c"
    "rtw88_pci"
    "rtw88_core"
  ];
  # btusb: the card's Bluetooth fails to resume from autosuspend (error -71) until a cold boot
  # 8821ce: ignores NM powersave; its own LPS can leave the card associated but silent
  boot.extraModprobeConfig = ''
    options btusb enable_autosuspend=n
    options 8821ce rtw_power_mgnt=0
  '';

  virtualisation.virtualbox.host.enable = true;
  users.users.fatjon.extraGroups = [ "vboxusers" ];

  system.stateVersion = "26.05";
}
