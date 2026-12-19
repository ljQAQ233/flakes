{
  inputs,
  self,
  ...
}:
inputs.nixpkgs.lib.composeManyExtensions [
  (import ./waybar {
    inherit inputs self;
    lib = inputs.nixpkgs.lib;
    pkgs = inputs.nixpkgs;
  })
  (import ./osu-lazer-bin {
    inherit inputs self;
    lib = inputs.nixpkgs.lib;
  })
]
