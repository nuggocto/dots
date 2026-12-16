#!/usr/bin/env bash
# Set Helium's page fonts to generic Liberation families.
#
# Close Helium first, then run:
#   ~/.local/share/helium-fonts/apply.sh
#
# Emoji uses the user-installed Noto Color Emoji fallback.
set -euo pipefail

profile="${HELIUM_PROFILE:-$HOME/.config/net.imput.helium/Default}"
prefs="$profile/Preferences"

if pgrep -x helium >/dev/null 2>&1; then
  echo "Helium is running. Close it, then run this again." >&2
  exit 1
fi

[ -f "$prefs" ] || { echo "No Helium Preferences at $prefs" >&2; exit 1; }

backup="$prefs.pre-fonts-$(date +%Y%m%d-%H%M%S)"
cp -a "$prefs" "$backup"

tmp="$(mktemp "$profile/.Preferences.XXXXXX")"
if jq '
  .webkit.webprefs["default_font_size"] = 16
  | .webkit.webprefs["default_fixed_font_size"] = 13
  | .webkit.webprefs.fonts.standard.Zyyy = "Liberation Sans"
  | .webkit.webprefs.fonts.sansserif.Zyyy = "Liberation Sans"
  | .webkit.webprefs.fonts.serif.Zyyy = "Liberation Serif"
  | .webkit.webprefs.fonts.fixed.Zyyy = "Liberation Mono"
  | .webkit.webprefs.fonts.math.Zyyy = "Liberation Serif"
' "$prefs" > "$tmp"; then
  mv "$tmp" "$prefs"
  chmod 600 "$prefs"
else
  rm -f "$tmp"
  echo "Failed to update Preferences; backup kept at $backup" >&2
  exit 1
fi

echo "Helium fonts updated."
echo "Backup: $backup"
echo "Reopen Helium to use Liberation Sans / Serif / Mono + Noto Color Emoji."
