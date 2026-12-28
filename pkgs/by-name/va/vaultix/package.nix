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
  version = "0.3.0-unstable-2026-12-27";

  src = fetchFromGitHub {
    owner = "milieuim";
    repo = "vaultix";
    rev = "b84ea2cc3d3b79202f74f438c9965a73a997feb0";
    hash = "sha256-V9bCVhFB4OBs7DmSUSl0iVBIS8upR/0BI+XRsGPSIBg=";
  };

  cargoHash = "sha256-xbxAg9B6YiljG1vkOYw7WlYi7moXE0iDydg60jZrTMY=";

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
