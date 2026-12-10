#!/bin/sh
set -eu

# Offizieller GitHub-Installer unterstützt Linux ARM64 (aarch64).
if ! command -v curl >/dev/null 2>&1; then
    echo "curl fehlt. Bitte zuerst mit 'sudo apt install curl' installieren." >&2
    exit 1
fi
exec sh -c 'curl -fsSL https://gh.io/copilot-install | bash'
