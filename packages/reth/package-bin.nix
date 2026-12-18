# Temporary: reth 2.12.x needs rustc 1.100 (evm2 1.0.0), which nixpkgs
# doesn't have yet, so use the upstream release binary. Switch default.nix
# back to ./package.nix once nixpkgs ships rustc >= 1.100.
{
  autoPatchelfHook,
  fetchurl,
  gcc-unwrapped,
  lib,
  stdenv,
  versionCheckHook,
  zlib,
}:
stdenv.mkDerivation rec {
  pname = "reth";
  version = "2.12.1";

  src = fetchurl {
    url = "https://github.com/paradigmxyz/reth/releases/download/v${version}/reth-v${version}-x86_64-unknown-linux-gnu.tar.gz";
    hash = "sha256-IevoOdp0/gM4mnsXj403zdN8PK3l1NDt5ejYnLScF5w=";
  };

  sourceRoot = ".";

  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [
    gcc-unwrapped.lib
    zlib
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 reth $out/bin/reth
    runHook postInstall
  '';

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  passthru.category = "Execution Clients";

  meta = {
    description = "Modular, contributor-friendly and blazing-fast implementation of the Ethereum protocol (upstream binary)";
    homepage = "https://github.com/paradigmxyz/reth";
    license = with lib.licenses; [
      mit
      asl20
    ];
    mainProgram = "reth";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
}
