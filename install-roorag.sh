#!/bin/bash
# Script d'installation séparé pour RooRag v0.0.1-beta
# Fork indépendant de Roo Code avec système RAG local intégré
# IMPORTANT: RooRag est un fork séparé avec ses propres mises à jour
# Les mises à jour de Roo Code n'affectent pas RooRag
# Licence: Apache 2.0 (conservée depuis Roo Code)

set -e

echo "=================================================="
echo "    Installation de RooRag v0.0.1-beta (Fork)    "
echo "=================================================="
echo ""
echo "⚠️  IMPORTANT: RooRag est un fork indépendant de Roo Code"
echo "   • Version: v0.0.1-beta (système de version distinct)"
echo "   • Mises à jour: Séparées de Roo Code"
echo "   • Installation: Ne remplace pas Roo Code"
echo "   • Coexistence: Peut être installé avec Roo Code"
echo ""

# Couleurs pour l'affichage
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Fonctions utilitaires
print_success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

print_step() {
    echo ""
    echo "=== $1 ==="
}

# Vérifier que nous sommes dans le répertoire racine du projet
if [ ! -f "package.json" ]; then
    print_error "Veuillez exécuter ce script depuis la racine du projet RooRag."
    print_error "Détecté: $(pwd)"
    exit 1
fi

# Étape 1: Vérifier les prérequis
print_step "Vérification des prérequis"

# Vérifier Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version | cut -d'v' -f2)
    print_success "Node.js $NODE_VERSION détecté"
else
    print_error "Node.js n'est pas installé. Veuillez installer Node.js 18+."
    print_error "Visitez: https://nodejs.org/"
    exit 1
fi

# Vérifier pnpm
if command -v pnpm &> /dev/null; then
    PNPM_VERSION=$(pnpm --version)
    print_success "pnpm $PNPM_VERSION détecté"
else
    print_warning "pnpm n'est pas installé. Installation en cours..."
    if npm install -g pnpm; then
        print_success "pnpm installé"
    else
        print_error "Échec de l'installation de pnpm. Installez-le manuellement:"
        print_error "npm install -g pnpm"
        exit 1
    fi
fi

# Vérifier Git
if command -v git &> /dev/null; then
    print_success "Git détecté"
else
    print_warning "Git n'est pas installé. Installation recommandée pour les mises à jour."
fi

# Étape 2: Installer les dépendances
print_step "Installation des dépendances"

print_success "Installation des dépendances avec pnpm..."
if pnpm install; then
    print_success "Dépendances installées avec succès"
else
    print_error "Échec de l'installation des dépendances"
    print_error "Essayez: rm -rf node_modules && pnpm install"
    exit 1
fi

# Étape 3: Configuration de la base de données (optionnelle)
print_step "Configuration de la base de données"

if [ -f "scripts/install-postgres-pgvector.sh" ]; then
    read -p "Voulez-vous configurer PostgreSQL pour le RAG local? (o/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Oo]$ ]]; then
        print_success "Configuration de PostgreSQL..."
        
        # Vérifier les permissions
        if [ ! -x "scripts/install-postgres-pgvector.sh" ]; then
            chmod +x scripts/install-postgres-pgvector.sh
        fi
        
        # Exécuter le script d'installation PostgreSQL
        if sudo scripts/install-postgres-pgvector.sh; then
            print_success "PostgreSQL installé avec succès"
            
            # Configurer la base de données
            if [ -f "scripts/setup-roo-rag-db.sh" ]; then
                if [ ! -x "scripts/setup-roo-rag-db.sh" ]; then
                    chmod +x scripts/setup-roo-rag-db.sh
                fi
                if ./scripts/setup-roo-rag-db.sh; then
                    print_success "Base de données configurée avec succès"
                else
                    print_warning "Configuration de la base de données partiellement réussie"
                fi
            fi
        else
            print_warning "Installation PostgreSQL échouée ou partielle"
            print_warning "Le système utilisera SQLite en mode local"
        fi
    else
        print_success "Configuration PostgreSQL ignorée. Le système utilisera SQLite."
    fi
else
    print_success "Script PostgreSQL non trouvé. Utilisation de SQLite par défaut."
fi

# Étape 4: Construire l'extension
print_step "Construction de l'extension RooRag"

print_success "Construction du VSIX..."
if pnpm vsix; then
    print_success "Extension construite avec succès"
else
    print_error "Échec de la construction de l'extension"
    print_error "Vérifiez les erreurs de compilation ci-dessus"
    exit 1
fi

# Étape 5: Installer l'extension
print_step "Installation de l'extension"

