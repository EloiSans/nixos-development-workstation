# VS Code with a declarative set of extensions and settings.
#
# Extensions come from nixpkgs where available, and from the VS Code
# Marketplace mirror (nix-vscode-extensions) otherwise. Extensions you install
# from the VS Code UI still work: the extensions folder stays writable.
{
  lib,
  pkgs,
  settings,
  ...
}:
let
  # Marketplace extensions compatible with the installed VS Code version.
  marketplace = (pkgs.forVSCodeVersion pkgs.vscode.version).vscode-marketplace;
in
lib.mkIf settings.desktop {
  programs.vscode = {
    enable = true;
    package = pkgs.vscode;

    profiles.default = {
      enableUpdateCheck = false; # updates come from Nix (`update`)
      enableExtensionUpdateCheck = false;

      extensions =
        (with pkgs.vscode-extensions; [
          # Nix
          jnoortheen.nix-ide
          mkhl.direnv

          # Git & forges
          eamodio.gitlens
          github.vscode-pull-request-github
          github.vscode-github-actions
          gitlab.gitlab-workflow

          # Containers, remote, Kubernetes
          ms-azuretools.vscode-containers
          ms-vscode-remote.remote-containers
          ms-vscode-remote.remote-ssh
          ms-kubernetes-tools.vscode-kubernetes-tools

          # JavaScript / TypeScript / web
          dbaeumer.vscode-eslint
          esbenp.prettier-vscode
          bradlc.vscode-tailwindcss

          # Python
          ms-python.python
          ms-python.vscode-pylance
          ms-python.debugpy
          charliermarsh.ruff

          # Go, Rust, Java
          golang.go
          rust-lang.rust-analyzer
          vadimcn.vscode-lldb
          redhat.java
          vscjava.vscode-java-debug

          # Shell, config files, docs
          timonwong.shellcheck
          foxundermoon.shell-format
          redhat.vscode-yaml
          tamasfe.even-better-toml
          mikestead.dotenv
          ms-vscode.makefile-tools
          yzhang.markdown-all-in-one

          # AI
          anthropic.claude-code

          # Editor quality of life
          editorconfig.editorconfig
          usernamehw.errorlens
          streetsidesoftware.code-spell-checker
          pkief.material-icon-theme
        ])
        ++ (with marketplace; [
          openai.chatgpt # Codex
          ms-playwright.playwright
          opentofu.vscode-opentofu
        ]);

      userSettings = {
        # Editor
        "editor.fontFamily" = "'JetBrainsMono Nerd Font', 'Droid Sans Mono', monospace";
        "editor.fontLigatures" = true;
        "editor.formatOnSave" = true;
        "editor.rulers" = [
          80
          120
        ];
        "editor.minimap.enabled" = false;
        "editor.bracketPairColorization.enabled" = true;
        "files.trimTrailingWhitespace" = true;
        "files.insertFinalNewline" = true;
        "workbench.iconTheme" = "material-icon-theme";
        "terminal.integrated.defaultProfile.linux" = "zsh";
        "terminal.integrated.fontFamily" = "'JetBrainsMono Nerd Font'";

        # Privacy & updates (Nix manages versions)
        "telemetry.telemetryLevel" = "off";
        "update.mode" = "none";
        "extensions.autoUpdate" = false;

        # Git
        "git.autofetch" = true;
        "git.confirmSync" = false;

        # Nix: nil language server + nixfmt
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nil";
        "nix.serverSettings".nil.formatting.command = [ "nixfmt" ];

        # Formatters per language
        "[javascript]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
        "[typescript]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
        "[typescriptreact]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
        "[json]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
        "[python]"."editor.defaultFormatter" = "charliermarsh.ruff";

        # Containers: use Docker Compose v2 plugin
        "containers.composeCommand" = "docker compose";

        # Playwright: browsers are provided by Nix (see modules/browser-testing.nix)
        "playwright.reuseBrowser" = true;
      };
    };
  };
}
