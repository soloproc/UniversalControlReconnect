#!/bin/zsh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
APP="$ROOT/dist/通用控制重连.app"
BINARY="UniversalControlReconnect"
BUNDLE_ID="local.kimi.UniversalControlReconnect"

swift test --package-path "$ROOT"
BIN_DIR="$(swift build --package-path "$ROOT" -c release --show-bin-path)"
swift build --package-path "$ROOT" -c release

mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN_DIR/$BINARY" "$APP/Contents/MacOS/$BINARY"
cp "$ROOT/Sources/UniversalControlReconnect/Info.plist" "$APP/Contents/Info.plist"
cp "$ROOT/LICENSE" "$APP/Contents/Resources/LICENSE.txt"

xattr -cr "$APP"
xattr -d com.apple.FinderInfo "$APP" 2>/dev/null || true
codesign --force --sign - --timestamp=none --strip-disallowed-xattrs \
  -r="designated => identifier \"$BUNDLE_ID\"" "$APP"
codesign --verify --deep --strict "$APP"

if [[ "${OPEN_APP:-1}" != "0" ]]; then
  open "$APP"
fi

print "Built and verified: $APP"
