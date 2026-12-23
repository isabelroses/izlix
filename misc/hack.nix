# bundle lix source info into one file, we do this to hackily update lix to be
# at the latest nightly because lix does weird things with the meta.position
{
  stdenv,
  fetchFromGitHub,
  rustPlatform,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "lix-source-info";
  version = "2.96.0-unstable-2026-12-22";

  # ideally we want to fetch from gitea, but they seem to have their atom file disabled
  src = fetchFromGitHub {
    owner = "lix-project";
    repo = "lix";
    rev = "0553241dccd27617a80c7f0a963703c83d17fe2f";
    hash = "sha256-748KwviTnpmxWaHrEs+N9W6OW8Bt8cCz9Ft6r8/xxPw=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    name = "lix-${finalAttrs.version}";
    inherit (finalAttrs) src;
    hash = "sha256-BvxtwpfwKY0vBbCVD/iroz5lKCmfYy2yO4pR53syYsc=";
  };
})
