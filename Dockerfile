FROM nginx:alpine

# Copier ton site dans le dossier nginx
COPY site/ /usr/share/nginx/html/

# Exposer le port du serveur
EXPOSE 80
