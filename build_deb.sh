#!/bin/sh
# LunaGPT development line 1.16.4; actual package version comes from lunagpt/version.py.
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
OUT="$ROOT/dist"
STAGE="$ROOT/build/deb-root"
VERSION=$(grep '^APP_VERSION = ' "$ROOT/lunagpt/version.py" | cut -d '"' -f 2)
if [ -z "$VERSION" ]; then
  echo "Fehler: APP_VERSION konnte aus lunagpt/version.py nicht gelesen werden." >&2
  exit 1
fi
rm -rf "$STAGE"
mkdir -p "$STAGE/DEBIAN" "$STAGE/usr/share/doc/lunagpt" "$STAGE/usr/bin" "$STAGE/usr/share/lunagpt/lunagpt" \
  "$STAGE/usr/share/applications" "$STAGE/usr/share/icons/hicolor/256x256/apps" "$OUT"
sed "s/^Version: .*/Version: $VERSION/" "$ROOT/debian/control" > "$STAGE/DEBIAN/control"
find "$STAGE" -type d -exec chmod g-s {} +
chmod g-s "$STAGE" "$STAGE/DEBIAN" || true
chmod 755 "$STAGE/DEBIAN"
cp "$ROOT/bin/lunagpt" "$STAGE/usr/bin/lunagpt"
chmod 755 "$STAGE/usr/bin/lunagpt"
cp "$ROOT/lunagpt/"*.py "$STAGE/usr/share/lunagpt/lunagpt/"
chmod 644 "$STAGE/usr/share/lunagpt/lunagpt/"*.py
if [ -d "$ROOT/lunagpt/vendor" ]; then
  cp -a "$ROOT/lunagpt/vendor" "$STAGE/usr/share/lunagpt/lunagpt/"
  find "$STAGE/usr/share/lunagpt/lunagpt/vendor" -type d -exec chmod 755 {} +
  find "$STAGE/usr/share/lunagpt/lunagpt/vendor" -type f -exec chmod 644 {} +
fi
cp "$ROOT/requirements.txt" "$STAGE/usr/share/lunagpt/requirements.txt"
cp "$ROOT/requirements-copilot.txt" "$STAGE/usr/share/doc/lunagpt/requirements-copilot.txt"
cp "$ROOT/login_copilot.sh" "$STAGE/usr/share/doc/lunagpt/login_copilot.sh"
chmod 755 "$STAGE/usr/share/doc/lunagpt/login_copilot.sh"
cp "$ROOT/BEFEHLSUEBERSICHT_LUNAGPT.txt" "$STAGE/usr/share/doc/lunagpt/BEFEHLSUEBERSICHT_LUNAGPT.txt"
cp "$ROOT/README.md" "$STAGE/usr/share/doc/lunagpt/README.md"
cp "$ROOT/CHANGELOG.md" "$STAGE/usr/share/doc/lunagpt/CHANGELOG.md"
cp "$ROOT/share/applications/lunagpt.desktop" "$STAGE/usr/share/applications/"
cp "$ROOT/share/icons/hicolor/256x256/apps/lunagpt.svg" "$STAGE/usr/share/icons/hicolor/256x256/apps/"
# Desktop launchers and icons must be world-readable for desktop environments.
chmod 644 "$STAGE/usr/share/applications/lunagpt.desktop" \
  "$STAGE/usr/share/icons/hicolor/256x256/apps/lunagpt.svg"
dpkg-deb --build --root-owner-group "$STAGE" "$OUT/lunagpt_${VERSION}_all.deb"
echo "Built: $OUT/lunagpt_${VERSION}_all.deb"
