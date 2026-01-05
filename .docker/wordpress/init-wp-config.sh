#!/bin/bash

# Configuration
CUSTOM_WP_CONFIG="/tmp/wp-config-custom.php"
TARGET_WP_CONFIG="/var/www/html/wp-config.php"
LANGUAGES_SOURCE="/usr/src/wordpress/wp-content/languages"
LANGUAGES_TARGET="/var/www/html/wp-content/languages"

echo "🚀 Initialisation du wp-config.php personnalisé..."

# Vérifier si le fichier personnalisé existe
if [ -f "$CUSTOM_WP_CONFIG" ]; then
    echo "✅ Fichier wp-config personnalisé trouvé"
    
    # Sauvegarder l'ancien wp-config.php s'il existe
    # if [ -f "$TARGET_WP_CONFIG" ]; then
    #     BACKUP_FILE="${TARGET_WP_CONFIG}.backup.$(date +%Y%m%d_%H%M%S)"
    #     echo "📦 Sauvegarde de l'ancien wp-config.php vers : $BACKUP_FILE"
    #     cp "$TARGET_WP_CONFIG" "$BACKUP_FILE"
    # fi
    
    # Copier le nouveau wp-config.php
    echo "📋 Copie du nouveau wp-config.php..."
    cp "$CUSTOM_WP_CONFIG" "$TARGET_WP_CONFIG"
    
    # Définir les bonnes permissions
    chown www-data:www-data "$TARGET_WP_CONFIG"
    chmod 644 "$TARGET_WP_CONFIG"
    
    echo "✅ wp-config.php remplacé avec succès !"
else
    echo "⚠️  Aucun wp-config personnalisé trouvé dans $CUSTOM_WP_CONFIG"
    echo "📝 Le wp-config.php par défaut de WordPress sera utilisé"
fi

# Copier les fichiers de langue française
echo "🇫🇷 Installation des fichiers de langue française..."
if [ -d "$LANGUAGES_SOURCE" ]; then
    # Créer le répertoire de destination s'il n'existe pas
    mkdir -p "$LANGUAGES_TARGET"
    
    # Copier tous les fichiers de langue
    cp -r "$LANGUAGES_SOURCE"/* "$LANGUAGES_TARGET"/ 2>/dev/null || true
    
    # Définir les bonnes permissions
    chown -R www-data:www-data "$LANGUAGES_TARGET"
    chmod -R 755 "$LANGUAGES_TARGET"
    
    echo "✅ Fichiers de langue française installés dans $LANGUAGES_TARGET"
    ls -la "$LANGUAGES_TARGET" | grep -E "\.(po|mo)$"
else
    echo "⚠️  Répertoire source des langues non trouvé : $LANGUAGES_SOURCE"
fi

echo "🎯 Démarrage de WordPress..."

# Exécuter la commande originale (apache2-foreground)
exec "$@"