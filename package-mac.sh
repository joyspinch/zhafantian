#!/usr/bin/env bash
# 打包 macOS 应用：dist/炸翻天.app（发布档、驱动静态链接、临时签名）+ dist/炸翻天-mac.zip
# 正式上架前请把 BUNDLE_ID 改成你自己的，并用开发者证书签名与公证。
set -euo pipefail
cd "$(dirname "$0")"
BUNDLE_ID="${BUNDLE_ID:-com.example.zhafantian}"
VERSION="${VERSION:-1.0.0}"
APP="dist/炸翻天.app"
rm -rf dist && mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources" build/icon
OUT="$APP/Contents/MacOS/zhafantian" ./build.sh --publish --no-strict-null --link-mode static
# 发布档若仍有动态驱动，拷到可执行文件旁（@rpath / @loader_path 可找到）
ZAN_HOME="${ZAN_HOME:-$(cd "$(dirname "$0")" && while [ "$PWD" != "/" ] && [ ! -d "$PWD/zan-lang" ]; do cd ..; done; [ -d "$PWD/zan-lang" ] && echo "$PWD/zan-lang" || echo "$HOME/Desktop/zan-lang")}"
ZAN_PACKAGES_DIR="${ZAN_PACKAGES_DIR:-$(dirname "$ZAN_HOME")/zan-packages-split}"
ZAN_PKG_ARGS=()
[ -d "$ZAN_PACKAGES_DIR" ] && ZAN_PKG_ARGS=(--pkg-dir "$ZAN_PACKAGES_DIR")
for lib in $(otool -L "$APP/Contents/MacOS/zhafantian" | awk '/@rpath\/libzan_/{print $1}' | sed 's#@rpath/##'); do
  src=$(find "$ZAN_HOME/packages" -path "*macos-arm64/$lib" | head -1)
  [ -n "$src" ] && cp "$src" "$APP/Contents/MacOS/"
done
# 图标：游戏自己渲染 512×512，再生成 icns
ZFT_MUTE=1 ZFT_ICON="$PWD/build/icon/raw.png" "$APP/Contents/MacOS/zhafantian"
sips -f vertical build/icon/raw.png >/dev/null
# 截图含 32px 标题栏：图标位于内容区 (384,104) 处
sips -c 512 512 --cropOffset $((104 + 32)) 384 build/icon/raw.png --out build/icon/icon512.png >/dev/null
ICONSET=build/icon/zft.iconset; rm -rf "$ICONSET"; mkdir -p "$ICONSET"
for sz in 16 32 64 128 256 512; do
  sips -z $sz $sz build/icon/icon512.png --out "$ICONSET/icon_${sz}x${sz}.png" >/dev/null
done
cp "$ICONSET/icon_32x32.png" "$ICONSET/icon_16x16@2x.png"
cp "$ICONSET/icon_64x64.png" "$ICONSET/icon_32x32@2x.png"; rm "$ICONSET/icon_64x64.png"
cp "$ICONSET/icon_256x256.png" "$ICONSET/icon_128x128@2x.png"
cp "$ICONSET/icon_512x512.png" "$ICONSET/icon_256x256@2x.png"
iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"
cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>炸翻天</string>
  <key>CFBundleDisplayName</key><string>炸翻天</string>
  <key>CFBundleIdentifier</key><string>${BUNDLE_ID}</string>
  <key>CFBundleVersion</key><string>${VERSION}</string>
  <key>CFBundleShortVersionString</key><string>${VERSION}</string>
  <key>CFBundleExecutable</key><string>zhafantian</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>LSApplicationCategoryType</key><string>public.app-category.card-games</string>
  <key>LSMinimumSystemVersion</key><string>11.0</string>
  <key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
codesign --force --deep --sign - "$APP"
(cd dist && ditto -c -k --keepParent "炸翻天.app" "炸翻天-mac.zip")
echo "打包完成：$APP"
du -sh "$APP" dist/炸翻天-mac.zip
