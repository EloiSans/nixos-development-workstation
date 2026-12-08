{ pkgs, settings, ... }:
{
  users.users.${settings.username} = {
    isNormalUser = true;
    description = settings.fullName;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
      "video"
      "audio"
      "dialout" # serial devices (microcontrollers, USB-serial adapters)
    ];
    shell = pkgs.zsh;
    inherit (settings) initialPassword;
    # openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAA... you@laptop" ];
  };

  security.sudo.wheelNeedsPassword = true;
}
