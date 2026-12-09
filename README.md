# NixOS development workstation

[![Check](https://github.com/EloiSans/nixos-development-workstation/actions/workflows/check.yml/badge.svg)](https://github.com/EloiSans/nixos-development-workstation/actions/workflows/check.yml)

A flake-based, reproducible NixOS setup for software development.

## What you get

| Area | Included |
|---|---|
| **Containers** | Docker (BuildKit, weekly auto-prune, log rotation), Compose, Buildx, ARM emulation via binfmt, lazydocker, dive, hadolint, trivy (vulnerability scanning), kubectl, helm, k9s, kind, libvirt |
| **Git & CI** | git + LFS, act (run GitHub Actions locally), gh, glab, lazygit, delta, git-crypt, gitleaks, commitizen, sane defaults & aliases |
| **pre-commit** | `pre-commit` installed system-wide; every `git clone`/`git init` gets a hook that runs it automatically when the repo has a `.pre-commit-config.yaml` |
| **CLI** | ripgrep, fd, bat, eza, zoxide, fzf, btop, dust, duf, procs, jq, yq, httpie, xh, tldr, tmux, neovim, helix |
| **Languages** | Node 22 + pnpm + bun, Python 3 + uv, Go, Rust (rustup), JDK 21, gcc/make/cmake/just |
| **Nix workflow** | flakes, nh (`nh os switch` with package diff + weekly cleanup), nvd, nix-output-monitor, direnv + nix-direnv (`use flake`), nix-ld for prebuilt binaries |
| **Cloud / infra** | OpenTofu (`tofu`), AWS / GCP / Azure CLIs, sops, age |
| **Browsers & E2E** | Google Chrome, Chromium, chromedriver, Playwright CLI with Nix-built browsers (`PLAYWRIGHT_BROWSERS_PATH` preset) |
| **AI coding agents** | Claude Code (`claude`), Codex (`codex`) |
| **Shell** | zsh with autosuggestions, syntax highlighting, starship prompt, atuin history (Ctrl-R), aliases |
| **VS Code** (with desktop) | ~40 extensions declared in [`home/vscode.nix`](home/vscode.nix): Nix, GitLens, GitHub/GitLab, Dev Containers, Remote SSH, Kubernetes, ESLint/Prettier, Python/Ruff, Go, Rust, Java, Playwright, OpenTofu, Claude Code, Codex…; telemetry off, format on save |
| **Desktop** (optional) | GNOME, PipeWire, Ghostty, Firefox, DBeaver, Bruno, Nerd Fonts |
| **Networking & security** | Tailscale mesh VPN, firewall on, SSH key-only (no root), fail2ban |

## Layout

```
flake.nix                    # inputs (nixos-26.11, home-manager) and outputs
settings.nix                 # ← your username, git identity, locale, desktop on/off
hosts/workstation/           # machine: bootloader + hardware-configuration.nix
modules/
  base.nix                   # nix settings, locale, kernel, GC, nix-ld, inotify limits
  users.nix                  # your user and groups (docker, wheel…)
  desktop.nix                # GNOME + GUI apps (skipped when desktop = false)
  docker.nix                 # Docker, Kubernetes tooling, libvirt
  dev-tools.nix              # git, pre-commit, CLI tools, languages, cloud CLIs, AI agents
  browser-testing.nix        # Chrome, Chromium, Playwright with Nix-provided browsers
  shell.nix                  # zsh as default shell
  security.nix               # firewall, ssh, fail2ban
home/default.nix             # home-manager dotfiles: git, zsh, starship, tmux, fzf…
home/vscode.nix              # VS Code extensions and settings
```

## Install

1. Install NixOS from the [official ISO](https://nixos.org/download/) (the graphical installer is fine).
2. On the new machine, clone this repo:
   ```bash
   nix-shell -p git --run "git clone <this-repo-url> ~/nixos-config"
   cd ~/nixos-config
   ```
3. Replace the placeholder hardware config with the real one:
   ```bash
   sudo nixos-generate-config --show-hardware-config > hosts/workstation/hardware-configuration.nix
   ```
4. Edit `settings.nix` (username, git name/email, timezone, keyboard, `desktop`).
5. Build and switch:
   ```bash
   sudo nixos-rebuild switch --flake .#workstation
   ```
6. Log in as your user, then run `passwd` to replace the initial password.
7. Optional one-time setup:
   ```bash
   sudo tailscale up --operator=$USER   # join your Tailscale network
   atuin register   # or `atuin login`: encrypted shell-history sync
   ```

## Day-to-day

```bash
rebuild          # nh os switch: build, show package diff, activate (~/nixos-config)
update           # bump flake.lock (new package versions) and rebuild
cleanup          # delete old generations now (also runs weekly)
act              # run this repo's GitHub Actions locally in Docker
trivy image IMG  # scan a container image for vulnerabilities
nix run .#vm     # boot the config in a throwaway QEMU VM to try changes safely
nix fmt          # format all .nix files
```

Per-project environments: add a `flake.nix` with a `devShell` and an `.envrc` containing `use flake`, then `direnv allow`.

Playwright: browsers come from Nix, so keep your project's `@playwright/test` (npm) on the same version as nixpkgs' `playwright-driver` (check with `playwright --version`). `npx playwright install` is not needed.

Claude Code and Codex are installed by Nix, so their built-in self-updaters can't replace them: run `update` to get newer versions.

Rolling back: pick an older generation in the boot menu, or `sudo nixos-rebuild switch --rollback`.

## Working on this repo

`nix develop` (or `direnv allow`) gives you nixfmt, statix, deadnix, nil and installs the pre-commit hooks.

## CI

[`.github/workflows/check.yml`](.github/workflows/check.yml) runs on every push to `main` and on pull requests:

- **Lint**: all pre-commit hooks (whitespace, YAML, private keys, gitleaks, nixfmt, statix, deadnix).
- **Evaluate**: `nix flake check`, full evaluation of the NixOS system, and a dry-run build that resolves every package in the closure. Its job summary lists what would be built locally.
