{ config, pkgs, ... }:
let
  pamAuth = config.security.pam.services;
in
{
  services.fprintd = {
    enable = true;
    package = pkgs.fprintd.override {
      libfprint = pkgs.callPackage ./libfprint-goodix5503.nix { };
    };
  };

  # A fingerprint login can't unlock GNOME Keyring (and with it the SSH agent)
  security.pam.services.login.fprintAuth = false;

  # i3lock only runs PAM on Enter: try the typed password first, so an empty Enter falls through to the finger
  security.pam.services.i3lock.rules.auth = {
    unix.args = [ "nodelay" ];
    fprintd.order = pamAuth.i3lock.rules.auth.unix.order + 10;
  };
}
