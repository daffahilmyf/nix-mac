{ ... }:
{
  homebrew = {
    enable = true;
    caskArgs = {
      appdir = "/Applications";
    };
    onActivation = {
      cleanup = "zap";
    };
    taps = [
      "hashicorp/tap"
      "oven-sh/bun"
      "anomalyco/tap"
    ];
    brews = [
      "act"
      "oven-sh/bun/bun"
      "cloudflared"
      "dvc"
      "ffmpeg"
      "gh"
      "helm"
      "hey"
      "hurl"
      "k6"
      "kubectx"
      "kubeseal"
      "kustomize"
      "buf"
      "anomalyco/tap/opencode"
      "hashicorp/tap/vault"
      "awscli"
      "hashicorp/tap/terraform"
      "terragrunt"
      "nvm"
      "openjdk"
      "openssh"
      "poetry"
      { name = "pnpm"; args = [ "--overwrite" ]; }
      "python@3.12"
      "rust"
      "uv"
      "zellij"
      "zsh-autocomplete"
    ];
    casks = [
      "claude"
      "cloudflare-warp"
      "font-0xproto-nerd-font"
      "font-3270-nerd-font"
      "font-agave-nerd-font"
      "font-anonymice-nerd-font"
      "font-arimo-nerd-font"
      "font-aurulent-sans-mono-nerd-font"
      "font-bigblue-terminal-nerd-font"
      "font-bitstream-vera-sans-mono-nerd-font"
      "font-blex-mono-nerd-font"
      "font-caskaydia-cove-nerd-font"
      "font-caskaydia-mono-nerd-font"
      "font-code-new-roman-nerd-font"
      "font-comic-shanns-mono-nerd-font"
      "font-commit-mono-nerd-font"
      "font-cousine-nerd-font"
      "font-d2coding-nerd-font"
      "font-daddy-time-mono-nerd-font"
      "font-dejavu-sans-mono-nerd-font"
      "font-departure-mono-nerd-font"
      "font-jetbrains-mono-nerd-font"
      "dbeaver-community"
      "discord"
      "docker-desktop"
      "google-chrome"
      "hashicorp-vagrant"
      "cursor"
      "postman"
      "slack"
      "whatsapp"
      "tailscale-app"
      "opencode-desktop"
      "visual-studio-code"
      "redis-insight"
      "zed"
    ];
  };
}
