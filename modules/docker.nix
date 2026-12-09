{ pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
    autoPrune = {
      enable = true;
      dates = "weekly";
      flags = [ "--all" ];
    };
    daemon.settings = {
      features.buildkit = true;
      log-driver = "json-file";
      log-opts = {
        max-size = "10m";
        max-file = "3";
      };
    };
  };

  # Allow running ARM/other-arch images (docker buildx --platform linux/arm64)
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  # Local VMs (virt-manager / libvirt) for testing other OSes
  virtualisation.libvirtd.enable = true;

  environment.systemPackages = with pkgs; [
    docker-compose
    docker-buildx
    lazydocker
    dive # inspect image layers
    hadolint # Dockerfile linter
    trivy # vulnerability scanner: images, filesystems, IaC, SBOMs
    ctop
    kubectl
    kubernetes-helm
    k9s
    kind
  ];
}
