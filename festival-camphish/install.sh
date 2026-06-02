#!/bin/bash
# Install Urdu festival CamPhish customizations into an existing CamPhish folder.
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CAMPHISH_DIR="${1:-$(dirname "$SCRIPT_DIR")/Tools/CamPhish}"

if [[ ! -d "$CAMPHISH_DIR" ]]; then
  echo "[!] CamPhish folder not found: $CAMPHISH_DIR"
  echo "    Clone it first:"
  echo "    git clone https://github.com/techchipnet/CamPhish.git \"$CAMPHISH_DIR\""
  exit 1
fi

cp "$SCRIPT_DIR/festivalwishes.html" "$SCRIPT_DIR/template.php" "$SCRIPT_DIR/post.php" \
   "$SCRIPT_DIR/rebuild_festival.sh" "$CAMPHISH_DIR/"
cp "$SCRIPT_DIR/camphish.sh" "$CAMPHISH_DIR/camphish.sh"
chmod +x "$CAMPHISH_DIR/camphish.sh" "$CAMPHISH_DIR/rebuild_festival.sh" 2>/dev/null || true

echo "[+] Installed festival templates into: $CAMPHISH_DIR"
echo "[+] Run: cd \"$CAMPHISH_DIR\" && bash camphish.sh"
