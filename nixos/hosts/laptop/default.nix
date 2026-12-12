{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./fingerprint.nix
    ../../modules
  ];

  networking.hostName = "laptop";

  hardware.graphics = {
    enable = true;
    extraPackages = [ pkgs.intel-media-driver ];
  };
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };

  environment.systemPackages = [ pkgs.brightnessctl ];
  services.udev.packages = [ pkgs.brightnessctl ];

  services.thermald.enable = true;

  # Defaults to services.xserver.enable; keeps libinput's touchpad udev rules without X
  services.libinput.enable = true;

  # Typing reaches libinput through kanata's virtual keyboard, which it only pairs with the touchpad if marked internal
  environment.etc."libinput/local-overrides.quirks".text = ''
    [kanata virtual keyboard]
    MatchName=kanata
    AttrKeyboardIntegration=internal
  '';

  home-manager.users.fatjon = {
    xdg.configFile."alacritty-host.toml".text = ''
      [font]
      size = 11
    '';
    xdg.configFile."rofi-host.rasi".text = ''
      configuration {
          font: "JetBrainsMono Nerd Font 14";
      }
    '';
  };

  system.stateVersion = "26.05";
}
