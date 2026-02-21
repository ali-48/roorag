# Séparation des Mises à Jour: RooRag vs Roo Code

## 📋 Vue d'Ensemble

**RooRag** est un **fork indépendant** de Roo Code avec son propre cycle de développement et ses propres mises à jour. Cette séparation est intentionnelle et présente plusieurs avantages:

### 🔄 Cycle de Développement Indépendant

```
Roo Code (Original)          RooRag (Fork RAG)
├── Version: 3.47.3          ├── Version: 0.0.1-beta
├── Focus: Général           ├── Focus: RAG local
├── Mises à jour: Régulières ├── Mises à jour: Basées sur RAG
└── Publique: Marketplace    └── Publique: Installation manuelle
```

## 🚫 Pourquoi la Séparation?

### 1. **Focus Différent**

- **Roo Code**: Assistant IA généraliste pour le développement
- **RooRag**: Spécialisé dans les fonctionnalités RAG (Retrieval-Augmented Generation) locales

### 2. **Cycle de Version Distinct**

- **Roo Code**: Versionnement sémantique standard (ex: 3.47.3)
- **RooRag**: Versionnement indépendant commençant à v0.0.1-beta

### 3. **Installation Sépareée**

- **Roo Code**: Via VS Code Marketplace (mises à jour automatiques)
- **RooRag**: Via script manuel (`install-roorag.sh`)

### 4. **Configuration Isolée**

- **Roo Code**: `~/.config/roo-code/`
- **RooRag**: `~/.config/roorag/`

## 📊 Tableau de Comparaison

| Aspect               | Roo Code              | RooRag                 |
| -------------------- | --------------------- | ---------------------- |
| **Nom du package**   | `roo-cline`           | `roo-rag`              |
| **Publisher**        | `RooVeterinaryInc`    | `RooRagFork`           |
| **Version actuelle** | `3.47.3`              | `0.0.1-beta`           |
| **Système RAG**      | Optionnel/limitié     | Intégré/complet        |
| **Mises à jour**     | Marketplace VS Code   | Script manuel          |
| **Configuration**    | `~/.config/roo-code/` | `~/.config/roorag/`    |
| **Tests RAG**        | Partiels              | 86/101 tests passés    |
| **Base de données**  | SQLite optionnel      | SQLite + PostgreSQL    |
| **Licence**          | Apache 2.0            | Apache 2.0 (conservée) |

## 🔧 Implications Techniques

### 1. **Pas de Conflits d'Installation**

```bash
# Les deux peuvent coexister
code --install-extension rooveterinaryinc.roo-cline  # Roo Code
./install-roorag.sh                                  # RooRag
```

### 2. **Métadonnées Distinctes**

```json
// Roo Code (package.json)
{
  "name": "roo-cline",
  "publisher": "RooVeterinaryInc",
  "version": "3.47.3"
}

// RooRag (package.json modifié)
{
  "name": "roo-rag",
  "publisher": "RooRagFork",
  "version": "0.0.1-beta"
}
```

### 3. **Fichiers de Configuration Sépares**

```
~/.config/
├── roo-code/          # Configuration Roo Code
│   ├── config.json
│   └── cache/
└── roorag/            # Configuration RooRag
    ├── config.json    # Configuration RAG spécifique
    ├── vectors/       # Stockage vectoriel
    └── logs/          # Logs RAG
```

## 📈 Gestion des Mises à Jour

### Pour Roo Code

- **Source**: VS Code Marketplace
- **Fréquence**: Automatique (selon les paramètres VS Code)
- **Processus**: Géré par Microsoft/VS Code
- **Documentation**: CHANGELOG.md standard

### Pour RooRag

- **Source**: Repository GitHub (fork)
- **Fréquence**: Manuel (quand de nouvelles fonctionnalités RAG sont ajoutées)
- **Processus**:
    1. Vérifier CHANGELOG-ROORAG.md
    2. Exécuter `./install-roorag.sh --update`
    3. Redémarrer VS Code
- **Documentation**: CHANGELOG-ROORAG.md spécifique

## 🛡️ Avantages de la Séparation

### 1. **Stabilité**

