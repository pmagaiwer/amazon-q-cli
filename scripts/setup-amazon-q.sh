#!/bin/bash

# setup-amazon-q.sh
# Script para configurar Amazon Q CLI no projeto SRM Soluções

set -e

echo "🚀 Configurando Amazon Q CLI para SRM Soluções..."

# Verificar se está no diretório correto
if [ ! -d "amazon-q-cli" ]; then
    echo "❌ Erro: Diretório amazon-q-cli não encontrado"
    echo "Execute este script na raiz do projeto srmsolucoes.com.br"
    exit 1
fi

# Verificar se Rust está instalado
if ! command -v rustc &> /dev/null; then
    echo "📦 Instalando Rust..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    source ~/.cargo/env
else
    echo "✅ Rust já está instalado"
fi

# Verificar versões do Rust
echo "📋 Verificando versões do Rust..."
rustc --version
cargo --version

# Instalar toolchain nightly se necessário
if ! rustup toolchain list | grep -q nightly; then
    echo "📦 Instalando Rust nightly toolchain..."
    rustup toolchain install nightly
else
    echo "✅ Rust nightly já está instalado"
fi

# Instalar typos-cli
if ! command -v typos &> /dev/null; then
    echo "📦 Instalando typos-cli..."
    cargo install typos-cli
else
    echo "✅ typos-cli já está instalado"
fi

# Navegar para o diretório Amazon Q CLI
cd amazon-q-cli

# Verificar dependências do projeto
echo "🔍 Verificando dependências do projeto..."
cargo check

# Build do projeto
echo "🔨 Compilando Amazon Q CLI..."
cargo build --release

# Verificar se AWS CLI está instalado
if ! command -v aws &> /dev/null; then
    echo "⚠️  AWS CLI não está instalado. Instale com:"
    echo "   curl 'https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip' -o 'awscliv2.zip'"
    echo "   unzip awscliv2.zip"
    echo "   sudo ./aws/install"
else
    echo "✅ AWS CLI está instalado"
    aws --version
fi

# Verificar configuração AWS
if aws sts get-caller-identity &> /dev/null; then
    echo "✅ AWS CLI está configurado"
    echo "Usuário atual: $(aws sts get-caller-identity --query 'Arn' --output text)"
else
    echo "⚠️  AWS CLI não está configurado. Configure com:"
    echo "   aws configure"
fi

# Criar script de execução conveniente
cat > ../scripts/run-amazon-q.sh << 'EOF'
#!/bin/bash
cd "$(dirname "$0")/../amazon-q-cli"
cargo run --bin chat_cli "$@"
EOF

chmod +x ../scripts/run-amazon-q.sh

echo ""
echo "🎉 Setup do Amazon Q CLI concluído!"
echo ""
echo "📋 Próximos passos:"
echo "1. Configure suas credenciais AWS (se ainda não fez):"
echo "   aws configure"
echo ""
echo "2. Faça login no Amazon Q:"
echo "   ./scripts/run-amazon-q.sh login"
echo ""
echo "3. Inicie um chat:"
echo "   ./scripts/run-amazon-q.sh chat"
echo ""
echo "4. Ou execute diretamente:"
echo "   cd amazon-q-cli && cargo run --bin chat_cli"
echo ""
echo "📚 Documentação:"
echo "   - amazon-q-cli/README-SRMSOLUCOES.md"
echo "   - docs/amazon-q-cli-guide.md"
echo "   - docs/setup-amazon-q.md"
echo ""