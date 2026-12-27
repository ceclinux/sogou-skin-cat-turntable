#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKIN_NAME="小猫打哈欠"
SKIN_SRC="$SCRIPT_DIR/skin/$SKIN_NAME"
SOGOU_BASE="$HOME/Library/Application Support/Sogou/InputMethod"

if [ ! -d "$SKIN_SRC" ]; then
  echo "Error: Skin folder not found at $SKIN_SRC" >&2
  exit 1
fi

if [ ! -d "$SOGOU_BASE" ]; then
  echo "Error: Sogou Input Method directory not found at $SOGOU_BASE" >&2
  exit 1
fi

# Install to global Skins directory
mkdir -p "$SOGOU_BASE/Skins"
rm -rf "$SOGOU_BASE/Skins/$SKIN_NAME"
cp -R "$SKIN_SRC" "$SOGOU_BASE/Skins/$SKIN_NAME"

# Detect active logged-in Sogou user profile (if any) and install + activate there too
TARGET_SKIN_PATH="$SOGOU_BASE/Skins/$SKIN_NAME"
TARGET_PREFS="$SOGOU_BASE/SogouPY/UserPreferences.plist"

if [ -d "$SOGOU_BASE/SogouPY.users" ]; then
  for user_dir in "$SOGOU_BASE/SogouPY.users"/*; do
    if [ -d "$user_dir" ] && [ -f "$user_dir/UserPreferences.plist" ]; then
      mkdir -p "$user_dir/Skins"
      rm -rf "$user_dir/Skins/$SKIN_NAME"
      cp -R "$SKIN_SRC" "$user_dir/Skins/$SKIN_NAME"
      TARGET_SKIN_PATH="$user_dir/Skins/$SKIN_NAME"
      TARGET_PREFS="$user_dir/UserPreferences.plist"
    fi
  done
fi

if [ -f "$TARGET_PREFS" ]; then
  python3 - "$TARGET_PREFS" "$TARGET_SKIN_PATH" <<'PY'
import plistlib, sys
prefs_path, skin_path = sys.argv[1], sys.argv[2]
with open(prefs_path, "rb") as f:
    data = plistlib.load(f)
data["keySkinPath"] = skin_path
data["keySkinEncryptMD5"] = ""
data["keyStatusBarShow"] = 1
with open(prefs_path, "wb") as f:
    plistlib.dump(data, f)
PY
fi

sync
pkill -x SogouInput 2>/dev/null || true
sleep 1.5
pgrep -x SogouInput >/dev/null 2>&1 || open -g -a "/Library/Input Methods/SogouInput.app" 2>/dev/null || true

echo "Installed '$SKIN_NAME' to: $TARGET_SKIN_PATH"
echo "SogouInput restarted. Switch to Sogou Pinyin and click the vinyl turntable to play/pause!"
