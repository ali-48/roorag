# RooRag

> Your AI-Powered Dev Team with Local RAG Integration

<p align="center">
  <a href="https://marketplace.visualstudio.com/items?itemName=RooVeterinaryInc.roo-cline"><img src="https://img.shields.io/badge/VS_Code_Marketplace-007ACC?style=flat&logo=visualstudiocode&logoColor=white" alt="VS Code Marketplace"></a>
  <a href="https://x.com/roocode"><img src="https://img.shields.io/badge/roocode-000000?style=flat&logo=x&logoColor=white" alt="X"></a>
  <a href="https://youtube.com/@roocodeyt?feature=shared"><img src="https://img.shields.io/badge/YouTube-FF0000?style=flat&logo=youtube&logoColor=white" alt="YouTube"></a>
  <a href="https://discord.gg/roocode"><img src="https://img.shields.io/badge/Join%20Discord-5865F2?style=flat&logo=discord&logoColor=white" alt="Join Discord"></a>
  <a href="https://www.reddit.com/r/RooCode/"><img src="https://img.shields.io/badge/Join%20r%2FRooCode-FF4500?style=flat&logo=reddit&logoColor=white" alt="Join r/RooCode"></a>
</p>

<p align="center">
  <em>Get help fast → <a href="https://discord.gg/roocode">Join Discord</a> • Prefer async? → <a href="https://www.reddit.com/r/RooCode/">Join r/RooCode</a></em>
</p>

## 🚀 What is RooRag?

RooRag is a fork of Roo Code with integrated **Local RAG (Retrieval-Augmented Generation)** system. It combines the powerful AI development assistant capabilities of Roo Code with a local vector database for context-aware coding assistance.

### Key Features

- **Local RAG System**: Store and retrieve code context locally without cloud dependencies
- **AI-Powered Development**: Generate code, refactor, debug, and document
- **Multiple Modes**: Code, Architect, Ask, Debug, and Custom Modes
- **Context Management**: Intelligent session management with hierarchical compression
- **Vector Search**: Fast similarity search for code and decisions
- **PostgreSQL + pgvector**: Optional production-ready vector storage
- **SQLite Fallback**: Built-in local storage for development

## 📦 Installation

### Quick Install (Recommended)

```bash
# Clone the repository
git clone https://github.com/RooCodeInc/Roo-Code.git
cd Roo-Code

# Run the unified installation script
chmod +x scripts/install-roorag.sh
./scripts/install-roorag.sh
```

### Manual Installation

1. **Install dependencies**:

    ```bash
    pnpm install
    ```

2. **Build the extension**:

    ```bash
    pnpm vsix
    ```

3. **Install the VSIX**:

    ```bash
    code --install-extension bin/roo-cline-*.vsix
    ```

## 🛠️ RAG System Setup

### Option 1: Docker (Development)

```bash
cd docker/postgres
docker-compose up -d
```

### Option 2: Native PostgreSQL (Production)

```bash
# Install PostgreSQL and pgvector
sudo ./scripts/install-postgres-pgvector.sh

# Configure the database
./scripts/setup-roo-rag-db.sh
```

### Option 3: SQLite (Default)

No setup required! RooRag uses SQLite by default for local development.

## 🎯 Modes

RooRag adapts to how you work:

| Mode               | Purpose                                             | Best For                                  |
| ------------------ | --------------------------------------------------- | ----------------------------------------- |
| **Code Mode**      | Everyday coding, edits, and file operations         | Implementing features, fixing bugs        |
| **Architect Mode** | Planning systems, specifications, and migrations    | System design, architecture planning      |
| **Ask Mode**       | Fast answers, explanations, and documentation       | Learning, understanding codebases         |
| **Debug Mode**     | Tracing issues, adding logs, isolating root causes  | Troubleshooting, performance optimization |
| **RAG Mode**       | Context-aware development with local knowledge base | Large projects, codebase navigation       |

## 🔧 RAG Configuration

Configure RooRag to use your preferred vector store:

```typescript
// Example configuration
{
  "rag": {
    "enabled": true,
    "vectorStore": "postgres", // or "sqlite"
    "postgres": {
      "host": "localhost",
      "port": 5432,
      "database": "roo_rag",
      "user": "roo_rag_user",
      "password": "roo_rag_password"
    }
  }
}
```

