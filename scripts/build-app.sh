#!/bin/zsh
# Builds a distributable Ludothèque: universal .app (Apple Silicon + Intel), a .dmg and a .pkg installer
# (the .pkg removes any previous version before installing).
#
# Nothing personal is embedded: user data lives in ~/Library/Application Support/Ludotheque,
# credentials in the Keychain, caches in ~/Library/Caches/Ludotheque — all created at first launch.
#
# Optional environment variables:
#   VERSION=1.4.0                         version number (required: no default)
#   BUNDLE_ID=app.ludotheque.Ludotheque   bundle identifier
#   SIGN_IDENTITY="Developer ID Application: Name (TEAMID)"   otherwise ad-hoc signature
#   NOTARY_PROFILE=profile                notarytool keychain profile (requires SIGN_IDENTITY)
#   SIGN_INSTALLER_IDENTITY="Developer ID Installer: Name (TEAMID)"   signs the .pkg
#   SPARKLE_KEY_FILE=/path/key.txt        Sparkle EdDSA private key (base64 of the 32-byte Ed25519 seed);
#                                         default /Volumes/Cles-jeremdevgit/ludotheque/sparkle-cle-privee.txt
#   SPARKLE_PUBLIC_KEY=base64             public key embedded in Info.plist (SUPublicEDKey); default: the app's real key.
#                                         Only override together with SPARKLE_KEY_FILE (tests with a throwaway key).
#
# Besides the .dmg and .pkg, produces the Sparkle update archive (Ludotheque-VERSION.zip) and a signed appcast.xml:
# upload all of them to the GitHub release (the app reads releases/latest/download/appcast.xml).
set -e
cd "${0:A:h}/.."

VERSION=${VERSION:?"VERSION manquant (ex. VERSION=1.4.0) : à indiquer explicitement à chaque release"}
BUNDLE_ID=${BUNDLE_ID:-app.ludotheque.Ludotheque}
NAME="Ludothèque"
DIST=dist
APP="$DIST/$NAME.app"
REPO=jeremdevgit/ludotheque
SPARKLE_KEY_FILE=${SPARKLE_KEY_FILE:-/Volumes/Cles-jeremdevgit/ludotheque/sparkle-cle-privee.txt}
SPARKLE_PUBLIC_KEY=${SPARKLE_PUBLIC_KEY:-kuIi9IWXjSswu2GxbzrTNIQ65qams7/Y+EADzfeQMNo=}

# Fail early (before a long build) if the update-signing key is not reachable.
if [[ ! -r "$SPARKLE_KEY_FILE" ]]; then
  echo "✗ Clé de signature Sparkle introuvable : $SPARKLE_KEY_FILE" >&2
  echo "  Monte le volume chiffré « Cles-jeremdevgit » (ou indique SPARKLE_KEY_FILE=/chemin/cle.txt) puis relance." >&2
  exit 1
fi

# OpenSSL 3/4 (Homebrew): the system LibreSSL cannot handle Ed25519 keys.
OPENSSL=${OPENSSL:-/opt/homebrew/bin/openssl}
"$OPENSSL" version 2>/dev/null | grep -Eq '^OpenSSL [34]' \
  || { echo "✗ OpenSSL 3 ou 4 requis (LibreSSL refuse Ed25519) : brew install openssl, ou OPENSSL=/chemin/openssl." >&2; exit 1; }
KEYTMP="$(mktemp -d)"; trap 'rm -rf "$KEYTMP"' EXIT INT TERM   # only public material is ever written here

# The private key must match the SUPublicEDKey embedded in the app, otherwise no installed copy could ever update.
# The seed never touches the disk: it flows through pipes (PKCS#8 prefix + 32-byte seed) into openssl.
[[ "$(tr -d '[:space:]' < "$SPARKLE_KEY_FILE" | base64 -d | wc -c | tr -d ' ')" == 32 ]] \
  || { echo "✗ Clé Sparkle invalide : base64 d'une graine Ed25519 de 32 octets attendu." >&2; exit 1; }
{ printf '302e020100300506032b657004220420' | xxd -r -p; tr -d '[:space:]' < "$SPARKLE_KEY_FILE" | base64 -d; } \
  | "$OPENSSL" pkey -inform DER -pubout -outform DER > "$KEYTMP/pub.der"
DERIVED_PUB="$(tail -c 32 "$KEYTMP/pub.der" | base64)"
if [[ "$DERIVED_PUB" != "$SPARKLE_PUBLIC_KEY" ]]; then
  echo "✗ La clé privée Sparkle ne correspond pas à SUPublicEDKey ($SPARKLE_PUBLIC_KEY)." >&2
  echo "  clé publique dérivée : $DERIVED_PUB" >&2; exit 1
fi

# VERSION must be newer than the last published release (override for tests: LAST_RELEASE=1.2.0).
LAST_RELEASE=${LAST_RELEASE:-$(gh release view --repo "$REPO" --json tagName -q .tagName 2>/dev/null | sed 's/^v//')}
if [[ -n "$LAST_RELEASE" ]]; then
  [[ "$VERSION" != "$LAST_RELEASE" && "$(printf '%s\n%s\n' "$LAST_RELEASE" "$VERSION" | sort -V | tail -1)" == "$VERSION" ]] \
    || { echo "✗ VERSION $VERSION n'est pas supérieure à la dernière release publiée ($LAST_RELEASE)." >&2; exit 1; }
