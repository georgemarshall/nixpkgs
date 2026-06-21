{
  lib,
  stdenv,
  fetchFromGitHub,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "vpinball";
  version = "10.8.0";
  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "vpinball";
    repo = "vpinball";
    tag = "v${finalAttrs.version}-2051-28dd6c3";
    hash = "sha256-hCExkZeidVfXMmSFg4usRnLufFAqoFh4yq5Nsctw2jk=";
  };

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Visual Pinball";
    homepage = "https://github.com/vpinball/vpinball";
    changelog = "https://github.com/vpinball/vpinball/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [
      georgemarshall
    ];
    mainProgram = "vpinball";
    platforms = lib.platforms.all;
  };
})
