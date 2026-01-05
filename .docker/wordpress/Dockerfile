FROM wordpress:latest

# Installer les outils nécessaires
RUN apt-get update && \
	apt-get install -y wget unzip less curl && \
	apt-get clean && \
	rm -rf /var/lib/apt/lists/*

# Installer WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	chmod +x wp-cli.phar && \
	mv wp-cli.phar /usr/local/bin/wp

# Télécharger et installer la langue française dans /usr/src/wordpress
# Ces fichiers seront copiés vers /var/www/html par custom-init.sh
RUN echo "Téléchargement du fichier de langue..." && \
	wget -v -O /tmp/fr_FR.zip "https://downloads.wordpress.org/translation/core/6.8/fr_FR.zip"
RUN echo "Vérification du fichier téléchargé..." && \
	ls -la /tmp/fr_FR.zip && \
	file /tmp/fr_FR.zip
RUN echo "Test de l'intégrité du zip..." && \
	unzip -t /tmp/fr_FR.zip
RUN echo "Extraction du fichier..." && \
	unzip -o -q /tmp/fr_FR.zip -d /usr/src/wordpress/wp-content/languages/
RUN echo "Nettoyage..." && \
	rm /tmp/fr_FR.zip
RUN echo "✅ Fichiers de langue extraits:" && \
	ls -la /usr/src/wordpress/wp-content/languages/

# Set the working directory
WORKDIR /var/www/html

# Créer le répertoire pour les hooks d'initialisation
RUN mkdir -p /docker-entrypoint-init.d

# Copier le script de personnalisation
# Ce script sera exécuté automatiquement au démarrage par l'entrypoint WordPress
COPY ./custom-init.sh /docker-entrypoint-init.d/99-custom-init.sh
RUN chmod +x /docker-entrypoint-init.d/99-custom-init.sh

# Expose port 80
EXPOSE 80

# L'entrypoint et CMD par défaut de l'image WordPress sont conservés
# Ils exécuteront automatiquement le script custom-init.sh