fi

echo "▶ Compilation universelle (arm64 + x86_64)…"
# -file-prefix-map keeps the build machine's paths out of the binary.
swift build -c release --arch arm64 --arch x86_64 -Xswiftc -file-prefix-map -Xswiftc "$PWD=."
BIN="$(swift build -c release --arch arm64 --arch x86_64 --show-bin-path)/Ludotheque"
SPARKLE_FW="$(find .build/artifacts -type d -path '*macos-arm64_x86_64/Sparkle.framework' | head -1)"
SIGN_UPDATE="$(find .build/artifacts -type f -path '*/Sparkle/bin/sign_update' | head -1)"
[[ -d "$SPARKLE_FW" && -x "$SIGN_UPDATE" ]] || { echo "✗ Sparkle introuvable dans .build/artifacts" >&2; exit 1; }

rm -rf "$DIST"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources" "$APP/Contents/Frameworks"
cp "$BIN" "$APP/Contents/MacOS/Ludotheque"
# Sparkle (universal). The app is not sandboxed, so Sparkle's XPC services are not needed: drop them.
cp -R "$SPARKLE_FW" "$APP/Contents/Frameworks/"
rm -rf "$APP/Contents/Frameworks/Sparkle.framework/Versions/B/XPCServices" "$APP/Contents/Frameworks/Sparkle.framework/XPCServices"
otool -l "$APP/Contents/MacOS/Ludotheque" | grep -q "@executable_path/../Frameworks" \
  || install_name_tool -add_rpath @executable_path/../Frameworks "$APP/Contents/MacOS/Ludotheque"
# Debug info stripped, function names kept (lets us profile a slow session).
strip -S "$APP/Contents/MacOS/Ludotheque"

if [[ ! -f Resources/AppIcon.icns ]]; then
  swift scripts/make-icon.swift "$DIST/AppIcon.iconset"
  iconutil -c icns "$DIST/AppIcon.iconset" -o Resources/AppIcon.icns
  rm -rf "$DIST/AppIcon.iconset"
