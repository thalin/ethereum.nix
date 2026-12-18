{ pkgs }:
# Temporary: upstream binary until nixpkgs has rustc >= 1.100 (see package-bin.nix).
if pkgs.stdenv.hostPlatform.system == "x86_64-linux" then
  pkgs.callPackage ./package-bin.nix { }
else
  pkgs.callPackage ./package.nix { }
