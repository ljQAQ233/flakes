{
  pkgs,
  ...
}:
{
  virtualisation = {
    # container
    containers = {
      enable = true;
      registries = {
        settings = {
          "registry" = [
            { location = "docker.io"; }
            { location = "quay.io"; }
          ];
        };
      };
    };
    podman = {
      enable = true;
      dockerCompat = true;
    };
    # virtual machine
    libvirtd.enable = true;
    spiceUSBRedirection.enable = true;
  };

  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = [ "maouai233" ];

  # SMB share for the Windows VM.  The libvirt "default" network is
  # 192.168.122.0/24, so the host is reachable at 192.168.122.1.
  # In Windows:  Map network drive -> \\192.168.122.1\pool
  services.samba = {
    enable = true;
    settings = {
      global = {
        workgroup = "WORKGROUP";
        "server string" = "nixos";
        "netbios name" = "nixos";
        "map to guest" = "Bad User";
        "interfaces" = "lo virbr0";
        "bind interfaces only" = "yes";
        "server min protocol" = "SMB2";
      };
      pool = {
        path = "/home/maouai233/sys/vm/pool";
        browseable = "yes";
        "read only" = "no";
        "guest ok" = "yes";
        "force user" = "maouai233";
        "create mask" = "0664";
        "directory mask" = "0775";
      };
    };
  };

  networking.firewall.interfaces.virbr0.allowedTCPPorts = [
    139
    445
  ];
}
