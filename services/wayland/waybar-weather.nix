{
  config,
  lib,
  pkgs,
  ...
}: let
  waybar-weather = pkgs.rustPlatform.buildRustPackage {
    pname = "waybar-weather";
    version = "0.1.0";
    src = lib.cleanSource ./waybar-weather;
    cargoDeps = pkgs.rustPlatform.importCargoLock {
      lockFile = ./waybar-weather/Cargo.lock;
    };
    doCheck = false;

    env = {
      LATITUDE = toString config.location.latitude;
      LONGITUDE = toString config.location.longitude;
    };
  };
in {
  environment.systemPackages = [waybar-weather];
}
