{
  lib,
  pkgs,
  ...
}:

let
  noProxy = "127.0.0.1,localhost,mirrors.ustc.edu.cn";
  ssids = [
    "ChinaNet-iR2f"
    "ChinaNet-iR2f-5G"
  ];
  proxyInit = ''
    _ssid=$(${pkgs.networkmanager}/bin/nmcli -t -f active,ssid device wifi 2>/dev/null \
      | ${pkgs.gnused}/bin/sed -n 's/^yes://p' \
      | ${pkgs.coreutils}/bin/head -n1)
    for _s in ${lib.escapeShellArgs ssids}; do
      if [ -n "$_ssid" ] && [ "$_ssid" = "$_s" ]; then
        $(mihoro proxy export)
        export no_proxy="${noProxy}"
        break
      fi
    done
  '';
in
{
  environment.etc."profile.local".text = proxyInit;
}
