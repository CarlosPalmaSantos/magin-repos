#!/usr/bin/env bash
# build.sh <dir de salida> <fichero con los nombres ya publicados>
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
out=$(realpath "$1") published=$(realpath "$2")
work=$(mktemp -d)

while read -r name url path <&3; do
  [[ -z $name || $name == \#* ]] && continue
  git clone -q "$url" "$work/$name"
  cd "$work/$name/${path:-.}"
  # Descarga las fuentes y ejecuta pkgver(), sin compilar
  makepkg --nobuild --nodeps --noprepare
  mapfile -t files < <(makepkg --packagelist)
  if grep -qxF "$(basename "${files[0]}")" "$published"; then
    echo ">> $name sin cambios"
    continue
  fi
  PKGDEST=$out makepkg --syncdeps --force --noconfirm
done 3<"$root/packages.txt"
