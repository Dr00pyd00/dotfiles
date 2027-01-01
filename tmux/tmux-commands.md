# Commandes tmux

`Ctrl+b` est le **préfixe** : on l'appuie, on le **relâche**, puis on tape la touche.
Noté `C-b` ci-dessous.

- **Partie 1** : marche sur n'importe quelle machine. À apprendre en priorité.
- **Partie 2** : mes ajouts, seulement avec mon `tmux.conf`.

Trou de mémoire ? **`C-b ?`** liste tous les raccourcis (`q` pour quitter).

---

# 1. Vanilla (partout)

## Les 10 à savoir par cœur

| Touche | Action |
|--------|--------|
| `C-b %` | Split côte à côte |
| `C-b "` | Split haut / bas |
| `C-b` + flèches | Changer de panneau |
| `C-b z` | Zoomer le panneau (refaire pour revenir) |
| `C-b x` | Fermer le panneau (confirmer avec `y`) |
| `C-b c` | Nouvelle fenêtre |
| `C-b n` / `C-b p` | Fenêtre suivante / précédente |
| `C-b d` | Se détacher : tout continue de tourner |
| `C-b [` | Remonter dans l'historique (`q` pour sortir) |
| `C-b ?` | Aide |

Session > fenêtres (les onglets) > panneaux (les splits).

## Sessions (dans le terminal)

| Commande | Action |
|----------|--------|
| `tmux` | Nouvelle session |
| `tmux new -s nom` | Nouvelle session avec un nom |
| `tmux ls` | Lister les sessions |
| `tmux a` | Se rattacher à la dernière |
| `tmux a -t nom` | Se rattacher à une session précise |
| `tmux kill-session -t nom` | Fermer une session |
| `tmux kill-server` | Tout fermer (toutes les sessions !) |

L'intérêt en SSH : lancer un long travail dans `tmux`, `C-b d`, se déconnecter, puis
revenir plus tard avec `tmux a`.

## Sessions (dans tmux)

| Touche | Action |
|--------|--------|
| `C-b s` | Choisir une session dans une liste |
| `C-b $` | Renommer la session |
| `C-b (` / `C-b )` | Session précédente / suivante |

## Fenêtres

| Touche | Action |
|--------|--------|
| `C-b 0` à `9` | Aller à la fenêtre n° (numérotées depuis 0 par défaut) |
| `C-b l` | Revenir à la dernière fenêtre utilisée |
| `C-b w` | Choisir dans une liste |
| `C-b ,` | Renommer |
| `C-b &` | Fermer (confirmer avec `y`) |

## Panneaux

| Touche | Action |
|--------|--------|
| `C-b o` | Panneau suivant |
| `C-b ;` | Dernier panneau utilisé |
| `C-b q` | Afficher les numéros (taper le numéro pour y aller) |
| `C-b Ctrl+flèches` | Redimensionner |
| `C-b Espace` | Changer de disposition |
| `C-b {` / `C-b }` | Échanger avec le panneau d'avant / d'après |
| `C-b !` | Sortir le panneau dans sa propre fenêtre |

## Copier / coller

Sans config, le mode copie utilise les touches d'Emacs :

| Touche | Action |
|--------|--------|
| `C-b [` | Entrer en mode copie |
| `Ctrl+Espace` | Commencer la sélection |
| `Alt+w` | Copier et sortir |
| `q` | Sortir |
| `C-b ]` | Coller |

Pour avoir les touches de vim ailleurs, sans rien installer :
`C-b :` puis `setw -g mode-keys vi`. Ensuite `Espace` sélectionne et `Entrée` copie.

## Ligne de commande tmux

`C-b :` ouvre une ligne de commande, comme `:` dans vim. Exemples :

| Commande | Action |
|----------|--------|
| `set -g mouse on` | Activer la souris (jusqu'à la fermeture de tmux) |
| `source-file ~/.tmux.conf` | Recharger la config |

---

# 2. Mes raccourcis (`tmux.conf`)

| Ma touche | Action | En vanilla |
|-----------|--------|------------|
| `C-b \|` | Split côte à côte, même dossier | `C-b %` |
| `C-b -` | Split haut / bas, même dossier | `C-b "` |
| `Alt+h/j/k/l` | Changer de panneau, sans préfixe | `C-b` + flèches |
| `C-b r` | Recharger la config | `C-b :` puis `source-file ~/.tmux.conf` |
| `v` (mode copie) | Commencer la sélection | `Ctrl+Espace` |
| `y` (mode copie) | Copier vers le presse-papier système | `Alt+w` (presse-papier système selon le terminal) |

Mes réglages :

- Souris activée : cliquer, défiler, redimensionner.
- Fenêtres et panneaux numérotés à partir de **1** au lieu de 0.
- Mode copie avec les touches de vim (`h j k l`, `/` pour chercher, `n` pour le suivant).
- Historique de 50 000 lignes au lieu de 2 000.

**Attention** : ma config remplace deux touches d'origine. Ailleurs, `C-b -` supprime le
dernier texte copié et `C-b r` rafraîchit l'écran.

---

S'entraîner sans ma config, dans un tmux séparé :

```bash
tmux -L test -f /dev/null
```

À lancer hors de tmux. Pour le fermer : `tmux -L test kill-server`.
