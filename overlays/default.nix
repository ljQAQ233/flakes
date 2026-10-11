{
  inputs,
  ...
}:
{
  additions = final: _prev: import ../pkgs final.pkgs;

  overrides = inputs.nixpkgs.lib.composeManyExtensions [
    # (import ../override/example.nix)
  ];

  stable-pkgs = final: _prev: {
    stable-pkgs = import inputs.nixpkgs-stable {
      system = final.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  };
}
