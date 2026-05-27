{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    docker
    git
    go
    cargo
    rustc
    tailscale
    vim
    wireguard-tools
  ];
}
