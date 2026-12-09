{ pkgs, ... }:
{
  programs.git = {
    enable = true;
    lfs.enable = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true; # `use flake` in .envrc, cached dev shells
  };

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = false;
  };

  environment.systemPackages = with pkgs; [
    # ── Version control ──────────────────────────────────────────
    git
    gh # GitHub CLI
    glab # GitLab CLI
    lazygit
    delta
    git-crypt
    pre-commit
    commitizen
    gitleaks # secret scanning
    act # run GitHub Actions workflows locally (uses Docker)

    # ── Modern CLI replacements ──────────────────────────────────
    ripgrep # grep
    fd # find
    bat # cat
    eza # ls
    zoxide # cd
    fzf
    btop # top
    dust # du
    duf # df
    procs # ps
    sd # sed
    tldr
    httpie
    xh

    # ── Classic CLI essentials ───────────────────────────────────
    curl
    wget
    unzip
    zip
    p7zip
    jq
    yq-go
    tree
    file
    which
    rsync
    openssl
    htop
    tmux
    watch
    lsof
    strace
    dnsutils
    nmap
    netcat-openbsd
    mtr

    # ── Editors ──────────────────────────────────────────────────
    neovim
    helix

    # ── Build toolchain & languages ──────────────────────────────
    gnumake
    gcc
    pkg-config
    cmake
    just
    nodejs_22
    pnpm
    bun
    python3
    uv # fast Python package/project manager
    go
    rustup
    jdk21

    # ── AI coding agents (from nixpkgs-unstable: they release often) ──
    unstable.claude-code # `claude`
    unstable.codex # `codex`

    # ── Linters / formatters ─────────────────────────────────────
    shellcheck
    shfmt
    nixfmt
    nil # Nix language server
    statix
    yamllint

    # ── Nix workflow ─────────────────────────────────────────────
    nvd # diff packages between system generations
    nix-output-monitor # `nom build …`: readable build progress

    # ── Cloud / infra ────────────────────────────────────────────
    opentofu # `tofu`, open-source Terraform fork
    awscli2
    google-cloud-sdk
    azure-cli
    sops
    age
  ];

  # Man pages for dev packages
  documentation.dev.enable = true;
}