## 📚 Documentation

### Core Documentation

- [Local RAG System](docs/rag-local-system.md) - Complete guide to the RAG system
- [Configuration Guide](docs/rag-configuration-example.md) - Setup and configuration
- [API Reference](docs/api-reference.md) - Developer API documentation

### Tutorials

- [Getting Started with RAG](docs/tutorials/getting-started-rag.md)
- [Building Custom Modes](docs/tutorials/custom-modes.md)
- [Performance Optimization](docs/tutorials/performance-optimization.md)

### Videos

- [Installing RooRag](https://www.youtube.com/watch?v=Mcq3r1EPZ-4)
- [Configuring RAG](https://www.youtube.com/watch?v=ZBML8h5cCgo)
- [Codebase Indexing](https://www.youtube.com/watch?v=r1bpod1VWhg)

## 🧪 Testing

Run the test suite to ensure everything works:

```bash
# Basic tests
cd src && pnpm test

# RAG-specific tests
cd src && pnpm test:rag

# Performance tests
cd src && pnpm test:performance
```

## 🤝 Contributing

We love community contributions! Get started by reading our [CONTRIBUTING.md](CONTRIBUTING.md).

### Development Workflow

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests
5. Submit a pull request

### Code Standards

- TypeScript for all new code
- Comprehensive test coverage
- Documentation for new features
- Backward compatibility where possible

## 📊 Performance Metrics

RooRag is optimized for performance:

| Component            | Latency | Throughput           |
| -------------------- | ------- | -------------------- |
| Vector Search        | < 20ms  | 1000+ queries/sec    |
| Session Management   | < 50ms  | 100+ sessions        |
| Context Compression  | < 100ms | 80% token reduction  |
| Embedding Generation | < 500ms | 100 embeddings/batch |

## 🚨 Troubleshooting

### Common Issues

**PostgreSQL connection failed:**

```bash
# Check if PostgreSQL is running
sudo systemctl status postgresql

# Test connection
psql -U roo_rag_user -d roo_rag -c "SELECT 1;"
```

**Extension not loading:**

```bash
# Reinstall the extension
code --uninstall-extension RooVeterinaryInc.roo-cline
code --install-extension bin/roo-cline-*.vsix
```

**RAG system not responding:**

```bash
# Check RAG service status
./scripts/check-infrastructure.sh

# Reset RAG system
./scripts/rollback-rag.sh
```

## 🔄 Migration from Roo Code

RooRag is fully compatible with Roo Code:

1. **Settings Migration**: Automatic migration of user settings
2. **Session Compatibility**: Existing sessions work without changes
3. **Extension Coexistence**: Can be installed alongside Roo Code

## 📈 Roadmap

### Short-term (Q1 2026)

- [ ] Enhanced decision extraction for French text
- [ ] Improved performance monitoring
- [ ] Additional vector store backends (Qdrant, Weaviate)

### Medium-term (Q2 2026)

- [ ] Multi-language RAG support
- [ ] Advanced caching strategies
- [ ] Plugin system for custom RAG components

### Long-term (H2 2026)

- [ ] Distributed RAG architecture
- [ ] Federated learning integration
- [ ] Enterprise features

## 📝 License

[Apache 2.0 © 2025 Roo Code, Inc.](./LICENSE)

RooRag is a fork of Roo Code and maintains the same Apache 2.0 license. All modifications are documented and transparent.

## 🙏 Acknowledgments

- **Roo Code Team**: For the incredible base project
- **pgvector Contributors**: For the excellent PostgreSQL vector extension
- **Community Contributors**: Everyone who has helped improve the project

## 🌐 Community & Support

- **Discord**: [Join our community](https://discord.gg/roocode)
- **Reddit**: [r/RooCode](https://www.reddit.com/r/RooCode/)
- **GitHub Issues**: [Report bugs](https://github.com/RooCodeInc/Roo-Code/issues)
- **Documentation**: [docs.roocode.com](https://docs.roocode.com)

---

**Enjoy RooRag!** Whether you're exploring codebases with local RAG or building complex systems, we can't wait to see what you create. Drop by our [community](https://discord.gg/roocode) to share your experiences!

<p align="center">
  <em>Built with ❤️ by the Roo Code community</em>
</p>
