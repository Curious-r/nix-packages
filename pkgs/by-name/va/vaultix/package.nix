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
  version = "0.3.0-unstable-2026-12-09";

  src = fetchFromGitHub {
    owner = "milieuim";
    repo = "vaultix";
    rev = "d6cf61ad5437a69f421ae4e258acb4256a797c74";
    hash = "sha256-/yTKENdWS+jyAp2pyteV+okMwYJ7KxRlcf0aZZr012k=";
  };

  cargoHash = "sha256-vwmpldSje3vUA86tn9NayhYqVn5jg8LMo//sPWx2j68=";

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
