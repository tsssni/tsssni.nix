{
  fetchFromGitHub,
  lib,
  stdenvNoCC,
}:
stdenvNoCC.mkDerivation {
  pname = "bcdec";
  version = "0-unstable-2026-09-02";

  src = fetchFromGitHub {
    owner = "iOrange";
    repo = "bcdec";
    rev = "80859ed3b7afb1c527a2a99d70c61457bea72d0c";
    hash = "sha256-d27A9JmNx/ZV772NC2JzvKW1OZb+EBT5mPAasWM5sCc=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 bcdec.h $out/include/bcdec.h
    runHook postInstall
  '';

  meta = {
    description = "Single header library to decode BC1-BC7 compressed textures";
    homepage = "https://github.com/iOrange/bcdec";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
  };
}
