// Configuration Tailwind du projet. Reprise À L'IDENTIQUE de l'ancien tailwind-config.js (mode sombre par classe,
// couleurs personnalisées). Les chemins `content` sont relatifs à la RACINE du projet : lancer la compilation depuis là
// (voir tools/build-css.sh).
module.exports = {
    darkMode: 'class',
    content: ['./index.html', './app*.js'],
    theme: {
        extend: {
            colors: {
                darkBg:       '#0b0f19',
                cardBg:       '#111827',
                cardBorder:   '#1f2937',
                accentGreen:  '#10b981',
                accentBlue:   '#3b82f6',
                accentPurple: '#8b5cf6',
                accentAmber:  '#f59e0b',
                accentRed:    '#ef4444'
            }
        }
    }
};
