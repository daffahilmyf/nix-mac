{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    age
    bat
    btop
    delta
    eza
    fd
    fzf
    git
    go
    htop
    hyperfine
    jq
    lazydocker
    lazygit
    ripgrep
    sops
    tldr
    vim
    wireguard-tools
    yq
    inputs.bend.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
