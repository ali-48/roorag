# Scripts de Déploiement RooRag

Ce répertoire contient les scripts pour déployer et configurer RooRag, le fork de Roo Code avec système RAG local intégré.

## 📋 Scripts Disponibles

### 1. Installation Unifiée

**`install-roorag.sh`** - Script d'installation complet pour RooRag.

```bash
# Rendre le script exécutable
chmod +x install-roorag.sh

# Exécuter l'installation
./install-roorag.sh
```

**Fonctionnalités :**

- Vérification des prérequis (Node.js, pnpm, Git)
- Installation des dépendances
- Configuration optionnelle de PostgreSQL
- Construction de l'extension VSIX
- Installation automatique dans VS Code
- Configuration du système RAG

### 2. Infrastructure de Base de Données

#### **`install-postgres-pgvector.sh`** - Installation de PostgreSQL + pgvector

```bash
# Exécuter avec les privilèges sudo
sudo ./install-postgres-pgvector.sh
```

**Support :**

- ✅ Ubuntu/Debian (automatique)
- ⚠️ RHEL/CentOS (installation manuelle requise)
- ⚠️ macOS (via Homebrew manuelle)

#### **`setup-roo-rag-db.sh`** - Configuration de la base de données

```bash
# Exécuter après l'installation de PostgreSQL
./setup-roo-rag-db.sh
```

#### **`init-roo-rag-db.sql`** - Script SQL d'initialisation

```sql
-- Exécuter manuellement si nécessaire
sudo -u postgres psql -f init-roo-rag-db.sql
```

### 3. Déploiement avec Docker

**`docker/postgres/docker-compose.yml`** - Configuration Docker Compose.

```bash
cd docker/postgres
docker-compose up -d
```

**Caractéristiques :**

- Image : `pgvector/pgvector:pg16`
- Base de données : `roo_code_rag`
- Utilisateur : `roo_code_app`
- Mot de passe : `roo_code_password`
- Port : 5432
- Extension pgvector préchargée

### 4. Scripts Utilitaires

#### **`check-infrastructure.sh`** - Vérification de l'infrastructure

```bash
./check-infrastructure.sh
```

Vérifie :

- État de PostgreSQL
- Connexion à la base de données
- Présence de l'extension pgvector
- Espace disque disponible

#### **`rollback-rag.sh`** - Réinitialisation du système RAG

```bash
./rollback-rag.sh
```

Supprime :

- Données vectorielles
- Cache d'embeddings
- Sessions RAG
- Métriques de performance

#### **`configure-ollama-embedding.sh`** - Configuration Ollama

```bash
./configure-ollama-embedding.sh
```

Configure Ollama pour les embeddings locaux avec :

- Modèle nomic-embed-text
- Configuration de dimension (768)
- Tests de performance

## 🚀 Workflows de Déploiement

### Option 1 : Installation Complète (Recommandée)

```bash
# 1. Cloner le dépôt
git clone https://github.com/RooCodeInc/Roo-Code.git
cd Roo-Code

# 2. Exécuter le script d'installation unifié
./scripts/install-roorag.sh

# 3. Suivre les instructions interactives
```

### Option 2 : Docker (Développement Rapide)

```bash
# 1. Démarrer PostgreSQL avec Docker
cd docker/postgres
docker-compose up -d

# 2. Installer RooRag sans PostgreSQL
./scripts/install-roorag.sh

# Lorsque demandé, répondre "N" à la configuration PostgreSQL
```

### Option 3 : Production Native

```bash
# 1. Installer PostgreSQL et pgvector
sudo ./scripts/install-postgres-pgvector.sh

# 2. Configurer la base de données
./scripts/setup-roo-rag-db.sh

# 3. Installer RooRag
./scripts/install-roorag.sh

# 4. Vérifier l'infrastructure
./scripts/check-infrastructure.sh
```

## ⚙️ Configuration de RooRag

### Fichier de Configuration

RooRag crée automatiquement un fichier de configuration dans `~/.config/roorag/config.json` :

```json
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
   "password": "roo_rag_password",
   "ssl": false
  }
 },
 "features": {
  "localRAG": true,
  "decisionExtraction": true,
  "sessionManager": true,
  "selectiveIndexing": true
 }
}
```

### Configuration par Environnement

| Environnement     | Vector Store        | Recommandation               |
| ----------------- | ------------------- | ---------------------------- |
| **Développement** | SQLite              | Simple, pas de configuration |
| **Test**          | PostgreSQL (Docker) | Isolation, reproductibilité  |
| **Production**    | PostgreSQL (native) | Performance, persistance     |

## 🧪 Tests de Connexion

### Test PostgreSQL Native

```bash
PGPASSWORD=roo_rag_password psql -h localhost -U roo_rag_user -d roo_rag \
  -c "SELECT 'Connexion réussie' AS message, version() AS postgres_version;"
```

### Test PostgreSQL Docker

