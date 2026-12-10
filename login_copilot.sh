#!/bin/sh
set -eu

CLI=""
if command -v copilot >/dev/null 2>&1; then
    CLI=$(command -v copilot)
fi

# Never use the SDK's cached compatibility executable: it is not the
# standalone GitHub Copilot CLI and does not implement interactive login.
case "$CLI" in
    "$HOME"/.cache/copilot-sdk/*)
        CLI=""
        ;;
esac

if [ -z "$CLI" ] && [ -x "$HOME/.local/bin/copilot" ]; then
    CLI="$HOME/.local/bin/copilot"
fi

if [ -z "$CLI" ]; then
    echo "Die eigenständige GitHub Copilot CLI ist nicht installiert." >&2
    echo "Installation (Debian/Raspberry Pi ARM64):" >&2
    echo "curl -fsSL https://gh.io/copilot-install | bash" >&2
    exit 1
fi

echo "Starte GitHub Copilot CLI."
echo "Gib dort /login ein und folge den Anweisungen. Danach mit /exit beenden."
exec "$CLI"
