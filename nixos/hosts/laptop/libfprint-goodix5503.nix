{
  libfprint,
  fetchFromGitHub,
  opencv,
}:
libfprint.overrideAttrs (old: {
  version = "${old.version}-goodix5503";
  src = fetchFromGitHub {
    owner = "MauriGGH";
    repo = "libfprint-goodix5503";
    rev = "a76586aee9e5378a57e1a55db987fefe03170dd5";
    hash = "sha256-UqukZ9nijJPH9vl42T+YLOh9SD7y2NmlIuh3OoYr/FI=";
  };
  patches = (old.patches or [ ]) ++ [ ./goodix5503.patch ];
  buildInputs = old.buildInputs ++ [ opencv ];
})