```bash
PGPASSWORD=roo_code_password psql -h localhost -U roo_code_app -d roo_code_rag \
  -c "SELECT 'Connexion réussie' AS message;"
```

### Test SQLite

```bash
# Vérifier que les fichiers SQLite existent
ls -la ~/.local/share/roorag/*.sqlite
```

## 🔧 Maintenance

### Sauvegarde de la Base de Données

#### PostgreSQL Native

```bash
sudo -u postgres pg_dump roo_rag > backup_roo_rag_$(date +%Y%m%d).sql
```

#### PostgreSQL Docker

```bash
docker-compose exec postgres pg_dump -U roo_code_app roo_code_rag > backup_docker_$(date +%Y%m%d).sql
```

#### SQLite

```bash
cp ~/.local/share/roorag/rag_store.sqlite backup_rag_store_$(date +%Y%m%d).sqlite
```

### Restauration

#### PostgreSQL Native

```bash
sudo -u postgres psql roo_rag < backup_roo_rag_20250221.sql
```

#### PostgreSQL Docker

```bash
docker-compose exec -T postgres psql -U roo_code_app roo_code_rag < backup_docker_20250221.sql
```

## 🚨 Dépannage

### Problème : "Role does not exist"

```bash
# Solution : Créer l'utilisateur manuellement
sudo -u postgres psql -c "CREATE USER roo_rag_user WITH PASSWORD 'roo_rag_password';"
sudo -u postgres psql -c "ALTER USER roo_rag_user WITH SUPERUSER;"
```

### Problème : "Extension vector does not exist"

```bash
# Solution Ubuntu/Debian
sudo apt install postgresql-16-pgvector

# Solution manuelle (compilation)
git clone https://github.com/pgvector/pgvector.git
cd pgvector
make
sudo make install
```

### Problème : Docker ne démarre pas

```bash
# Vérifier les logs
docker-compose logs postgres

# Vérifier les ports utilisés
sudo lsof -i :5432

# Arrêter les services conflictuels
sudo systemctl stop postgresql
```

### Problème : RooRag ne détecte pas PostgreSQL

```bash
# Vérifier la connexion
./scripts/check-infrastructure.sh

# Forcer l'utilisation de SQLite
echo '{"rag":{"vectorStore":"sqlite"}}' > ~/.config/roorag/config.json
```

## 📊 Surveillance

### Métriques de Performance

Les scripts incluent des outils de surveillance :

```bash
# Vérifier les performances RAG
cd src && pnpm test:performance

# Générer un rapport de santé
./scripts/check-infrastructure.sh --report
```

### Logs

- **Extension** : `~/.config/Code/logs/roorag.log`
- **RAG System** : `~/.local/share/roorag/logs/`
- **PostgreSQL** : `/var/log/postgresql/postgresql-16-main.log`

## 🔄 Migration depuis Roo Code

### Migration Automatique

RooRag détecte automatiquement les installations existantes de Roo Code et migre :

1. **Paramètres utilisateur**
2. **Sessions actives**
3. **Configuration API**

### Migration Manuelle

```bash
# Copier les paramètres
cp ~/.config/roocode/settings.json ~/.config/roorag/settings.json

# Migrer les sessions
python3 scripts/migrate-sessions.py
```

## 📈 Optimisation

### PostgreSQL Performance

```sql
-- Optimisations recommandées
ALTER DATABASE roo_rag SET shared_preload_libraries = 'vector';
ALTER SYSTEM SET shared_buffers = '4GB';
ALTER SYSTEM SET work_mem = '64MB';
```

### SQLite Performance

```bash
# Activer WAL mode
sqlite3 ~/.local/share/roorag/rag_store.sqlite "PRAGMA journal_mode=WAL;"
```

## 🎯 Bonnes Pratiques

1. **Développement** : Utiliser SQLite pour la simplicité
2. **Test** : Utiliser Docker PostgreSQL pour l'isolation
3. **Production** : PostgreSQL natif avec sauvegarde régulière
4. **Surveillance** : Configurer des alertes pour l'espace disque
5. **Sauvegarde** : Automatiser les sauvegardes quotidiennes

## 📚 Ressources

- [Documentation RAG locale](../docs/rag-local-system.md)
- [Guide de configuration](../docs/rag-configuration-example.md)
- [Repository pgvector](https://github.com/pgvector/pgvector)
- [Documentation PostgreSQL](https://www.postgresql.org/docs/)

## 🤝 Support

Pour obtenir de l'aide :

1. **Discord** : [https://discord.gg/roocode](https://discord.gg/roocode)
2. **GitHub Issues** : [https://github.com/RooCodeInc/Roo-Code/issues](https://github.com/RooCodeInc/Roo-Code/issues)
3. **Documentation** : [docs.roocode.com](https://docs.roocode.com)

---

**Note** : RooRag est un fork de Roo Code avec système RAG local intégré. Toutes les licences Apache 2.0 sont conservées.
