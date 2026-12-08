{
  lib,
  pkgs,
  settings,
  ...
}:
lib.mkIf settings.desktop {
  services.xserver.enable = true;
  services.xserver.xkb.layout = settings.keyboardLayout;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  services.printing.enable = true;
  hardware.graphics.enable = true;
  hardware.bluetooth.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    noto-fonts
    noto-fonts-color-emoji
  ];

  environment.systemPackages = with pkgs; [
    firefox
    chromium
    vscode
    ghostty
    gnome-tweaks
    dbeaver-bin
    bruno # API client
    wl-clipboard
  ];
}
