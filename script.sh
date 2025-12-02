#!/bin/bash

IMAGE_NAME="mon_projet"
CONTAINER_NAME="mon_projet_container"

# 1. Création automatique du Dockerfile
echo "🔧 Création du Dockerfile..."

cat <<EOF > Dockerfile
FROM nginx:alpine

# Copier ton site dans le dossier nginx
COPY site/ /usr/share/nginx/html/

# Exposer le port du serveur
EXPOSE 80
EOF

echo "✔ Dockerfile créé."

# 2. Build de l'image Docker
echo "🐳 Build de l'image Docker..."
docker build -t $IMAGE_NAME .

if [ $? -ne 0 ]; then
    echo "❌ Build échoué."
    exit 1
fi

echo "✔ Image construite."

# 3. Stop & remove ancien conteneur si existant
docker rm -f $CONTAINER_NAME 2>/dev/null

# 4. Démarrage du conteneur
echo "🚀 Lancement du serveur web..."
docker run -d --name $CONTAINER_NAME -p 8081:80 $IMAGE_NAME

if [ $? -ne 0 ]; then
    echo "❌ Impossible de démarrer le conteneur."
    exit 1
fi

echo "✔ Serveur lancé !"

# 5. Ouvrir automatiquement le navigateur
URL="http://localhost:8080"

echo "🌐 Ouverture du site dans le navigateur : $URL"

# Linux GNOME/KDE
if command -v xdg-open > /dev/null; then
    xdg-open $URL

# macOS
elif command -v open > /dev/null; then
    open $URL

# Windows WSL
elif grep -q Microsoft /proc/version; then
    cmd.exe /c start $URL
fi

echo "🎉 Ton site est maintenant accessible sur : $URL"

