#!/bin/bash
# Applies the saved chiaki-ng settings to this Mac.
# Writes only the keys in settings/*.plist, so your console pairing and PSN login are left alone.
set -euo pipefail
cd "$(dirname "$0")"
osascript -e 'quit app "chiaki-ng"' 2>/dev/null || true
backup="$HOME/Library/Application Support/Chiaki/settings-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup"
defaults export com.chiaki.Chiaki "$backup/chiaki-settings.plist" 2>/dev/null || true
defaults export com.chiaki.pl_render_params "$backup/render-params.plist" 2>/dev/null || true
echo "Backed up current settings to: $backup"
python3 -I - <<'PY'
import plistlib, subprocess
for domain, path in [("com.chiaki.Chiaki", "settings/chiaki-settings.plist"),
                     ("com.chiaki.pl_render_params", "settings/render-params.plist")]:
    with open(path, "rb") as f:
        for key, value in plistlib.load(f).items():
            kind = "-bool" if isinstance(value, bool) else "-int" if isinstance(value, int) else "-string"
            subprocess.run(["defaults", "write", domain, key, kind, str(value).lower() if kind == "-bool" else str(value)], check=True)
            print(f"  {key} = {value}")
PY
echo "Done. Open chiaki-ng."
