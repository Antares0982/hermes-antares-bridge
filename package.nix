{
  lib,
  stdenv,
}:
stdenv.mkDerivation {
  pname = "hermes-antares-bridge";
  version = "0.1.0";

  src = ./.;

  installPhase = ''
    mkdir -p $out
    cp plugin.yaml __init__.py adapter.py protocol.py $out/
  '';

  meta = with lib; {
    description = "RabbitMQ bridge plugin for Hermes Agent to Antares Telegram bot";
    license = licenses.mit;
  };
}
