# Amazon Q CLI - Integração SRM Soluções

Este diretório contém uma versão integrada do Amazon Q CLI (https://github.com/aws/amazon-q-developer-cli) no projeto SRM Soluções para facilitar o desenvolvimento e operações DevOps.

## 📋 Sobre o Amazon Q CLI

O Amazon Q CLI é uma ferramenta de linha de comando que permite interagir com o Amazon Q Developer diretamente do terminal, oferecendo capacidades de IA para desenvolvimento, depuração e operações.

### Principais recursos:
- **Chat interativo**: Converse com a IA diretamente no terminal
- **Análise de código**: Obtenha insights e sugestões sobre o código
- **Documentação automática**: Gere documentação para projetos
- **Debugging assistido**: Ajuda na resolução de problemas
- **Integração DevOps**: Suporte para pipelines e automação

## 🚀 Instalação e Setup

### Requisitos:
- **Rust**: versão stable e nightly
- **Cargo**: para compilação e gerenciamento de dependências
- **AWS CLI**: configurado com credenciais apropriadas

### Instalação do Rust:
```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
rustup default stable
rustup toolchain install nightly
cargo install typos-cli
```

### Compilação:
```bash
cd amazon-q-cli
cargo build --release --bin chat_cli
```

### Executar:
```bash
# Desenvolvimento
cargo run --bin chat_cli

# Produção (após build)
./target/release/chat_cli
```

## 🐳 Uso com Docker

O projeto inclui suporte Docker para facilitar a execução em diferentes ambientes:

### Build da imagem:
```bash
docker build -f ../Dockerfile.aws-tools -t aws-tools:latest .
```

### Executar com Docker:
```bash
docker-compose -f ../docker-compose.aws-tools.yml up
```

## 📚 Comandos Principais

### Login e Autenticação:
```bash
# Login no Amazon Q
./chat_cli login

# Verificar status da autenticação
./chat_cli status
```

### Chat Interativo:
```bash
# Iniciar sessão de chat
./chat_cli chat

# Chat com contexto específico
./chat_cli chat --context "terraform aws ecs"
```

### Análise de Código:
```bash
# Analisar arquivo específico
./chat_cli analyze src/main.rs

# Analisar projeto inteiro
./chat_cli analyze .
```

## 🏗️ Estrutura do Projeto

```
amazon-q-cli/
├── crates/
│   ├── chat-cli/          # CLI principal
│   ├── amzn-q-core/       # Core do Amazon Q
│   └── amzn-q-utils/      # Utilitários
├── docs/                  # Documentação técnica
├── scripts/               # Scripts de build e ops
├── schemas/               # Schemas JSON/YAML
├── Cargo.toml            # Configuração Rust
├── README.md             # README original
└── README-SRMSOLUCOES.md # Esta documentação
```

## 🔧 Integração com SRM Soluções

### Configuração para o projeto:
1. **Terraform**: Usar para análise de infraestrutura AWS
2. **Docker**: Integração com containers e ECS
3. **Next.js**: Suporte para desenvolvimento frontend
4. **DevOps**: Automação de pipelines

### Comandos específicos para o projeto:
```bash
# Analisar configuração Terraform
./chat_cli analyze ../terraform/

# Revisar Docker files
./chat_cli analyze ../Dockerfile*

# Análise do código Next.js
./chat_cli analyze ../pages/
```

## 📝 Desenvolvimento Local

### Setup para desenvolvimento:
```bash
# Instalar dependências
cargo check

# Executar testes
cargo test

# Linting
cargo clippy

# Formatação
cargo +nightly fmt

# Executar com subcomandos
cargo run --bin chat_cli -- login
cargo run --bin chat_cli -- chat
```

## 🔐 Configuração AWS

### Credenciais necessárias:
- AWS Access Key ID
- AWS Secret Access Key
- Região padrão (us-east-1 recomendada)

### Configurar AWS CLI:
```bash
aws configure
# Inserir Access Key ID
# Inserir Secret Access Key  
# Região: us-east-1
# Output format: json
```

## 🚢 Deploy e Produção

### Variáveis de ambiente:
```bash
export AWS_REGION=us-east-1
export AWS_PROFILE=srmsolucoes
export Q_CLI_CONFIG_DIR=/app/config
```

### Build otimizado:
```bash
cargo build --release --target x86_64-unknown-linux-gnu
```

## 📖 Casos de Uso no Projeto SRM

### 1. Análise de Infraestrutura:
```bash
./chat_cli chat "Analise a configuração Terraform do projeto e sugira otimizações"
```

### 2. Revisão de Código:
```bash
./chat_cli analyze pages/index.js
```

### 3. Debugging de Deploy:
```bash
./chat_cli chat "Problema no deploy ECS, logs mostram erro de conexão"
```

### 4. Documentação Automática:
```bash
./chat_cli generate-docs ../terraform/
```

## 🛠️ Troubleshooting

### Problemas comuns:

1. **Erro de compilação Rust**:
   ```bash
   rustup update stable
   cargo clean
   cargo build
   ```

2. **Problema de autenticação AWS**:
   ```bash
   aws sts get-caller-identity
   ./chat_cli login --force
   ```

3. **Docker build falha**:
   ```bash
   docker system prune
   docker build --no-cache -f ../Dockerfile.aws-tools -t aws-tools .
   ```

## 📊 Logs e Monitoring

### Localização dos logs:
- **Linux/Mac**: `~/.config/amazon-q/logs/`
- **Docker**: `/app/logs/`

### Habilitar debug:
```bash
export RUST_LOG=debug
./chat_cli chat
```

## 🔄 Atualização

### Atualizar da fonte oficial:
```bash
cd /tmp
git clone https://github.com/aws/amazon-q-developer-cli.git amazon-q-latest
cp -r amazon-q-latest/* ../srmsolucoes.com.br/amazon-q-cli/
cd ../srmsolucoes.com.br/amazon-q-cli
cargo build --release
```

## 📞 Suporte

Para questões relacionadas ao Amazon Q CLI:
- **Documentação oficial**: https://docs.aws.amazon.com/amazonq/
- **Issues GitHub**: https://github.com/aws/amazon-q-developer-cli/issues
- **AWS Support**: Para clientes com plano de suporte

Para questões específicas do projeto SRM Soluções:
- Contatar equipe de DevOps interna
- Documentar issues no repositório do projeto

---

## 📄 Licenças

Este projeto é licenciado sob dupla licença:
- MIT License: [LICENSE.MIT](LICENSE.MIT)
- Apache 2.0 License: [LICENSE.APACHE](LICENSE.APACHE)

---

**Última atualização**: 2 de novembro de 2025
**Versão Amazon Q CLI**: Baseada no commit mais recente do repositório oficial
**Mantido por**: Equipe SRM Soluções DevOps