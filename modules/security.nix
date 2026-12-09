_: {
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ ];
    # Trust Docker bridge traffic so containers can reach host services.
    trustedInterfaces = [
      "docker0"
      "tailscale0" # only your own Tailscale devices can reach this interface
    ];
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # Tailscale: private mesh VPN between your devices. Run `sudo tailscale up` once.
  services.tailscale = {
    enable = true;
    useRoutingFeatures = "client"; # can use exit nodes / subnet routes
  };

  # Lock out IPs brute-forcing SSH.
  services.fail2ban.enable = true;
}
