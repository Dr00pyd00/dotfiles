# NeoVim Setup

Ma configuration personnelle de Neovim, modulaire et versionnée.

## Mes raccourcis

Trou de mémoire ? `:verbose nmap <Space>` liste tous les raccourcis qui commencent
par Espace. Fiche vim générale : [Tuto.md](Tuto.md).

### Chercher (Telescope)

| Raccourci | Action |
|-----------|--------|
| `Espace ff` | Chercher un fichier par son nom |
| `Espace fg` | Chercher un texte dans tous les fichiers du projet (ripgrep) |
| `Espace fb` | Revenir à un fichier déjà ouvert |

Dans la fenêtre : `Ctrl+n` / `Ctrl+p` pour monter et descendre, `Entrée` pour ouvrir,
`Ctrl+v` en split vertical, `Ctrl+x` en split horizontal, `Ctrl+c` pour fermer.

### Explorateur de fichiers (Neo-tree)

`Espace e` l'ouvre et le ferme. Ensuite, **dans l'explorateur** :

| Touche | Action |
|--------|--------|
| `?` | **Aide : affiche toutes les touches** (la seule à retenir) |
| `H` | Afficher / masquer les fichiers cachés (`.env`, `.gitignore`, fichiers ignorés par git) |
| `Entrée` | Ouvrir le fichier ou le dossier |
| `s` / `S` | Ouvrir en split vertical / horizontal |
| `P` | Aperçu sans ouvrir |
| `a` | Créer un fichier (finir par `/` pour un dossier) |
| `r` | Renommer |
| `d` | Supprimer |
| `y` / `x` / `p` | Copier / couper / coller |
| `/` | Filtrer par nom |
| `z` | Replier tous les dossiers |
| `R` | Rafraîchir |
| `q` | Fermer |

### Naviguer dans le code (LSP)

Placer le curseur sur un nom (fonction, variable...), puis :

| Raccourci | Action |
|-----------|--------|
| `gd` | Aller là où c'est **défini** |
| `gs` | Pareil, dans un split vertical |
| `gD` | Aller à la déclaration (utile en C : le prototype dans le `.h`) |
| `grr` | Lister tous les endroits où c'est **utilisé** |
| `K` | Afficher la doc et le type. **`K` une 2e fois : entrer dans la fenêtre** (`j` / `k` pour défiler, `q` pour fermer) |
| `Ctrl+s` | En mode insertion, entre les parenthèses d'un appel : afficher les paramètres attendus |
| `grn` | Renommer partout dans le projet |
| `gra` | Corrections proposées (ex. ajouter un import) |
| `gO` | Lister les fonctions et symboles du fichier |
| `Ctrl+o` / `Ctrl+i` | Revenir en arrière / en avant après un saut |

`grr` ouvre une liste en bas : `Entrée` pour aller à un résultat, `:cclose` pour la
fermer.

### Erreurs

| Raccourci | Action |
|-----------|--------|
| `]d` / `[d` | Erreur suivante / précédente |
| `Espace E` | Lire le message complet de la ligne |

### Complétion

Le menu s'ouvre tout seul en Python, JavaScript et TypeScript. Ailleurs (C, C++,
CSS...) c'est volontairement manuel.

| Raccourci | Action |
|-----------|--------|
| `Ctrl+Space` | Ouvrir le menu |
| `Tab` / `Shift+Tab` | Suggestion suivante / précédente |
| `Entrée` | Valider la suggestion choisie avec `Tab` (sinon, retour à la ligne) |
| `Ctrl+f` / `Ctrl+b` | Faire défiler la doc vers le bas / le haut (dans tmux : `Ctrl+b` deux fois) |
| `Ctrl+e` | Fermer le menu |
| `Espace C` | Activer / désactiver l'ouverture auto pour ce type de fichier, jusqu'à la fermeture de Neovim |

### Divers

