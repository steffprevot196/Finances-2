#!/usr/bin/env bash
# Régénère tailwind.css (la feuille de style Tailwind du projet). À relancer chaque fois qu'on AJOUTE ou MODIFIE une
# classe Tailwind dans index.html ou dans un app*.js (sinon le nouveau style n'apparaît pas).
#
#   tools/build-css.sh
#
# Utilise `npx` si Node est installé ; sinon télécharge l'exécutable autonome officiel de Tailwind (sans Node).
# La version est FIGÉE à 3.4.17 : c'est celle qui a été vérifiée (couverture des classes + rendu identique).
# ⚠ Écrire les classes EN ENTIER dans le code (« text-amber-400 »), jamais assemblées (« text-${couleur}-400 ») :
# le générateur lit le texte des fichiers et ne peut pas deviner une classe construite à l'exécution.
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION="3.4.17"
ARGS=(-c tools/tailwind/tailwind.config.js -i tools/tailwind/input.css -o tailwind.css --minify)

if command -v npx >/dev/null 2>&1; then
  npx --yes "tailwindcss@${VERSION}" "${ARGS[@]}"
else
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64)  BIN=tailwindcss-linux-x64 ;;
    Linux-aarch64) BIN=tailwindcss-linux-arm64 ;;
    Darwin-arm64)  BIN=tailwindcss-macos-arm64 ;;
    Darwin-x86_64) BIN=tailwindcss-macos-x64 ;;
    *) echo "Plateforme non gérée : installez Node (npx) ou téléchargez Tailwind ${VERSION} à la main." >&2; exit 1 ;;
  esac
  CLI="tools/tailwind/${BIN}"
  if [ ! -x "$CLI" ]; then
    echo "Téléchargement de Tailwind ${VERSION} (${BIN})…"
    curl -fsSL -o "$CLI" "https://github.com/tailwindlabs/tailwindcss/releases/download/v${VERSION}/${BIN}"
    chmod +x "$CLI"
  fi
  "$CLI" "${ARGS[@]}"
fi
echo "OK : tailwind.css régénéré ($(wc -c < tailwind.css) octets). Relancez les tests : tests/e2e/run_tests.sh"
