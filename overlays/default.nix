{
  inputs,
  self,
  ...
}:
{
  additions = final: _prev: import ../pkgs final.pkgs;

  overrides = import ../overrides { inherit inputs self; };

  stable-pkgs = final: _prev: {
    stable-pkgs = import inputs.nixpkgs-stable {
      system = final.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  };
}
