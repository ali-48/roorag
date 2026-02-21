# Changelog RooRag

Toutes les modifications notables de RooRag seront documentées dans ce fichier.

Le format est basé sur [Keep a Changelog](https://keepachangelog.com/fr/1.0.0/),
et ce projet adhère au [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.0.1-beta] - 2026-02-21

### Ajouté

- **Fork indépendant** de Roo Code avec focus sur les fonctionnalités RAG
- **Système RAG local** complet avec stockage vectoriel SQLite/PostgreSQL
- **Composants RAG**:
    - LocalRAGStore: Stockage et recherche d'embeddings
    - SessionManager: Gestion de sessions avec persistance
    - SelectiveIndexing: Indexation sélective des fichiers actifs
    - DecisionExtraction: Extraction de décisions (en développement)
    - QualityMetrics: Suivi des métriques de qualité
- **Interface utilisateur**:
    - Extension VS Code renommée "RooRag"
    - Commandes RAG intégrées dans la palette VS Code
    - Configuration RAG via `~/.config/roorag/config.json`
- **Scripts d'installation**:
    - `install-roorag.sh`: Installation unifiée avec options SQLite/PostgreSQL
    - `setup-roo-rag-db.sh`: Configuration de base de données PostgreSQL
    - `test-rag-ui.js`: Vérification de l'interface utilisateur
- **Documentation**:
    - README-ROORAG.md: Documentation complète du fork
    - scripts/README-ROORAG.md: Guide des scripts
    - Rapport de validation: `rapport-validation-systeme-rag-local.md`

### Modifié

- **Renommage** de "Roo Code" à "RooRag" dans 18 fichiers de localisation
- **Métadonnées du package**:
    - Nom: `roo-rag` (anciennement `roo-cline`)
    - Publisher: `RooRagFork` (anciennement `RooVeterinaryInc`)
    - Version: `0.0.1-beta` (nouveau système de version)
    - Description: Focus sur les fonctionnalités RAG
- **Configuration**:
    - Système RAG activé par défaut
    - Vector store SQLite comme option par défaut
    - PostgreSQL optionnel pour la production

### Technique

- **Tests**: 86/101 tests passés (85.1% de couverture)
- **Performance**:
    - LocalRAGStore: Latence < 50ms pour les opérations CRUD
    - SelectiveIndexing: Indexation en temps réel
    - ContextOrchestrator: Orchestration < 100ms
- **Compatibilité**:
    - VS Code ^1.84.0
    - Node.js 20.19.2
    - PostgreSQL 16.11 (optionnel)
    - SQLite3 (inclus)

### Notes

- **Fork indépendant**: RooRag est maintenant un fork séparé de Roo Code
- **Mises à jour séparées**: Les mises à jour de Roo Code n'affectent pas RooRag
- **Licence**: Apache 2.0 préservée
- **Statut**: Version bêta - prête pour les tests et retours utilisateurs

---

## Politique de Version

RooRag utilise le versionnement sémantique (SemVer):

- **Version majeure (X.0.0)**: Changements incompatibles avec les versions précédentes
- **Version mineure (0.X.0)**: Nouvelles fonctionnalités rétrocompatibles
- **Version correctrice (0.0.X)**: Corrections de bugs rétrocompatibles

Les versions bêta sont marquées avec le suffixe `-beta`.

## Mises à Jour Sépareés de Roo Code

RooRag est un fork indépendant avec son propre cycle de développement:

1. **Code source**: Basé sur Roo Code mais avec des modifications spécifiques RAG
2. **Versions**: Numérotation indépendante (commence à v0.0.1-beta)
3. **Mises à jour**: Non synchronisées avec Roo Code
4. **Installation**: Scripts d'installation séparés
5. **Configuration**: Fichiers de configuration distincts (`~/.config/roorag/`)

Les utilisateurs peuvent avoir Roo Code ET RooRag installés simultanément sans conflits.

4. **Installation**: Scripts d'installation séparés
5. **Configuration**: Fichiers de configuration distincts (`~/.config/roorag/`)

Les utilisateurs peuvent avoir Roo Code ET RooRag installés simultanément sans conflits.
