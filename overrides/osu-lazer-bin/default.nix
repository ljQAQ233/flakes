{ lib, ... }:
final: prev:
let
  version = "2026.1115.0";
in
{
  osu-lazer-bin = prev.osu-lazer-bin.overrideAttrs (old: {
    inherit version;

    src = prev.fetchurl {
      url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.AppImage";
      hash = "sha256-ROqHd7gjAHqg7bibdOF/V7BpiomsAXdH9ysBE1Me754=";
    };

    meta = old.meta // {
      changelog = "https://osu.ppy.sh/home/changelog/lazer/${version}";
    };
  });
}
