#!/opt/bin/sh
set -eu

VERSION=1.1.32
ARCHIVE_SHA256=f264e14aab3100dce01f5932c9ffefa872428765b6117b5c0e2598b331ca0d0b
URL="https://raw.githubusercontent.com/marvin666-ru/enigma-etp-binaries/main/Enigma-ETP-Keenetic-${VERSION}-arm64-mt7621.zip"
BB=/opt/bin/busybox

[ -x "$BB" ] && [ -x /opt/bin/sh ] || {
    echo 'ERROR: initialize Entware on the router first.' >&2
    exit 1
}
[ "$(id -u)" = 0 ] || {
    echo 'ERROR: run this script as root from exec sh.' >&2
    exit 1
}
umask 077
"$BB" mkdir -p /opt/tmp
INSTALL_DIR="$("$BB" mktemp -d /opt/tmp/etp-install.XXXXXX)"
trap '"$BB" rm -rf "$INSTALL_DIR"' EXIT
trap 'exit 1' HUP INT TERM
cd "$INSTALL_DIR"

echo "Downloading Enigma ETP Keenetic ${VERSION}..."
if command -v curl >/dev/null 2>&1; then
    curl -fL --connect-timeout 15 --max-time 300 "$URL" -o etp.zip
elif command -v wget >/dev/null 2>&1; then
    wget -O etp.zip "$URL"
else
    echo 'ERROR: install curl or wget with HTTPS support first.' >&2
    exit 1
fi
printf '%s  etp.zip\n' "$ARCHIVE_SHA256" | "$BB" sha256sum -c -
"$BB" unzip -o etp.zip
/opt/bin/sh ./Enigma-ETP-Keenetic/install.sh install
