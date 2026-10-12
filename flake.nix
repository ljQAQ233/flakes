{
  description = "Your new nix config";

  inputs = {
    nixpkgs.url = "git+https://mirror.nju.edu.cn/git/nixpkgs.git?ref=nixos-unstable&shallow=1";
    nixpkgs-stable.url = "git+https://mirror.nju.edu.cn/git/nixpkgs.git?ref=nixos-25.11&shallow=1";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-scratchpad-flake = {
      url = "git+https://gh-proxy.com/https://github.com/gvolpe/niri-scratchpad.git?ref=main&shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    waybar-src = {
      url = "github:Alexays/Waybar";
      inputs.nixpkgs.follows = "nixpkgs";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      my = import ./myconfig.nix;
      flakeDir = "/home/maouai233/flakes/";
    in
    {
      # Your custom packages
      # Accessible through 'nix build', 'nix shell', etc
      packages = import ./pkgs nixpkgs.legacyPackages.${system};
      # Formatter for your nix files, available through 'nix fmt'
      # Other options beside 'alejandra' include 'nixpkgs-fmt'
      formatter = nixpkgs.legacyPackages.${system}.alejandra;

      # Your custom packages and modifications, exported as overlays
      overlays = import ./overlays { inherit inputs self; };
      # Reusable nixos modules you might want to export
      # These are usually stuff you would upstream into nixpkgs
      nixosModules = import ./modules/nixos;
      # Reusable home-manager modules you might want to export
      # These are usually stuff you would upstream into home-manager
      homeManagerModules = import ./modules/home-manager;

      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./nixos/configuration.nix
            ./nixos/my-frame.nix
            { inherit my; }
          ];
        };
      };

      sources = {
        waybar = inputs.waybar-src;
      };

      # Available through 'home-manager --flake .#your-username@your-hostname'
      homeConfigurations = {
        "maouai233" = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          extraSpecialArgs = { inherit inputs flakeDir my; };
          modules = [
            # > Our main home-manager configuration file <
            ./home/home.nix
            ./nixos/my-frame.nix
            { inherit my; }
          ]
          ++ (import ./modules);
        };
      };
    };
}
