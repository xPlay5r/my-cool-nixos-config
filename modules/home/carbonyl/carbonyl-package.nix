{
  stdenv,
  fetchFromGitHub,
  ...
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "carbonyl";
  version = "0.0.3";

  src = fetchFromGitHub {
    owner = "fathyb";
    repo = "carbonyl";
    rev = "v${finalAttrs.version}";
    # nix-prefetch-url --unpack https://github.com/fathyb/carbonyl/archive/refs/tags/v0.0.3.tar.gz --type sha256
    sha256 = "11jk7am5w9z2ri75hcc0f35lhi51jxnmqkvzj7hsrv3k9h1qpg6n";
  };
})
