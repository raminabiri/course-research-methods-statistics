#!/usr/bin/env sh
# Copy the launcher created by the Debian package into the user's desktop.
set -eu

source=/usr/share/applications/Research\ Methodology.desktop
if [ ! -f "$source" ]; then
  source=$(find /usr/share/applications -maxdepth 1 -type f -name '*.desktop' \
    -exec grep -l -E '^Exec=.*research-methodology-desktop([[:space:]]|$)' {} + | head -n1)
fi
if [ ! -f "$source" ]; then
  printf '%s\n' 'Install the .deb package first.' >&2
  exit 1
fi

target=$(xdg-user-dir DESKTOP 2>/dev/null || true)
if [ -z "$target" ] || [ "$target" = "$HOME" ]; then
  target="$HOME/Desktop"
fi
mkdir -p "$target"
launcher="$target/Research Methodology.desktop"
install -m 755 "$source" "$launcher"
if command -v gio >/dev/null 2>&1; then
  gio set "$launcher" metadata::trusted true 2>/dev/null || true
fi
printf '%s\n' "$launcher"
