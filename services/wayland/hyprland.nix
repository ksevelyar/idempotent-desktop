{pkgs, ...}: {
  imports = [
    ./waybar-weather.nix
  ];

  # NOTE: use gtk file dialogs in qt apps like telegram
  xdg.autostart.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];
    config = {
      common.default = ["gtk"];
      hyprland.default = ["hyprland" "gtk"];
    };
  };
  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
    NIXOS_OZONE_WL = "1";
  };

  programs.hyprland = {
    enable = true;
  };

  security.soteria.enable = true;

  services.speechd.enable = false;
  services.displayManager = {
    defaultSession = "hyprland";
    ly = {
      enable = true;
      settings = {
        corner_top_left = "";
        corner_top_right = "";
        corner_bottom_left = "";
        corner_bottom_right = "";
      };
    };
  };

  environment.systemPackages = with pkgs; [
    vanilla-dmz
    dracula-theme
    dracula-icon-theme

    sunsetr
    hyprlock
    hypridle
    wpaperd
    hyprpicker
    rofi
    waybar
    grim
    slurp
    jq
  ];
}
