_: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/users.nix
    ../../modules/desktop.nix
    ../../modules/docker.nix
    ../../modules/dev-tools.nix
    ../../modules/browser-testing.nix
    ../../modules/shell.nix
    ../../modules/security.nix
  ];

  # Bootloader: UEFI with systemd-boot. Switch to GRUB for legacy BIOS machines.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # Do not change after install: see `man configuration.nix` (system.stateVersion).
  system.stateVersion = "26.11";
}
