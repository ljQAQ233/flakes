pkgs:
let
  entries = builtins.readDir ./.;
  dirs = builtins.filter (n: entries.${n} == "directory") (builtins.attrNames entries);
  gen = name: {
    inherit name;
    value = pkgs.callPackage (./. + "/${name}") { };
  };
in
builtins.listToAttrs (map gen dirs)
