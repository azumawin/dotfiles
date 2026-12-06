{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage rec {
  pname = "hashcards";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "azumawin";
    repo = "hashcards";
    rev = "9fb0de4c9452eb790e02595b0646ec6d4a028e94";
    hash = "sha256-7/eP1vYm2iwZ4XUK0fOWJ9fF+lMdxBgySmgpnXuFEQ4=";
  };

  cargoHash = "sha256-Y1KXi95xDjqyxerIwrdktL6MLT5xWoeddB2nRJTkl/c=";

  # disable tests on build, just trust
  doCheck = false;

  meta = {
    description = "Plain text-based spaced repetition system";
    homepage = "https://github.com/azumawin/hashcards";
    license = lib.licenses.asl20;
    mainProgram = "hashcards";
  };
}
