#!/bin/bash
# Double-clickable launcher for Indeed CV Downloader (macOS).
#
# Double-clicking this file opens Terminal, removes the macOS
# "downloaded from the internet" (Gatekeeper) flag from the bundled
# app so the unsigned binary is allowed to run, and then starts it.

cd "$(dirname "$0")" || exit 1
APP="./IndeedCVDownloader"

if [ ! -f "$APP" ]; then
  echo "Could not find IndeedCVDownloader next to this launcher."
  read -r -p "Press Return to close." _
  exit 1
fi

# Allow the unsigned binary to run: strip quarantine + ensure it's executable.
xattr -dr com.apple.quarantine "$APP" 2>/dev/null || true
chmod +x "$APP" 2>/dev/null || true

"$APP"

echo
read -r -p "Finished. Press Return to close this window." _
