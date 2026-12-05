{ ... }:
{
  # Homebrew is only for GUI apps and the few CLI tools that work better from Homebrew.
  # CLI tools live in hosts/common.nix.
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
      "libracoder/kiri"
    ];
    brews = [
      # HashiCorp tools are unfree, so the Nix cache has no prebuilt binaries for them.
      "hashicorp/tap/terraform"
      "hashicorp/tap/vault"
      # The Cloudflare Tunnel system service (/Library/LaunchDaemons/com.cloudflare.cloudflared.plist)
      # runs /opt/homebrew/bin/cloudflared, so it has to come from Homebrew.
      "cloudflared"
      # Homebrew's OpenSSH supports FIDO/security keys out of the box.
      "openssh"
    ];
    casks = [
      "font-jetbrains-mono-nerd-font"

      "claude"
      "cloudflare-warp"
      "cursor"
      "dbeaver-community"
      "discord"
      "docker-desktop"
      # Trying Kiri as a Docker Desktop replacement; drop docker-desktop once it holds up.
      "libracoder/kiri/kiri"
      "google-chrome"
      "hashicorp-vagrant"
      "opencode-desktop"
      "postman"
      "redis-insight"
      "slack"
      "tailscale-app"
      "visual-studio-code"
      "whatsapp"
      "zed"
    ];
  };
}
