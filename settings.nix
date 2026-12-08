# Edit these values before the first `nixos-rebuild`.
{
  system = "x86_64-linux";
  hostname = "workstation";

  username = "dev";
  fullName = "Developer";
  # Initial password for the first login; change it with `passwd` afterwards.
  initialPassword = "changeme";

  git = {
    name = "Your Name";
    email = "you@example.com";
    defaultBranch = "main";
  };

  timeZone = "Europe/Madrid";
  locale = "en_US.UTF-8";
  extraLocale = "ca_ES.UTF-8"; # used for dates, units, currency…
  keyboardLayout = "es";

  # Graphical desktop (GNOME). Set to false for a headless/server dev box.
  desktop = true;
}
