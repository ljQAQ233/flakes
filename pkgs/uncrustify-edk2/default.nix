{
  lib,
  pkgs,
  stdenv,
  fetchurl,
  ...
}:
stdenv.mkDerivation rec {
  pname = "uncrustify-edk2";
  version = "73.0.11";
  src = fetchurl {
    url = "https://github.com/tianocore/uncrustify/releases/download/${version}/uncrustify-release.zip";
    hash = "sha256-sW7gPeZVGnqlR2Jr2JXx+R0ERnthZzNPQaKsvvRhfJs=";
  };

  cfg_edk2 = fetchurl {
    url = "https://raw.githubusercontent.com/tianocore/uncrustify/${version}/etc/edk2.cfg";
    hash = "sha256-KC4B+NV3iIWSeGQRwZb6VTxVYWxJekvdJnAbS9DQNjk=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [
    pkgs.unzip
    pkgs.makeWrapper
  ];

  phases = [
    "unpackPhase"
    "installPhase"
  ];
  installPhase = ''
    install -Dm755 Linux-x86/uncrustify $out/bin/uncrustify
    install -Dm555 ${cfg_edk2} $out/etc/edk2.cfg

    makeWrapper $out/bin/uncrustify $out/bin/uncrustify-edk2 \
      --add-flags "-c $out/etc/edk2.cfg"
  '';

  meta = with lib; {
    description = "Tianocore fork of Uncrustify";
    homepage = "https://github.com/tianocore/uncrustify";
    maintainers = [ maintainers.tianocore ];
    mainProgram = "uncrustify-edk2";
  };
}
