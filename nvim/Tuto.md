# Neovim — Fiche de commandes

## Modes

| Touche | Action |
|--------|--------|
| `i` | Passer en mode insertion (avant le curseur) |
| `a` | Passer en mode insertion (après le curseur) |
| `o` | Nouvelle ligne en dessous + mode insertion |
| `O` | Nouvelle ligne au dessus + mode insertion |
| `Escape` | Retour en mode normal |
| `v` | Mode visuel (sélection caractère) |
| `V` | Mode visuel ligne |
| `:` | Mode commande |

---

## Navigation (mode normal)

| Touche | Action |
|--------|--------|
| `h j k l` | Gauche / Bas / Haut / Droite |
| `gg` | Aller au début du fichier |
| `G` | Aller à la fin du fichier |
| `{numéro}G` | Aller à la ligne numéro (ex: `42G`) |
| `w` | Mot suivant |
| `b` | Mot précédent |
| `0` | Début de la ligne |
| `$` | Fin de la ligne |
| `Ctrl+d` | Descendre d'une demi-page |
| `Ctrl+u` | Monter d'une demi-page |

---

## Édition (mode normal)

| Touche | Action |
|--------|--------|
| `dd` | Supprimer la ligne |
| `yy` | Copier la ligne |
| `p` | Coller en dessous |
| `P` | Coller au dessus |
| `u` | Annuler (undo) |
| `Ctrl+r` | Rétablir (redo) |
| `ciw` | Supprimer le mot sous le curseur + insertion |
| `cc` | Supprimer la ligne + insertion |
| `ggVGd` | Sélectionner tout + supprimer |
| `>` | Indenter la sélection |
| `<` | Désindenter la sélection |
| `gcc` | Commenter / décommenter la ligne |
| `gc` | Commenter / décommenter la sélection |

---

## Fichiers et buffers

| Commande | Action |
|----------|--------|
| `:w` | Sauvegarder |
| `:q` | Quitter |
| `:wq` | Sauvegarder et quitter |
| `:qa!` | Quitter tout sans sauvegarder |
| `:e chemin/fichier` | Ouvrir un fichier |
| `:ls` | Lister les buffers ouverts |
| `:bn` | Buffer suivant |
| `:bp` | Buffer précédent |

---

## Splits (fenêtres)

| Commande / Touche | Action |
|-------------------|--------|
| `:vsp` | Split vertical |
| `:sp` | Split horizontal |
| `Ctrl+w h/j/k/l` | Naviguer entre les splits |
| `Ctrl+w q` | Fermer le split actif |

---

## Raccourcis perso (`lua/core/keymaps.lua`)

