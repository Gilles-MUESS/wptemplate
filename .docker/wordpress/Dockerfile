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

# Télécharger et installer la langue française
RUN echo "Téléchargement du fichier de langue..." && \
	wget -v -O /tmp/fr_FR.zip "https://downloads.wordpress.org/translation/core/6.8/fr_FR.zip" && \
	echo "Vérification du fichier téléchargé..." && \
	ls -la /tmp/fr_FR.zip && \
	file /tmp/fr_FR.zip && \
	echo "Test de l'intégrité du zip..." && \
	unzip -t /tmp/fr_FR.zip && \
	echo "Extraction du fichier..." && \
	unzip -v /tmp/fr_FR.zip -d /usr/src/wordpress/wp-content/languages/ && \
	echo "Nettoyage..." && \
	rm /tmp/fr_FR.zip && \
	echo "Vérification des fichiers extraits..." && \
	ls -la /usr/src/wordpress/wp-content/languages/

# Set the working directory
WORKDIR /var/www/html

# Copy the initialization script
COPY ./init-wp-config.sh /usr/local/bin/init-wp-config.sh
RUN chmod +x /usr/local/bin/init-wp-config.sh

# Copy custom configuration files if needed
# COPY ./your-custom-config.php ./wp-config.php

# Expose port 80
EXPOSE 80

# Use custom entrypoint to replace wp-config.php before starting Apache
ENTRYPOINT ["/usr/local/bin/init-wp-config.sh"]
CMD ["apache2-foreground"]