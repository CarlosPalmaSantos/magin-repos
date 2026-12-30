#!/usr/bin/env bash
# Una vez por equipo: añade el repositorio [magin] a pacman
set -euo pipefail

if ! grep -q '^\[magin\]' /etc/pacman.conf; then
  sudo tee -a /etc/pacman.conf >/dev/null <<'CONF'

[magin]
# Sin firmar: confías en quien pueda publicar en magin-repos
SigLevel = Optional TrustAll
Server = https://github.com/CarlosPalmaSantos/magin-repos/releases/download/repo
CONF
fi
sudo pacman -Sy
