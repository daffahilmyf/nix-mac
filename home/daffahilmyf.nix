{ config, pkgs, ... }:
let
  home = config.home.homeDirectory;
in
{
  home.stateVersion = "24.05";

  home.packages = with pkgs; [
    spotify
  ];

  programs.git.enable = true;
  programs.git.settings = {
    user = {
      name = "Daffa Hilmy Fadhlurrohman";
      email = "daffahilmanafrizal@gmail.com";
      signingKey = "${home}/.ssh/github.pub";
    };
    gpg = {
      format = "ssh";
    };
    commit = {
      gpgsign = true;
    };
  };

  programs.go = {
    enable = true;
    env = {
      GOPATH = "${home}/go";
      GOBIN = "${home}/go/bin";
    };
  };

  programs.java = {
    enable = true;
    package = pkgs.jdk27;
  };

  programs.starship.enable = true;
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
  };
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    # Only rebuild the completion cache once a day; otherwise load it as-is.
    completionInit = ''
      autoload -Uz compinit
      _zcompdump="''${ZDOTDIR:-$HOME}/.zcompdump"
      if [[ -f $_zcompdump && -z $(find "$_zcompdump" -mtime +1 2>/dev/null) ]]; then
        compinit -C -d "$_zcompdump"
      else
        compinit -d "$_zcompdump"
      fi
      unset _zcompdump
    '';
    autosuggestion.enable = true;
    oh-my-zsh = {
      enable = true;
      # Prompt comes from starship; oh-my-zsh is only here for the git aliases.
      theme = "";
      plugins = [ "git" ];
    };
    shellAliases = {
      k = "kubectl";
      kns = "kubens";
      kctx = "kubectx";
      kseal = "kubeseal --controller-name sealed-secrets --controller-namespace sealed-secrets --cert ~/.kube/sealed-secrets-cert.pem";
      kseal-example = "echo 'kseal --format yaml --namespace your-namespace < secret.yaml > sealed-secret.yaml'";
      vault = "VAULT_ADDR=https://vault.tesutotech.my.id vault";
    };
    initContent = ''
      # Node version manager: fnm reads .nvmrc / .node-version and switches on cd
      eval "$(fnm env --use-on-cd --version-file-strategy=recursive --shell zsh)"
    '';
  };

  home.sessionVariables = {
    KUBECONFIG = "${home}/.kube/k3s.yaml";
    VAULT_ADDR = "https://vault.tesutotech.my.id";
  };

  home.sessionPath = [
    "${home}/.local/bin"
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
    "${home}/.cargo/bin"
    "${home}/.bun/bin"
    "${home}/go/bin"
    # OrbStack's CLIs (docker, orb, ...). OrbStack normally adds this to .zprofile itself, which
    # home-manager owns.
    "${home}/.orbstack/bin"
    # Kiri's tap cask installs only the app; its CLIs live inside it, and `kiri setup` can't edit
    # the home-manager-managed .zshrc to add them itself.
    "/Applications/Kiri.app/Contents/MacOS"
    "/Applications/Kiri.app/Contents/Resources/bin"
  ];

  xdg.configFile."zellij/config.kdl" = {
    source = if pkgs.stdenv.isDarwin then ./zellij/config.darwin.kdl else ./zellij/config.linux.kdl;
    force = true;
  };
}
