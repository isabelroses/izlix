# bundle lix source info into one file, we do this to hackily update lix to be
# at the latest nightly because lix does weird things with the meta.position
{
  stdenv,
  fetchFromGitHub,
  rustPlatform,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "lix-source-info";
  version = "2.96.0-unstable-2026-12-19";

  # ideally we want to fetch from gitea, but they seem to have their atom file disabled
  src = fetchFromGitHub {
    owner = "lix-project";
    repo = "lix";
    rev = "6ed1557179f1e7903f71b20a20d13775b300a96c";
    hash = "sha256-FdX3a6ugC45qffxp0jbGqeABC36MgIj5VCZkj2mchlc=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    name = "lix-${finalAttrs.version}";
    inherit (finalAttrs) src;
    hash = "sha256-BvxtwpfwKY0vBbCVD/iroz5lKCmfYy2yO4pR53syYsc=";
  };
})
