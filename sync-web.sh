#!/usr/bin/env bash
# Saytdagi o'yinni (index.html + ch/) ilova ichiga ko'chiradi. Ilovada internet yo'q, shuning uchun three.min.js mahalliy fayldan olinadi.
set -euo pipefail
cd "$(dirname "$0")"
A=app/src/main/assets
rm -rf "$A/ch"
cp -r ch "$A/ch"
sed -E 's#https://cdnjs[^"]*three\.min\.js#three.min.js#' index.html > "$A/index.html"
grep -q 'src="three.min.js"' "$A/index.html"
if grep -q 'src="https\?://' "$A/index.html"; then echo "Xato: index.html da tashqi skript qoldi"; exit 1; fi
