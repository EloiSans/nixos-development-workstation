# Per-user configuration (dotfiles) managed by home-manager.
{ settings, ... }:
{
  imports = [ ./vscode.nix ];

  home.username = settings.username;
  home.homeDirectory = "/home/${settings.username}";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  # ── Git ────────────────────────────────────────────────────────
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user = {
        name = settings.git.name;
        email = settings.git.email;
      };
      init.defaultBranch = settings.git.defaultBranch;
      pull.rebase = true;
      push.autoSetupRemote = true;
      fetch.prune = true;
      rebase.autoStash = true;
      merge.conflictStyle = "zdiff3";
      diff.algorithm = "histogram";
      rerere.enabled = true;
      core.editor = "nvim";
      # Every new clone/init gets pre-commit hooks installed automatically
      # when the repo contains a .pre-commit-config.yaml.
      init.templateDir = "~/.git-template";
      alias = {
        st = "status -sb";
        co = "checkout";
        sw = "switch";
        br = "branch";
        lg = "log --graph --oneline --decorate --all";
        amend = "commit --amend --no-edit";
        undo = "reset --soft HEAD~1";
      };
    };
    ignores = [
      ".direnv/"
      ".envrc.local"
      ".idea/"
      ".vscode/"
      "*.swp"
      ".DS_Store"
      "result"
      "result-*"
    ];
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true;
      line-numbers = true;
      side-by-side = false;
    };
  };

  # Created by `pre-commit init-templatedir`: hook stub that runs pre-commit if configured.
  home.file.".git-template/hooks/pre-commit" = {
    executable = true;
    text = ''
      #!/usr/bin/env bash
      if [ -f .pre-commit-config.yaml ] && command -v pre-commit >/dev/null; then
        exec pre-commit hook-impl --config=.pre-commit-config.yaml --hook-type=pre-commit --skip-on-missing-config -- "$@"
      fi
    '';
  };

  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
  };

  # ── Shell ──────────────────────────────────────────────────────
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 100000;
      save = 100000;
      ignoreDups = true;
      share = true;
    };
    shellAliases = {
      ls = "eza --group-directories-first";
      ll = "eza -l --git --group-directories-first";
      la = "eza -la --git --group-directories-first";
      lt = "eza --tree --level=2";
      cat = "bat --paging=never";
      g = "git";
      lg = "lazygit";
      d = "docker";
      dc = "docker compose";
      ld = "lazydocker";
      k = "kubectl";
      v = "nvim";
      rebuild = "nh os switch"; # build, show package diff, activate
      update = "nh os switch --update"; # bump flake.lock, then rebuild
      cleanup = "nh clean all --keep-since 14d --keep 5";
    };
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultCommand = "fd --type f --hidden --exclude .git";
    historyWidget.command = ""; # Ctrl-R belongs to atuin; fzf keeps Ctrl-T / Alt-C
  };

  # Shell history in a searchable SQLite database (Ctrl-R).
  # Optional end-to-end-encrypted sync between machines: `atuin register` / `atuin login`.
  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    flags = [ "--disable-up-arrow" ]; # keep ↑ as plain previous-command
    settings = {
      style = "compact";
      inline_height = 20;
      filter_mode_shell_up_key_binding = "session";
      history_filter = [
        "^export .*(TOKEN|SECRET|PASSWORD|KEY)="
      ];
    };
  };

  programs.bat.enable = true;
  programs.eza.enable = true;

  programs.tmux = {
    enable = true;
    mouse = true;
    keyMode = "vi";
    terminal = "tmux-256color";
    historyLimit = 50000;
    baseIndex = 1;
    escapeTime = 0;
  };

  # ── SSH ────────────────────────────────────────────────────────
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*" = {
      AddKeysToAgent = "yes";
      ServerAliveInterval = 60;
    };
  };
  services.ssh-agent.enable = true;
}
