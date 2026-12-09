{ pkgs, settings, ... }:
{
  networking.hostName = settings.hostname;
  networking.networkmanager.enable = true;

  time.timeZone = settings.timeZone;
  i18n.defaultLocale = settings.locale;
  i18n.extraLocaleSettings = {
    LC_ADDRESS = settings.extraLocale;
    LC_MEASUREMENT = settings.extraLocale;
    LC_MONETARY = settings.extraLocale;
    LC_PAPER = settings.extraLocale;
    LC_TELEPHONE = settings.extraLocale;
    LC_TIME = settings.extraLocale;
  };
  console.keyMap = settings.keyboardLayout;

  # Latest stable kernel for best hardware support on recent laptops.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  nixpkgs.config.allowUnfree = true;

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      trusted-users = [
        "root"
        "@wheel"
      ];
    };
  };

  # nh: friendlier nixos-rebuild (`nh os switch`) with build progress and a
  # package diff before activation; also replaces nix.gc for cleanup.
  programs.nh = {
    enable = true;
    flake = "/home/${settings.username}/nixos-config";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 14d --keep 5";
    };
  };

  # Run unpatched dynamic binaries (VS Code Remote, prebuilt language servers, pip wheels…)
  programs.nix-ld.enable = true;

  # Larger inotify limits for file watchers (IDEs, webpack, vite, jest…)
  boot.kernel.sysctl = {
    "fs.inotify.max_user_watches" = 1048576;
    "fs.inotify.max_user_instances" = 1024;
  };

  zramSwap.enable = true;
  services.fwupd.enable = true;
  services.fstrim.enable = true;
  hardware.enableRedistributableFirmware = true;
}
