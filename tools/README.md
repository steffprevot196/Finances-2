# tools/ — génération de la feuille de style Tailwind

`tailwind.css` (à la racine) est **générée** : ne pas la modifier à la main. Elle remplace l'ancien script « Play CDN » de
Tailwind, qui bloquait l'affichage et recompilait les styles dans le navigateur à chaque modification de la page.

## Quand la régénérer
**Chaque fois que vous AJOUTEZ ou MODIFIEZ une classe Tailwind** dans `index.html` ou dans un `app*.js`
(`bg-rose-500`, `md:w-1/2`, `text-[13px]`…). Sans cela, la nouvelle classe n'a aucun style, **sans erreur**.

```bash
tools/build-css.sh        # utilise npx si Node est installé, sinon télécharge l'exécutable officiel (sans Node)
```
Puis `tests/e2e/run_tests.sh` : `test_styles_and_fonts.py` échoue si une classe du DOM n'a aucune règle CSS.

## Règles d'écriture
* **Écrire les classes en entier** : `text-amber-400`, jamais `text-${couleur}-400`. Le générateur lit le texte des fichiers et
  ne peut pas deviner une classe assemblée à l'exécution (`test_static.py` le vérifie).
* Une classe qui n'est PAS du Tailwind et sert seulement de repère (`.filter-btn`…) est normale : si le test la signale, l'ajouter
  à `NON_STYLED_CLASSES` dans `tests/e2e/test_styles_and_fonts.py`.

## Contenu
* `tailwind/tailwind.config.js` — configuration (mode sombre par classe, couleurs personnalisées), reprise de l'ancien
  `tailwind-config.js`. `content` : `index.html` et `app*.js`.
* `tailwind/input.css` — les trois directives Tailwind.
* `build-css.sh` — compilation. Version **figée à 3.4.17** (celle qui a été vérifiée : couverture des classes et rendu identique).
* `tailwind/tailwindcss-*` — exécutable autonome, téléchargé au besoin (pas à versionner : il pèse ~43 Mo).