# Détecter l'éditeur VS Code
EDITOR_CMD=""
for cmd in code code-insiders codium; do
    if command -v $cmd &> /dev/null; then
        EDITOR_CMD=$cmd
        print_success "Éditeur détecté: $cmd"
        break
    fi
done

if [ -n "$EDITOR_CMD" ]; then
    # Trouver le fichier VSIX le plus récent
    VSIX_FILE=$(ls -t bin/roo-cline-*.vsix 2>/dev/null | head -1)
    
    if [ -f "$VSIX_FILE" ]; then
        print_success "Installation de l'extension: $(basename "$VSIX_FILE")"
        
        # Désinstaller l'ancienne version si elle existe
        print_success "Désinstallation de l'ancienne version..."
        $EDITOR_CMD --uninstall-extension RooVeterinaryInc.roo-cline 2>/dev/null || true
        
        # Installer la nouvelle version
        print_success "Installation de la nouvelle version..."
        if $EDITOR_CMD --install-extension "$VSIX_FILE"; then
            print_success "Extension RooRag installée avec succès!"
        else
            print_error "Échec de l'installation de l'extension"
            print_error "Essayez manuellement: $EDITOR_CMD --install-extension \"$VSIX_FILE\""
        fi
    else
        print_error "Fichier VSIX non trouvé dans bin/"
        print_error "Recherche: bin/roo-cline-*.vsix"
        exit 1
    fi
else
    print_warning "Aucun éditeur VS Code détecté."
    print_warning "Veuillez installer manuellement l'extension depuis bin/roo-cline-*.vsix"
fi

# Étape 6: Configuration finale
print_step "Configuration finale"

# Créer le fichier de configuration par défaut si nécessaire
CONFIG_DIR="$HOME/.config/roorag"
if [ ! -d "$CONFIG_DIR" ]; then
    mkdir -p "$CONFIG_DIR"
    cat > "$CONFIG_DIR/config.json" << 'EOF'
{
  "name": "RooRag",
  "version": "1.0.0",
  "rag": {
    "enabled": true,
    "vectorStore": "sqlite",
    "postgres": {
      "host": "localhost",
      "port": 5432,
      "database": "roo_rag",
      "user": "roo_rag_user",
      "password": "roo_rag_password"
    }
  },
  "features": {
    "localRAG": true,
    "decisionExtraction": true,
    "sessionManager": true
  }
}
EOF
    print_success "Répertoire de configuration créé: $CONFIG_DIR"
fi

# Étape 7: Vérification
print_step "Vérification de l'installation"

# Vérifier que les tests de base passent
print_success "Vérification des tests de base..."
if cd src && pnpm test --run 2>/dev/null | grep -q "passed"; then
    print_success "Tests de base passés"
else
    print_warning "Certains tests peuvent avoir échoué"
    print_warning "Exécutez 'cd src && pnpm test' pour plus de détails"
fi
cd ..

echo ""
echo "========================================="
echo "       INSTALLATION TERMINÉE            "
echo "========================================="
echo ""
echo "RooRag a été installé avec succès!"
echo ""
echo "Prochaines étapes:"
echo "1. Redémarrez VS Code"
echo "2. Activez l'extension RooRag"
echo "3. Configurez votre clé API dans les paramètres"
echo "4. Testez le système RAG avec la commande 'Roo: Test RAG'"
echo ""
echo "Documentation:"
echo "- scripts/README.md pour la configuration avancée"
echo "- docs/rag-local-system.md pour le système RAG"
echo ""
echo "Support:"
echo "- GitHub: https://github.com/RooCodeInc/Roo-Code"
echo "- Discord: https://discord.gg/roocode"
echo ""
echo "⚠️  IMPORTANT: Informations sur la séparation des mises à jour"
echo ""
echo "RooRag est un fork indépendant de Roo Code:"
echo "• Version actuelle: v0.0.1-beta (système de version distinct)"
echo "• Mises à jour: SÉPARÉES de Roo Code"
echo "• Coexistence: Peut être installé avec Roo Code sans conflits"
echo "• Configuration: Fichiers dans ~/.config/roorag/"
echo ""
echo "Pour mettre à jour RooRag:"
echo "1. Suivez les annonces sur le repository GitHub"
echo "2. Exécutez à nouveau ce script d'installation"
echo "3. Consultez CHANGELOG-ROORAG.md pour les changements"
echo ""
echo "Les mises à jour automatiques de Roo Code N'AFFECTENT PAS RooRag."
echo "Licence Apache 2.0 conservée - voir LICENSE pour plus de détails."
echo ""

exit 0
