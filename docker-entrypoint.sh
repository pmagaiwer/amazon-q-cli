#!/bin/bash
# Script de entrada do container AWS Tools

echo "🚀 AWS Tools & Diagramação Container"
echo "======================================"

# Verificar se as credenciais AWS estão configuradas
if [[ ! -f /root/.aws/credentials && -z "$AWS_ACCESS_KEY_ID" ]]; then
    echo "⚠️  Credenciais AWS não encontradas!"
    echo ""
    echo "📋 Para configurar suas credenciais AWS:"
    echo "   Opção 1: Monte o volume ~/.aws"
    echo "     docker run -v ~/.aws:/root/.aws ..."
    echo ""
    echo "   Opção 2: Use variáveis de ambiente"
    echo "     docker run -e AWS_ACCESS_KEY_ID=xxx -e AWS_SECRET_ACCESS_KEY=yyy ..."
    echo ""
    echo "   Opção 3: Configure dentro do container"
    echo "     aws configure"
    echo ""
fi

# Configurar ferramentas se não estiverem configuradas
if [[ ! -f /usr/local/bin/generate-aws-diagram.py ]]; then
    echo "🔧 Executando setup inicial das ferramentas..."
    /usr/local/bin/setup-tools.sh
fi

# Exibir informações úteis
echo ""
echo "📚 Comandos úteis:"
echo "   aws configure                    - Configurar credenciais AWS"
echo "   aws s3 ls                        - Listar buckets S3"
echo "   aws ec2 describe-instances       - Listar instâncias EC2"
echo "   python generate-aws-diagram.py  - Gerar diagramas AWS"
echo "   cd /workspace                    - Ir para diretório do projeto"
echo ""
echo "🎯 Para gerar diagramas:"
echo "   python /usr/local/bin/generate-aws-diagram.py"
echo "   mmdc -i diagram.mmd -o diagram.png"
echo ""
echo "📊 Bibliotecas Python disponíveis:"
echo "   - diagrams: Gerar diagramas AWS programaticamente"
echo "   - boto3: Interagir com APIs AWS"
echo "   - matplotlib/plotly: Gráficos e visualizações"
echo ""

# Executar comando passado como argumento
exec "$@"