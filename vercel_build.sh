#!/bin/sh
# Fabrication sur Vercel : le jeu (cette branche) + ses médias (branche medias), réunis dans public/
set -e
rm -rf public /tmp/medias
mkdir -p public
cp index.html nouveau.html econ_server.mjs pvp_server.mjs public/
git clone --quiet --depth 1 --single-branch --branch medias https://github.com/Bivite/projet-meca.git /tmp/medias
cp -r /tmp/medias/card-assets public/
# sans médias, la fabrication échoue et Vercel garde en ligne la version précédente
test -f public/card-assets/menu/tile-dome.webp
echo "médias : $(find public/card-assets -type f | wc -l) fichiers"
