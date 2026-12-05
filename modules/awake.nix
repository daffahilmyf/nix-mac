{ pkgs, ... }:
let
  # Runs as root (via sudo) while `awake` is active. Turns off sleep, including lid-close sleep,
  # and turns it back on as soon as the caller exits or the charger is unplugged.
  awake-guard = pkgs.writeShellApplication {
    name = "awake-guard";
    text = ''
      caller="$1"
      /usr/bin/pmset -a disablesleep 1
      while kill -0 "$caller" 2>/dev/null; do
        if /usr/bin/pmset -g batt | grep -q "Battery Power"; then
          echo "awake: charger unplugged, the Mac can sleep again" >&2
          break
        fi
        sleep 15
      done
      /usr/bin/pmset -a disablesleep 0
    '';
  };

  awake = pkgs.writeShellApplication {
    name = "awake";
    text = ''
      if [[ "''${1:-}" == "-h" || "''${1:-}" == "--help" ]]; then
        echo "usage: awake [command...]"
        echo "Keeps the Mac running with the lid closed while on the charger."
        echo "With a command (e.g. 'awake opencode'), until it exits; without one, until Ctrl-C."
        exit 0
      fi
      if ! /usr/bin/pmset -g batt | grep -q "AC Power"; then
        echo "awake: plug in the charger first (closing the lid on battery would drain it)" >&2
        exit 1
      fi

      # Authenticate in the foreground (Touch ID or password), then start the guard in the background.
      /usr/bin/sudo -v
      /usr/bin/sudo -n ${awake-guard}/bin/awake-guard "$$" &
      echo "awake: lid can be closed; sleep comes back when this exits or the charger is unplugged" >&2

      if [[ $# -gt 0 ]]; then
        "$@"
      else
        while true; do sleep 3600; done
      fi
    '';
  };
in
{
  environment.systemPackages = [ awake ];

  # Safety net: if a guard was ever killed before it could clean up, a switch turns sleep back on.
  system.activationScripts.postActivation.text = ''
    /usr/bin/pmset -a disablesleep 0
  '';
}
