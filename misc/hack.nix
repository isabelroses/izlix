# bundle lix source info into one file, we do this to hackily update lix to be
# at the latest nightly because lix does weird things with the meta.position
{
  stdenv,
  fetchFromGitHub,
  rustPlatform,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "lix-source-info";
  version = "2.96.0-unstable-2026-12-15";

  # ideally we want to fetch from gitea, but they seem to have their atom file disabled
  src = fetchFromGitHub {
    owner = "lix-project";
    repo = "lix";
    rev = "cf4ca76e45f62b9ca9c736fde89fb12ba868e8a1";
    hash = "sha256-H7M9DYlqTLC5l6Tb50syXQ4wRmn4KmUtwhrE7gRlYXU=";
  };

  cargoDeps = rustPlatform.fetchCargoVendor {
    name = "lix-${finalAttrs.version}";
    inherit (finalAttrs) src;
    hash = "sha256-BvxtwpfwKY0vBbCVD/iroz5lKCmfYy2yO4pR53syYsc=";
  };
})
