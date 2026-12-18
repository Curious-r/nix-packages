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
  version = "0.3.0-unstable-2026-12-18";

  src = fetchFromGitHub {
    owner = "milieuim";
    repo = "vaultix";
    rev = "d502151ecd94370efe70190d888b8c593a3c833b";
    hash = "sha256-4k7iLW6U8MqARDHB1jB3sTL++7+ECdwLxxr7ccDhcJI=";
  };

  cargoHash = "sha256-92pjygKi9U/7NaXJPthvjBZfWHesdbzZ0ao+H8Z33vU=";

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
