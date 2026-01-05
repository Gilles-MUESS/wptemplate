#!/bin/bash
set -e

echo "🎨 [CUSTOM-INIT] Démarrage de la personnalisation WordPress..."

# Configuration
CUSTOM_WP_CONFIG="/tmp/wp-config-custom.php"
TARGET_WP_CONFIG="/var/www/html/wp-config.php"
LANGUAGES_SOURCE="/usr/src/wordpress/wp-content/languages"
LANGUAGES_TARGET="/var/www/html/wp-content/languages"

# ============================================
# 1. COPIER WORDPRESS SI NÉCESSAIRE
# ============================================
if [ ! -f "/var/www/html/index. php" ]; then
    echo "📦 [CUSTOM-INIT] WordPress non trouvé dans /var/www/html"
    echo "📋 [CUSTOM-INIT] Copie de WordPress depuis /usr/src/wordpress..."
    
    # Copier tous les fichiers WordPress (y compris les fichiers cachés)
    cp -rp /usr/src/wordpress/. /var/www/html/
    
    echo "✅ [CUSTOM-INIT] WordPress copié avec succès"
else
    echo "ℹ️  [CUSTOM-INIT] WordPress déjà présent dans /var/www/html"
fi

# ============================================
# 2. INSTALLER LES TRADUCTIONS FRANÇAISES
# ============================================
# echo "🇫🇷 [CUSTOM-INIT] Installation des fichiers de langue française..."

# # Créer le répertoire de destination s'il n'existe pas
# mkdir -p "$LANGUAGES_TARGET"

# # Copier les fichiers de langue depuis /usr/src/wordpress
# if [ -d "$LANGUAGES_SOURCE" ] && [ "$(ls -A $LANGUAGES_SOURCE 2>/dev/null)" ]; then
#     echo "📋 [CUSTOM-INIT] Copie des traductions depuis $LANGUAGES_SOURCE..."
#     cp -rp "$LANGUAGES_SOURCE"/* "$LANGUAGES_TARGET/" 2>/dev/null || true
#     echo "✅ [CUSTOM-INIT] Traductions françaises installées"
#     ls -la "$LANGUAGES_TARGET" | grep -E "\.(po|mo)$" || echo "Fichiers de traduction copiés"
# else
#     echo "⚠️  [CUSTOM-INIT] Aucun fichier de langue trouvé dans $LANGUAGES_SOURCE"
# fi

# ============================================
# 3. COPIER LE WP-CONFIG PERSONNALISÉ
# ============================================
if [ -f "$CUSTOM_WP_CONFIG" ]; then
    # Si wp-config.php n'existe pas encore OU s'il est généré automatiquement
    if [ ! -f "$TARGET_WP_CONFIG" ] || !  grep -q "wp-config-custom" "$TARGET_WP_CONFIG" 2>/dev/null; then
        echo "✅ [CUSTOM-INIT] Fichier wp-config personnalisé trouvé"
        echo "📋 [CUSTOM-INIT] Installation du wp-config. php personnalisé..."
        cp "$CUSTOM_WP_CONFIG" "$TARGET_WP_CONFIG"
        echo "✅ [CUSTOM-INIT] wp-config.php personnalisé installé avec succès !"
    else
        echo "ℹ️  [CUSTOM-INIT] wp-config.php personnalisé déjà installé"
    fi
else
    echo "ℹ️  [CUSTOM-INIT] Aucun wp-config personnalisé trouvé dans $CUSTOM_WP_CONFIG"
    echo "📝 [CUSTOM-INIT] WordPress utilisera le wp-config généré automatiquement"
fi

# ============================================
# 4. CONFIGURER LES PERMISSIONS
# ============================================
echo "🔒 [CUSTOM-INIT] Configuration des permissions..."
chown -R www-data: www-data /var/www/html
find /var/www/html -type d -exec chmod 755 {} \;
find /var/www/html -type f -exec chmod 644 {} \;

# Permissions spéciales pour wp-config.php
if [ -f "$TARGET_WP_CONFIG" ]; then
    chmod 640 "$TARGET_WP_CONFIG"
fi

echo "✅ [CUSTOM-INIT] Permissions configurées"

# ============================================
# 5. AFFICHER UN RÉSUMÉ
# ============================================
echo ""
echo "📊 [CUSTOM-INIT] Résumé de l'installation:"
echo "  • WordPress:  $([ -f /var/www/html/index.php ] && echo '✅ Installé' || echo '❌ Non installé')"
echo "  • Traductions: $([ -d $LANGUAGES_TARGET ] && [ "$(ls -A $LANGUAGES_TARGET 2>/dev/null)" ] && echo '✅ Installées' || echo '❌ Non installées')"
echo "  • wp-config personnalisé: $([ -f $TARGET_WP_CONFIG ] && grep -q "CUSTOM" $TARGET_WP_CONFIG 2>/dev/null && echo '✅ Installé' || echo '📝 Auto-généré')"
echo ""
echo "🎉 [CUSTOM-INIT] Personnalisation terminée avec succès !"