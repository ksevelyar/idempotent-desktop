{pkgs, ...}: {
  environment.variables = {
    EDITOR = "nvim";
    BROWSER = "firefox";
    TERMINAL = "alacritty";
  };

  # NOTE: required for element
  services.gnome.gnome-keyring.enable = true;
  services.gnome.gcr-ssh-agent.enable = false;
  programs.browserpass.enable = true;

  # NOTE: GParted uses pkexec for elevation.
  security.polkit.enablePkexecWrapper = true;

  environment.systemPackages = with pkgs; [
    cliphist
    wl-clipboard
    wev
    nemo
    wdisplays
    wf-recorder

    firefox
    google-chrome
    yt-dlp
    transmission_4-gtk

    evince
    mpv
    swayimg
    imv

    anki
    telegram-desktop
    element-desktop
    rustdesk-flutter
    mumble

    alacritty
    kitty
    foot

    gparted
    brightnessctl
    libnotify

    rofi
    rofimoji

    lxappearance
    libva-utils
  ];
}
