# bundle lix source info into one file, we do this to hackily update lix to be
# at the latest nightly because lix does weird things with the meta.position
{
  stdenv,
  fetchFromGitHub,
  rustPlatform,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "lix-source-info";
  version = "2.96.0-unstable-2026-12-16";

  # ideally we want to fetch from gitea, but they seem to have their atom file disabled
  src = fetchFromGitHub {
    owner = "lix-project";
    repo = "lix";
    rev = "0619b904277d395ed5a643422ec66b12651c6534";
    hash = "sha256-dxSmP/itSdVRUzSirz9BQF0M+cms0oGzmo62oohr4RI=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    name = "lix-${finalAttrs.version}";
    inherit (finalAttrs) src;
    hash = "sha256-BvxtwpfwKY0vBbCVD/iroz5lKCmfYy2yO4pR53syYsc=";
  };
})
