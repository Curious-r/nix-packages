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
  version = "0.3.0-unstable-2026-12-06";

  src = fetchFromGitHub {
    owner = "milieuim";
    repo = "vaultix";
    rev = "20ce4fc864fa01f519741ff9c13baf17a76013ba";
    hash = "sha256-iVj968Hn/1rdQtPQjTFHwo98644CDibLfSSlV3j0Z1U=";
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
