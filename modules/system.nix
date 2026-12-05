{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;
    # home-manager runs compinit for the user; skip the second, slower run in /etc/zshrc.
    enableCompletion = false;
    enableBashCompletion = false;
  };
  environment.shells = [ pkgs.zsh ];

  security.pam.services.sudo_local.touchIdAuth = true;
}
