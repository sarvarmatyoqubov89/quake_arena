#!/usr/bin/env bash
# Play uchun doimiy imzo kalitini yaratadi. FAQAT BIR MARTA ishga tushiring.
# Kerak: Java (keytool) va openssl.   Ubuntu: sudo apt install default-jre-headless openssl
set -euo pipefail
umask 077
DIR="${1:-$HOME/iron-arena-key}"
if [ -e "$DIR/upload.p12" ]; then echo "Kalit allaqachon bor: $DIR/upload.p12 - qayta yaratilmadi."; exit 1; fi
mkdir -p "$DIR"
PASS="$(openssl rand -hex 24)"
export PASS
keytool -genkeypair -storetype PKCS12 -keystore "$DIR/upload.p12" -alias upload \
  -keyalg RSA -keysize 4096 -validity 10950 -dname "CN=Iron Arena" \
  -storepass:env PASS -keypass:env PASS
printf '%s' "$PASS" > "$DIR/KEYSTORE_PASSWORD.txt"
base64 -w0 "$DIR/upload.p12" > "$DIR/KEYSTORE_BASE64.txt"
echo
echo "Tayyor: $DIR"
echo "GitHub repo > Settings > Secrets and variables > Actions > New repository secret:"
echo "  KEYSTORE_BASE64   = KEYSTORE_BASE64.txt ichidagi matn"
echo "  KEYSTORE_PASSWORD = KEYSTORE_PASSWORD.txt ichidagi matn"
echo "Bu papkani zaxiralab qo'ying, repoga yuklamang va hech kimga yubormang."
