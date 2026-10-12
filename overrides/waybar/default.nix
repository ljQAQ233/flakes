{
  self,
  lib,
  ...
}:
final: prev:

let
  pkgs = prev;
  libcava = rec {
    version = "1.0.0";
    src = pkgs.fetchFromGitHub {
      owner = "LukashonakV";
      repo = "cava";
      tag = "${version}";
      hash = "sha256-0r5aAmTs+FcmS501tNYKxG9H+Pq6i32BDRBEjWW6M74=";
    };
  };
in
{
  waybar = prev.waybar.overrideAttrs (oldAttrs: {
    src = self.sources.waybar;

    mesonFlags = lib.remove "-Dgtk-layer-shell=enabled" oldAttrs.mesonFlags;

    patches = [ ];
    nativeInstallCheckInputs = [ ];

    buildInputs =
      (builtins.filter (p: p.pname != "wireplumber" && p.pname != "gps") oldAttrs.buildInputs)
      ++ [
        pkgs.wireplumber
        pkgs.gpsd
        pkgs.modemmanager
      ];

    postUnpack = ''
      pushd "$sourceRoot"
      cp -R --no-preserve=mode,ownership ${libcava.src} subprojects/cava-${libcava.version}
      patchShebangs .
      popd
    '';
  });
}