- Les bugs de Roo Code n'affectent pas RooRag
- Les nouvelles fonctionnalités RAG peuvent être testées indépendamment

### 2. **Performance**

- RooRag peut optimiser spécifiquement pour le RAG
- Pas de compromis avec les fonctionnalités générales

### 3. **Maintenance**

- Corrections de bugs RAG rapides sans attendre le cycle de Roo Code
- Backport possible des améliorations RAG vers Roo Code

### 4. **Expérience Utilisateur**

- Choix entre assistant généraliste (Roo Code) et spécialisé RAG (RooRag)
- Installation sélective selon les besoins

## 🔄 Migration et Compatibilité

### De Roo Code vers RooRag

```bash
# Installation parallèle (recommandé)
./install-roorag.sh

# Les deux extensions coexistent
# Utilisez Roo Code pour les tâches générales
# Utilisez RooRag pour les fonctionnalités RAG
```

### De RooRag vers Roo Code

```bash
# Désinstaller RooRag (optionnel)
code --uninstall-extension RooRagFork.roo-rag

# Installer Roo Code depuis Marketplace
# Ou garder les deux pour différentes utilisations
```

## 📝 Politique de Mises à Jour RooRag

### Versions Majeures (X.0.0)

- Changements incompatibles
- Migration de configuration requise
- Annoncées 1 mois à l'avance

### Versions Mineures (0.X.0)

- Nouvelles fonctionnalités RAG
- Rétrocompatibilité maintenue
- Annoncées 2 semaines à l'avance

### Versions Correctrices (0.0.X)

- Corrections de bugs
- Mises à jour de sécurité
- Publication immédiate

### Versions Bêta (-beta)

- Fonctionnalités expérimentales
- Pour tests uniquement
- Feedback utilisateur encouragé

## 🚨 Scénarios à Éviter

### ❌ Ne pas faire

1. **Modifier manuellement les fichiers de Roo Code** pour ajouter des fonctionnalités RooRag
2. **Copier la configuration** de Roo Code vers RooRag sans adaptation
3. **Supposer la compatibilité** des API internes entre les deux versions
4. **Mélanger les commandes** dans les scripts d'installation

### ✅ Bonnes pratiques

1. **Maintenir les deux séparément** comme des produits distincts
2. **Documenter les différences** clairement pour les utilisateurs
3. **Tester la coexistence** régulièrement
4. **Synchroniser les corrections de bugs critiques** (si applicable)

## 🔮 Roadmap de Séparation

### Phase 1 (Actuelle) - v0.0.1-beta

- [x] Fork indépendant avec métadonnées distinctes
- [x] Système de version séparé
- [x] Script d'installation dédié
- [x] Configuration isolée

### Phase 2 (Future) - v1.0.0

- [ ] Repository GitHub séparé
- [ ] Pipeline CI/CD indépendant
- [ ] Documentation complète
- [ ] Marketplace VS Code séparé (optionnel)

### Phase 3 (Long terme)

- [ ] Écosystème de plugins RAG
- [ ] Intégrations spécifiques RAG
- [ ] Communauté dédiée RooRag

## 📞 Support et Maintenance

### Support Roo Code

- **Issues**: <https://github.com/RooCodeInc/Roo-Code/issues>
- **Discord**: <https://discord.gg/roocode>
- **Documentation**: <https://roocode.com/docs>

### Support RooRag

- **Issues**: <https://github.com/RooCodeInc/Roo-Code/issues> (tag `roorag`)
- **Documentation**: README-ROORAG.md, scripts/README-ROORAG.md
- **Changelog**: CHANGELOG-ROORAG.md

## 🎯 Conclusion

La séparation entre **Roo Code** et **RooRag** est une décision architecturale qui permet:

1. **Innovation rapide** dans le domaine RAG sans contraintes de compatibilité
2. **Stabilité** pour les utilisateurs de Roo Code qui ne veulent pas de fonctionnalités expérimentales
3. **Choix** pour les utilisateurs entre assistant généraliste et spécialisé RAG
4. **Maintenance simplifiée** avec des codebases et cycles de vie distincts

**RooRag n'est pas un remplacement de Roo Code, mais une alternative spécialisée** pour les développeurs qui ont besoin de fonctionnalités RAG locales avancées.
