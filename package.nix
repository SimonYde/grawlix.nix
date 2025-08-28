{
  pkgs,
  lib,
  grawlix,
}:
let
  inherit (lib) concatStringsSep substring;

  mkDate =
    longDate:
    (concatStringsSep "-" [
      (substring 0 4 longDate)
      (substring 4 2 longDate)
      (substring 6 2 longDate)
    ]);

  date = mkDate (grawlix.lastModifiedDate or "19700101");

  blackboxprotobuf = pkgs.python3Packages.buildPythonPackage rec {
    pname = "blackboxprotobuf";
    version = "1.0.1";

    pyproject = true;

    build-system = with pkgs.python3Packages; [
      setuptools
      setuptools-scm
    ];

    src = pkgs.python3Packages.fetchPypi {
      inherit pname version;
      sha256 = "sha256-IztxTmwkzp0cILhxRioiCvkXfk/sAcG3l6xauGoeHOo=";
    };

    propagatedBuildInputs = with pkgs.python3Packages; [ protobuf ];

    patchPhase = ''
      substituteInPlace ./requirements.txt \
      --replace "protobuf==3.10.0" "protobuf"
    '';

    doCheck = false;
  };
in
pkgs.python3Packages.buildPythonApplication {
  pname = "grawlix";
  version = "${date}_${grawlix.shortRev or "dirty"}";

  src = grawlix;

  pyproject = true;

  build-system = with pkgs.python3Packages; [
    setuptools
    setuptools-scm
  ];

  propagatedBuildInputs = with pkgs.python3Packages; [
    appdirs
    beautifulsoup4
    blackboxprotobuf
    ebooklib
    httpx
    importlib-resources
    lxml
    pycryptodome
    rich
    tomli
    urllib3
  ];

  doCheck = false;

  meta = with lib; {
    description = "eBook cli downloader";
    homepage = "https://github.com/jo1gi/grawlix";
    license = licenses.gpl3;
    platforms = platforms.all;
  };
}
