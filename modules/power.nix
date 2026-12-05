{ ... }:
{
  # Battery-only power settings, applied with pmset on every switch.
  # This Mac spends most of its time asleep with the lid closed, so fewer wake-ups matter more than
  # background freshness. Settings on charger are left at macOS defaults.
  system.activationScripts.postActivation.text = ''
    echo "applying battery power settings..." >&2
    # Power Nap wakes the Mac every ~15 minutes for Spotlight, Mail, iCloud and calendar refreshes.
    /usr/bin/pmset -b powernap 0
  '';
}
