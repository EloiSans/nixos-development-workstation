_: {
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ ];
    # Trust Docker bridge traffic so containers can reach host services.
    trustedInterfaces = [ "docker0" ];
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # Lock out IPs brute-forcing SSH.
  services.fail2ban.enable = true;
}
