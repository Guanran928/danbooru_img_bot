{
  lib,
  python3,
}:

python3.pkgs.buildPythonApplication rec {
  pname = "danbooru_img_bot";
  version = "0.1.0";
  format = "pyproject";

  src = lib.cleanSource ./.;

  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;

  build-system = with python3.pkgs; [
    setuptools
    setuptools-scm
  ];

  dependencies = with python3.pkgs; [
    python-telegram-bot
    aiohttp
  ];

  meta = {
    homepage = "https://github.com/Guanran928/danbooru_img_bot";
    license = lib.licenses.mit;
    mainProgram = "danbooru_img_bot";
  };
}