fi
cp Resources/AppIcon.icns "$APP/Contents/Resources/"
# Translations: one .lproj folder per language (the French text is the key; English is the fallback).
cp -R Resources/*.lproj "$APP/Contents/Resources/"

cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>$NAME</string>
  <key>CFBundleDisplayName</key><string>$NAME</string>
  <key>CFBundleIdentifier</key><string>$BUNDLE_ID</string>
  <key>CFBundleExecutable</key><string>Ludotheque</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$VERSION</string>
  <key>CFBundleVersion</key><string>$VERSION</string>
  <key>LSMinimumSystemVersion</key><string>14.0</string>
  <key>LSApplicationCategoryType</key><string>public.app-category.games</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>CFBundleDevelopmentRegion</key><string>en</string>
  <key>CFBundleLocalizations</key><array><string>fr</string><string>en</string><string>es</string><string>de</string><string>it</string><string>pt</string><string>zh-Hans</string><string>ja</string></array>
  <key>SUFeedURL</key><string>https://github.com/$REPO/releases/latest/download/appcast.xml</string>
  <key>SUPublicEDKey</key><string>$SPARKLE_PUBLIC_KEY</string>
  <key>SUEnableAutomaticChecks</key><true/>
  <key>SUScheduledCheckInterval</key><integer>86400</integer>
  <key>NSHumanReadableCopyright</key><string>© 2026 jeremdevgit — GPL-3.0-or-later</string>
</dict></plist>
PLIST

# Safety net: refuse to ship if the build machine's home path leaked into the binary.
if strings -a "$APP/Contents/MacOS/Ludotheque" | grep -q "$HOME"; then
  echo "✗ Le binaire contient un chemin personnel ($HOME) — abandon." >&2; exit 1
fi

# Sign inside-out so the whole bundle is coherent (Sparkle's helpers, then the framework, then the app).
SPK="$APP/Contents/Frameworks/Sparkle.framework/Versions/B"
if [[ -n "$SIGN_IDENTITY" ]]; then
  echo "▶ Signature Developer ID…"
  for item in "$SPK/Autoupdate" "$SPK/Updater.app" "$APP/Contents/Frameworks/Sparkle.framework" "$APP"; do
    codesign --force --options runtime --timestamp -s "$SIGN_IDENTITY" "$item"
  done
else
  for item in "$SPK/Autoupdate" "$SPK/Updater.app" "$APP/Contents/Frameworks/Sparkle.framework" "$APP"; do
    codesign --force -s - "$item"
  done
fi
codesign --verify --deep --strict "$APP"

echo "▶ Création de l'image disque…"
STAGE="$DIST/dmg"
mkdir -p "$STAGE"
cp -R "$APP" "$STAGE/"
ln -s /Applications "$STAGE/Applications"
DMG="$DIST/Ludotheque-$VERSION.dmg"
hdiutil create -volname "$NAME" -srcfolder "$STAGE" -ov -format UDZO "$DMG" >/dev/null
rm -rf "$STAGE"

if [[ -n "$SIGN_IDENTITY" ]]; then
  codesign --force -s "$SIGN_IDENTITY" "$DMG"
  if [[ -n "$NOTARY_PROFILE" ]]; then
    echo "▶ Notarisation…"
    xcrun notarytool submit "$DMG" --keychain-profile "$NOTARY_PROFILE" --wait
    xcrun stapler staple "$DMG"
  fi
fi

echo "▶ Paquet d'installation…"
PKGROOT="$DIST/pkgroot"
mkdir -p "$PKGROOT/Applications"
# Keep the payload path ASCII for pkgbuild/BOM; Finder uses CFBundleDisplayName.
cp -R "$APP" "$PKGROOT/Applications/Ludotheque.app"
# Always install into /Applications (otherwise macOS may "update" a copy found elsewhere).
pkgbuild --analyze --root "$PKGROOT" "$DIST/component.plist" >/dev/null
plutil -replace 0.BundleIsRelocatable -bool false "$DIST/component.plist"
PKG="$DIST/Ludotheque-$VERSION.pkg"
pkgbuild --root "$PKGROOT" --ownership recommended --scripts scripts/pkg --component-plist "$DIST/component.plist" \
         --identifier "$BUNDLE_ID" --version "$VERSION" --install-location / "$PKG" >/dev/null
rm -rf "$PKGROOT" "$DIST/component.plist"
if [[ -n "$SIGN_INSTALLER_IDENTITY" ]]; then
  productsign --sign "$SIGN_INSTALLER_IDENTITY" "$PKG" "$PKG.signed" && mv "$PKG.signed" "$PKG"
fi

echo "▶ Archive de mise à jour et appcast signé…"
ZIP="$DIST/Ludotheque-$VERSION.zip"
ditto -c -k --sequesterRsrc --keepParent "$APP" "$ZIP"
SIG="$("$SIGN_UPDATE" --ed-key-file "$SPARKLE_KEY_FILE" "$ZIP")"   # sparkle:edSignature="…" length="…"
VERSION="$VERSION" REPO="$REPO" SIG="$SIG" ZIP_NAME="$(basename "$ZIP")" python3 -I - > "$DIST/appcast.xml" <<'PY'
import os, re, html, pathlib
v, repo = os.environ["VERSION"], os.environ["REPO"]
log = pathlib.Path("CHANGELOG.md").read_text(encoding="utf-8")
m = re.search(r"^## " + re.escape(v) + r"\b.*?\n(.*?)(?=^## |\Z)", log, re.S | re.M)
if not m:
    raise SystemExit(f"✗ Section « ## {v} » introuvable dans CHANGELOG.md (notes de version vides interdites).")
notes = m.group(1).split("### English")[0].strip()[:4000]
body = html.escape(notes)   # plain text only: never HTML from a changelog
sig = os.environ["SIG"]
print(f"""<?xml version="1.0" encoding="utf-8"?>
<rss version="2.0" xmlns:sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle">
  <channel>
    <title>Ludothèque</title>
    <item>
      <title>Version {v}</title>
      <sparkle:version>{v}</sparkle:version>
      <sparkle:shortVersionString>{v}</sparkle:shortVersionString>
      <sparkle:minimumSystemVersion>14.0</sparkle:minimumSystemVersion>
      <description><![CDATA[<div style="white-space: pre-wrap; font-family: -apple-system, sans-serif;">{body.replace("]]>", "]]&gt;")}</div>]]></description>
      <enclosure url="https://github.com/{repo}/releases/download/v{v}/{os.environ["ZIP_NAME"]}" type="application/octet-stream" {sig}/>
    </item>
  </channel>
</rss>""")
PY
# Independent check: the signature written in the appcast must verify against the public key embedded in the app.
grep -o 'sparkle:edSignature="[^"]*"' "$DIST/appcast.xml" | cut -d'"' -f2 | base64 -d > "$KEYTMP/sig.bin"
"$OPENSSL" pkeyutl -verify -rawin -pubin -keyform DER -inkey "$KEYTMP/pub.der" -in "$ZIP" -sigfile "$KEYTMP/sig.bin" >/dev/null \
  || { echo "✗ La signature de l'appcast ne se vérifie pas avec la clé publique de l'app." >&2; exit 1; }
(cd "$DIST" && shasum -a 256 "Ludotheque-$VERSION.dmg" "Ludotheque-$VERSION.pkg" "Ludotheque-$VERSION.zip" > SHA256SUMS.txt)

echo "✓ $PWD/$APP ($(du -sh "$APP" | cut -f1))"
echo "✓ $PWD/$DMG ($(du -sh "$DMG" | cut -f1))"
echo "✓ $PWD/$PKG ($(du -sh "$PKG" | cut -f1))"
echo "✓ $PWD/$ZIP + $PWD/$DIST/appcast.xml (à téléverser avec le .dmg, le .pkg et SHA256SUMS.txt)"
