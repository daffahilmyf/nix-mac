{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Shell and everyday CLI
    bat
    btop
    delta
    eza
    fd
    fzf
    git
    gh
    htop
    hyperfine
    jq
    lazygit
    ripgrep
    tldr
    vim
    yq
    zellij

    # Secrets and networking
    age
    sops
    wireguard-tools

    # Containers, Kubernetes and infra
    act
    awscli2
    docker-credential-helpers
    kubectl
    kubectx
    kubernetes-helm
    kubeseal
    kustomize
    lazydocker
    terragrunt

    # Languages and package managers
    bun
    fnm
    pnpm
    poetry
    uv
    inputs.bend.packages.${pkgs.stdenv.hostPlatform.system}.default

    # API, load testing and data
    buf
    dvc
    ffmpeg
    hey
    hurl
    k6

    # AI and dev tools (previously global npm packages)
    allure
    codex
    firebase-tools
    gemini-cli
    opencode
  ];
}
