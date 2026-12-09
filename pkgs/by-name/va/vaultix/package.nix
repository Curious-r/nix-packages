{
  lib,
  fetchFromGitHub,
  rustPlatform,
  nix-update-script,
  stdenv,
  mold,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "vaultix";

  # Upstream has not released the changes we need yet, so this tracks
  # upstream main at a fixed source revision.
  version = "0.3.0-unstable-2026-12-08";

  src = fetchFromGitHub {
    owner = "milieuim";
    repo = "vaultix";
    rev = "ab8336ed7d43e44bd334ef6e0b3dc0fc00928d58";
    hash = "sha256-XyG1/SwV8nXCvmrbwBefJgGU8LsVP6dvTh+g8ZuK2cQ=";
  };

  cargoHash = "sha256-8quSIQ80PBS210Xm13pcIEhUM2kN+d6wtRd5DDRjrK0=";

  nativeBuildInputs = [
    rustPlatform.bindgenHook
  ]
  ++ lib.optional stdenv.hostPlatform.isLinux mold;

  strictDeps = true;
  doCheck = false;

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    mainProgram = "vaultix";
    platforms = lib.platforms.linux;
  };
})
