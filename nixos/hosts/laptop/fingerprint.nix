{ pkgs, ... }:
{
  services.fprintd = {
    enable = true;
    package = pkgs.fprintd.override {
      libfprint = pkgs.callPackage ./libfprint-goodix5503.nix { };
    };
  };

  security.pam.services.login.fprintAuth = false;
  security.pam.services.hyprlock.fprintAuth = false;
}
