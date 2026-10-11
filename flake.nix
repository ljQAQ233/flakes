{
  description = "Your new nix config";

  inputs = {
    # nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs.url = "git+https://mirror.nju.edu.cn/git/nixpkgs.git?ref=nixos-unstable&shallow=1";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-scratchpad-flake = {
      url = "git+https://gh-proxy.com/https://github.com/gvolpe/niri-scratchpad.git?ref=main&shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      my = import ./myconfig.nix;
      flakeDir = "/home/maouai233/flakes/";
      specialArgs = { inherit inputs flakeDir; };
      extraSpecialArgs = { inherit inputs flakeDir; };
    in
    {
      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          inherit specialArgs;
          inherit system;
          modules = [
            ./nixos/configuration.nix
            ./nixos/my-frame.nix
            { inherit my; }
            home-manager.nixosModules.home-manager
            {
              nixpkgs.overlays = [
                (import ./pkgs)
              ];
            }
            {
              home-manager = {
                useUserPackages = true;
                useGlobalPkgs = true;
                users.maouai233 = {
                  imports = [
                    ./home/home.nix
                    ./nixos/my-frame.nix
                    { inherit my; }
                  ]
                  ++ (import ./modules);
                };
                inherit extraSpecialArgs;
              };
            }
          ];
        };
      };
    };
}
