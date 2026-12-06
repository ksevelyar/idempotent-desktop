args @ {
  config,
  pkgs,
  lib,
  ...
}: let
  user = "ksevelyar";
  email = "ksevelyar@protonmail.com";
  name = "Sergey Zubkov";
in {
  imports = [
    (import ./shared.nix (args
      // {
        user = user;
        email = email;
        name = name;
      }))
  ];

  home-manager = {
    users.${user} = {
      home.file."wallpapers/johnny.jpg".source = ../assets/wallpapers/johnny.jpg;

      xdg.configFile = {
        "OrcaSlicer/user/default/machine/ender-3-pro-0.4.json".source = ./shared/orca/machine/ender-3-pro-0.4.json;
        "OrcaSlicer/user/default/process/0.12mm-ender-3.json".source = ./shared/orca/process/0.12mm-ender-3.json;
        "OrcaSlicer/user/default/process/0.16mm-ender-3.json".source = ./shared/orca/process/0.16mm-ender-3.json;
        "OrcaSlicer/user/default/process/0.20mm-ender-3.json".source = ./shared/orca/process/0.20mm-ender-3.json;
        "OrcaSlicer/user/default/filament/pla.json".source = ./shared/orca/filament/pla.json;
        "OrcaSlicer/user/default/filament/petg.json".source = ./shared/orca/filament/petg.json;
      };
    };
  };

  age.secrets.ksevelyar-xray-json.file = ../secrets/ksevelyar/xray.age;
  age.secrets.shared-network-manager.file = ../secrets/shared/network-manager.age;
  age.secrets.ksevelyar-environment-variables = {
    file = ../secrets/ksevelyar/environment-variables.age;
    owner = user;
  };
}
