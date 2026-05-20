#!/bin/sh
# Wrapper pour Pathological Flatpak

# Chemin vers les données de l'utilisateur dans la sandbox
SCORES_DIR="${XDG_DATA_HOME}/pathological"
SCORES_FILE="${SCORES_DIR}/pathological_scores"

# Créer le dossier si nécessaire
if [ ! -d "$SCORES_DIR" ]; then
    mkdir -p "$SCORES_DIR"
fi

# Copier le fichier de scores initial s'il n'existe pas
if [ ! -f "$SCORES_FILE" ]; then
    cp /app/share/pathological/pathological_scores "$SCORES_FILE"
    chmod 644 "$SCORES_FILE"
fi

# Se déplacer dans le dossier du jeu pour que les chemins relatifs fonctionnent
cd /app/share/pathological

# Lancer le jeu avec le chemin du fichier de scores
# On passe tous les arguments reçus ($@)
exec python3 /app/share/pathological/pathological.py "$@" "$SCORES_FILE"
