#!/bin/bash
# Script de setup das ferramentas AWS e diagramação

echo "🔧 Configurando ferramentas AWS e diagramação..."

# Instalar ferramentas adicionais via pip
echo "📦 Instalando ferramentas Python adicionais..."
pip install --no-cache-dir \
    aws-shell \
    awscli-plugin-endpoint \
    aws-sam-cli \
    cfn-flip \
    troposphere

# Criar script Python para gerar diagramas
echo "📊 Criando script de geração de diagramas..."
cat > /usr/local/bin/generate-aws-diagram.py << 'EOF'
#!/usr/bin/env python3
"""
Script para gerar diagramas AWS usando Python
"""
from diagrams import Diagram, Cluster, Edge
from diagrams.aws.compute import ECS, ECR
from diagrams.aws.network import ALB, VPC
from diagrams.aws.storage import S3
from diagrams.aws.security import IAM
from diagrams.aws.devtools import Codebuild
from diagrams.onprem.vcs import Github
import sys
import os

def create_ecs_architecture():
    """Cria diagrama da arquitetura ECS"""
    with Diagram("SRM Soluções - Arquitetura ECS", show=False, direction="TB"):
        # GitHub
        github = Github("GitHub\nRepository")
        
        with Cluster("AWS Cloud"):
            # CI/CD
            with Cluster("CI/CD Pipeline"):
                build = Codebuild("GitHub Actions\n+ Docker Build")
                ecr = ECR("Amazon ECR\nContainer Registry")
            
            # Networking
            with Cluster("VPC Network"):
                alb = ALB("Application\nLoad Balancer")
                
                with Cluster("ECS Cluster"):
                    ecs = ECS("ECS Fargate\nNext.js App")
            
            # Storage
            s3 = S3("S3 Bucket\nStatic Assets")
            
            # Security
            iam = IAM("IAM Roles\n& Policies")
        
        # Connections
        github >> Edge(label="webhook") >> build
        build >> Edge(label="push image") >> ecr
        ecr >> Edge(label="deploy") >> ecs
        alb >> Edge(label="route traffic") >> ecs
        ecs >> Edge(label="serve static") >> s3
        iam >> Edge(label="permissions") >> ecs

def create_cicd_pipeline():
    """Cria diagrama do pipeline CI/CD"""
    with Diagram("SRM Soluções - Pipeline CI/CD", show=False, direction="LR"):
        github = Github("GitHub\nPush")
        
        with Cluster("GitHub Actions"):
            build = Codebuild("1. Build\nDocker Image")
            test = Codebuild("2. Run\nTests")
            push = Codebuild("3. Push to\nECR")
            deploy = Codebuild("4. Deploy to\nECS")
        
        with Cluster("AWS"):
            ecr = ECR("ECR\nRegistry")
            ecs = ECS("ECS\nService")
        
        github >> build >> test >> push >> ecr >> deploy >> ecs

if __name__ == "__main__":
    print("🎨 Gerando diagramas AWS...")
    
    # Criar diretório de saída
    os.makedirs("/workspace/docs/diagrams", exist_ok=True)
    os.chdir("/workspace/docs/diagrams")
    
    # Gerar diagramas
    create_ecs_architecture()
    create_cicd_pipeline()
    
    print("✅ Diagramas gerados em /workspace/docs/diagrams/")
    print("� Arquivos criados:")
    for file in os.listdir("."):
        if file.endswith(".png"):
            print(f"   - {file}")
EOF

chmod +x /usr/local/bin/generate-aws-diagram.py

echo "✅ Ferramentas configuradas com sucesso!"
echo "📋 Ferramentas disponíveis:"
echo "   - AWS CLI v2"
echo "   - Python boto3"
echo "   - Diagrams library"
echo "   - Mermaid CLI"
echo "   - AWS CDK"
echo "   - CloudFormation tools"

echo ""
echo "📖 Para usar:"
echo "1. Configure suas credenciais AWS: aws configure"
echo "2. Gere diagramas: python /usr/local/bin/generate-aws-diagram.py"
echo "3. Use AWS CLI: aws s3 ls"
echo "4. Crie diagramas Mermaid: mmdc -i input.mmd -o output.png"