| Raccourci | Action |
|-----------|--------|
| `Espace t` | Terminal en bas (`i` pour écrire, `Ctrl+\` puis `Ctrl+n` pour en sortir) |
| `gcc` / `gc` | Commenter la ligne / la sélection |
| `Espace 0` | Activer / désactiver le surlignage de la ligne |
| `Espace xe` | Entourer avec une abréviation Emmet (HTML / CSS) |

## Stack

- **Neovim** 0.12
- **lazy.nvim** : gestionnaire de plugins (versions figées dans `lazy-lock.json`)
- **Tokyonight (night)** : thème par défaut, d'autres sont installés (`:colorscheme`)
- **Telescope** : recherche de fichiers et de texte
- **Neo-tree** : explorateur de fichiers
- **Treesitter** : coloration et repli du code
- **Mason + nvim-lspconfig** : serveurs LSP
- **nvim-cmp** : autocomplétion
- **gitsigns** : modifications git dans la marge
- **nvim-emmet** : abréviations HTML
- **vim-be-good** : entraînement aux mouvements vim

### Serveurs LSP

| Langage | Serveur |
|---------|---------|
| Python | `basedpyright` |
| C / C++ | `clangd` |
| JavaScript / TypeScript | `ts_ls` |
| CSS | `cssls` |
| HTML / CSS / JSX | `emmet_language_server` |

Mason les installe automatiquement au premier lancement.

## Installation

Cette config fait partie de mes dotfiles, le script installe Neovim, Node,
tree-sitter CLI, les liens symboliques et les plugins :

```bash
git clone https://github.com/Dr00pyd00/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

Pour lier seulement la config Neovim :

```bash
ln -s ~/dotfiles/nvim ~/.config/nvim
```

`Espace fg` a besoin de **ripgrep**. Le script l'installe, sinon à la main :

```bash
sudo apt install ripgrep
```

## Structure

```
nvim/
├── init.lua                  ← point d'entrée
├── lazy-lock.json            ← versions exactes des plugins
├── Tuto.md                   ← fiche de commandes
├── lsp/
│   └── basedpyright.lua      ← config LSP Python
└── lua/
    ├── core/
    │   ├── options.lua       ← options vim
    │   ├── keymaps.lua       ← raccourcis généraux
    │   └── lazy.lua          ← bootstrap lazy.nvim
    └── plugins/              ← un fichier par plugin
        ├── cmp.lua
        ├── colorschemes.lua
        ├── emmet.lua
        ├── gitsigns.lua
        ├── lsp.lua
        ├── neo-tree.lua
        ├── telescope.lua
        ├── treesitter.lua
        └── vim-be-good.lua
```

## Mettre à jour les plugins

1. `:Lazy update`, puis vérifier que tout marche.
2. Si oui, committer `lazy-lock.json`.
3. Sinon, `git restore lazy-lock.json` puis `:Lazy restore` pour revenir en arrière.

## Tester un changement sans casser la config

`~/.config/nvim` pointe vers ce repo : changer de branche modifie donc la config
active. Pour tester à côté, avec des plugins séparés :

```bash
cd ~/dotfiles
git worktree add -b nvim-test ~/dotfiles-test
ln -s ~/dotfiles-test/nvim ~/.config/nvim-test
NVIM_APPNAME=nvim-test nvim
```

## Revenir à la V1

La V1 est la config d'avant le nettoyage : Telescope 0.1.8, 13 thèmes et l'ancien
`Espace C`. Le commit `d026057` la contient, avec les versions exactes de ses plugins.

```bash
cd ~/dotfiles
git restore --source=d026057 -- nvim/lua nvim/lazy-lock.json
nvim --headless +qa        # reinstalle les themes supprimes
git restore --source=d026057 -- nvim/lazy-lock.json
nvim "+Lazy! restore"
```

Le lockfile est restauré deux fois exprès : lazy.nvim le réécrit quand il installe
les plugins manquants.

Relancer ensuite Neovim. Si la V1 convient, committer ; sinon, pour repasser à la
version actuelle :

```bash
cd ~/dotfiles
git restore nvim/lua nvim/lazy-lock.json
nvim "+Lazy! restore" "+Lazy! clean"
```

Attention : ces commandes écrasent les modifications non committées de `nvim/lua`.
