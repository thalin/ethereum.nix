{ pkgs }:

# Nim >= 2.4 builds nifler and nifmake from this during `koch boot`.
# Fetched without submodules on purpose: its only one is Nim itself.
pkgs.fetchFromGitHub {
  owner = "nim-lang";
  repo = "nimony";
  # NOTE: hardcoded by ethereum.nix
  # NimonyStableCommit in ${src}/vendor/nimbus-build-system/vendor/Nim/koch.nim
  rev = "95afaa04c950bca65dd34054e39aba68956b14ff";
  # WARNING: Requires manual updates when Nim compiler version changes.
  hash = "sha256-pyleQneQ0JiwUbaem1SBwMpAZYParppKI3Uwit6kR7s=";
}
