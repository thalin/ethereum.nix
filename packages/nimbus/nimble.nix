{ pkgs }:

pkgs.fetchFromGitHub {
  owner = "nim-lang";
  repo = "nimble";
  fetchSubmodules = true;
  # NOTE: hardcoded by ethereum.nix
  # NimbleStableCommit in ${src}/vendor/nimbus-build-system/vendor/Nim/koch.nim
  rev = "9d01187fd7f350e91e108b5e4ad9373dfe3c8f6e";
  # WARNING: Requires manual updates when Nim compiler version changes.
  hash = "sha256-m7acrvS3xj/e7ewwwmSbWXjaEiriyDShw2+yZAGkFO4=";
}
