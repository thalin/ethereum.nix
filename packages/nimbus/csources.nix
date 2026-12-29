{ pkgs }:

pkgs.fetchFromGitHub {
  owner = "nim-lang";
  repo = "csources_v4";
  # NOTE: hardcoded by ethereum.nix
  # nim_csourcesHash in ${src}/vendor/nimbus-build-system/vendor/Nim/config/build_config.txt
  rev = "a7a446aa4e2d73cf120c6735b7c1a903cfddb56a";
  # WARNING: Requires manual updates when Nim compiler version changes.
  hash = "sha256-sYtPdgnztvllfmjDfIq1iW6laQ7+ctgmV0HIqDTkHLU=";
}
