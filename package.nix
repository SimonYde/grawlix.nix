{
  pkgs,
  lib,
  grawlix,
}:
pkgs.python3Packages.buildPythonApplication {
  pname = "grawlix";
  version = grawlix.shortRev;

  src = grawlix;

  pyproject = true;

  build-system = with pkgs.python3Packages; [
    setuptools
    setuptools-scm
  ];

  propagatedBuildInputs = grawlix.devShells.${pkgs.stdenv.hostPlatform.system}.default.buildInputs;

  doCheck = false;

  meta = with lib; {
    description = "eBook cli downloader";
    homepage = "https://github.com/jo1gi/grawlix";
    license = licenses.gpl3;
    platforms = platforms.all;
  };
}
