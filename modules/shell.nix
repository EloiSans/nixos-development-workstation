{ pkgs, ... }:
{
  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  environment.shells = [ pkgs.zsh ];

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
}