| Raccourci | Action |
|-----------|--------|
| `Espace t` | Ouvrir un terminal en bas (`i` pour écrire, `Ctrl+\` puis `Ctrl+n` pour en sortir) |
| `Espace E` | Afficher l'erreur de la ligne |
| `Espace C` | Activer / désactiver la complétion auto pour le type de fichier courant |
| `Espace 0` | Activer / désactiver le surlignage de la ligne |
| `Espace xe` | Entourer avec une abréviation Emmet (HTML / CSS) |

---

## Recherche

| Commande | Action |
|----------|--------|
| `/mot` | Chercher "mot" vers le bas |
| `?mot` | Chercher "mot" vers le haut |
| `n` | Occurrence suivante |
| `N` | Occurrence précédente |
| `:%s/ancien/nouveau/g` | Remplacer dans tout le fichier |

---

## Lazy.nvim (gestionnaire de plugins)

| Commande | Action |
|----------|--------|
| `:Lazy` | Ouvrir l'interface Lazy |
| `:Lazy sync` | Installer / mettre à jour / nettoyer |
| `:Lazy update` | Mettre à jour les plugins |
| `:Lazy clean` | Supprimer les plugins inutilisés |
| `:Lazy restore` | Revenir aux versions de `lazy-lock.json` |
| `q` | Fermer l'interface Lazy |

---

## Telescope (recherche)

| Raccourci | Action |
|-----------|--------|
| `Espace ff` | Chercher un fichier par nom |
| `Espace fg` | Chercher dans le contenu des fichiers |
| `Espace fb` | Lister les buffers ouverts |

**Dans la fenêtre Telescope :**

| Touche | Action |
|--------|--------|
| Taper du texte | Filtrer les résultats |
| `Entrée` | Ouvrir le fichier |
| `Ctrl+v` | Ouvrir dans un split vertical |
| `Ctrl+x` | Ouvrir dans un split horizontal |
| `Ctrl+n` / `Ctrl+p` | Résultat suivant / précédent |
| `Ctrl+c` | Fermer Telescope |
| `Escape` | Mode normal, une 2e fois pour fermer |

---

## Neo-tree (explorateur de fichiers)

| Raccourci | Action |
|-----------|--------|
| `Espace e` | Ouvrir / fermer l'explorateur |

**Dans Neo-tree :**

| Touche | Action |
|--------|--------|
| `h j k l` | Naviguer |
| `Entrée` | Ouvrir le fichier |
| `s` | Ouvrir dans un split vertical |
| `S` | Ouvrir dans un split horizontal |
| `a` | Créer un fichier |
| `d` | Supprimer |
| `r` | Renommer |
| `H` | Afficher / masquer les fichiers cachés |
| `?` | Afficher l'aide |
| `q` | Fermer Neo-tree |

---

## LSP (Language Server Protocol)

| Raccourci / Commande | Action |
|----------------------|--------|
| `gd` | Aller à la définition |
| `gD` | Aller à la déclaration |
| `gs` | Définition dans un split vertical |
| `grr` | Voir les références |
| `grn` | Renommer partout |
| `gra` | Actions de code (corrections proposées) |
| `gO` | Lister les fonctions et symboles du fichier |
| `K` | Afficher la documentation (`K` une 2e fois : entrer dans la fenêtre, `q` pour fermer) |
| `Ctrl+s` | En mode insertion, dans un appel de fonction : afficher les paramètres attendus |
| `Ctrl+Space` | Forcer l'autocomplétion |
| `:checkhealth lsp` | Vérifier l'état du LSP |
| `:Mason` | Ouvrir le gestionnaire de serveurs LSP |

**Menu d'autocomplétion (nvim-cmp) :**

Il s'ouvre tout seul en Python, JavaScript et TypeScript. Ailleurs (C, C++, CSS...),
c'est `Ctrl+Space`, ou `Espace C` pour l'activer.

| Touche | Action |
|--------|--------|
| `Tab` | Élément suivant |
| `Shift+Tab` | Élément précédent |
| `Entrée` | Valider la suggestion choisie avec `Tab` (sinon, retour à la ligne) |
| `Ctrl+d` / `Ctrl+u` | Faire défiler la doc vers le bas / le haut (sans doc affichée, `Ctrl+u` efface le texte tapé sur la ligne) |
| `Ctrl+e` | Fermer le menu |
| `Ctrl+Space` | Ouvrir le menu |

---

## Diagnostics LSP

| Lettre | Signification |
|--------|---------------|
| `E` | Error — erreur sérieuse |
| `W` | Warning — avertissement |
| `H` | Hint — suggestion mineure |
| `I` | Info — information |

| Raccourci | Action |
|-----------|--------|
| `]d` / `[d` | Erreur suivante / précédente |
| `Espace E` | Lire le message complet |

---

## Structure de la config

```
~/.config/nvim/
├── init.lua                  ← point d'entrée
├── lazy-lock.json            ← versions exactes des plugins
├── lsp/
│   └── basedpyright.lua      ← config serveur LSP Python
└── lua/
    ├── core/
    │   ├── options.lua       ← options vim
    │   ├── keymaps.lua       ← raccourcis généraux
    │   └── lazy.lua          ← bootstrap lazy.nvim
    └── plugins/
        ├── cmp.lua           ← autocomplétion
        ├── colorschemes.lua  ← thèmes
        ├── emmet.lua         ← abréviations HTML
        ├── gitsigns.lua      ← modifications git dans la marge
        ├── lsp.lua           ← Mason + serveurs LSP
        ├── neo-tree.lua      ← explorateur de fichiers
        ├── telescope.lua     ← recherche de fichiers
        ├── treesitter.lua    ← coloration du code
        └── vim-be-good.lua   ← entraînement vim
```

**Pour ajouter un plugin :**
1. Créer un fichier dans `lua/plugins/nom-du-plugin.lua`
2. Coller le bloc `return { ... }` depuis la page GitHub du plugin
3. Relancer Neovim → lazy installe automatiquement
4. Committer `lazy-lock.json` avec le nouveau fichier
