#!/usr/bin/env python3
"""
Script para gerar diagramas AWS usando Python - Versão Simplificada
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
    print("🎨 Gerando diagrama: Arquitetura ECS...")
    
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
    print("🎨 Gerando diagrama: Pipeline CI/CD...")
    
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

def create_security_architecture():
    """Cria diagrama de arquitetura de segurança"""
    print("🎨 Gerando diagrama: Arquitetura de Segurança...")
    
    with Diagram("SRM Soluções - Arquitetura de Segurança", show=False, direction="TB"):
        
        with Cluster("AWS Cloud"):
            with Cluster("VPC - Virtual Private Cloud"):
                with Cluster("Public Subnet"):
                    alb = ALB("ALB\n(HTTPS Only)")
                
                with Cluster("Private Subnet"):
                    ecs = ECS("ECS Fargate\n(No Public IP)")
                
                with Cluster("Security"):
                    iam = IAM("IAM Roles\nLeast Privilege")
                    sg_alb = VPC("Security Group\nALB (80/443)")
                    sg_ecs = VPC("Security Group\nECS (8080)")
        
        # Connections with security labels
        alb >> Edge(label="HTTPS Traffic\nPort 443", style="bold") >> ecs
        iam >> Edge(label="Service Role\nPermissions") >> ecs
        sg_alb >> Edge(label="Ingress Rules") >> alb
        sg_ecs >> Edge(label="Internal Only") >> ecs

if __name__ == "__main__":
    print("🚀 Gerador de Diagramas AWS - SRM Soluções")
    print("=" * 50)
    
    # Criar diretório de saída se não existir
    output_dir = "/workspace/docs/diagrams"
    os.makedirs(output_dir, exist_ok=True)
    os.chdir(output_dir)
    
    try:
        # Gerar diagramas
        create_ecs_architecture()
        create_cicd_pipeline()
        create_security_architecture()
        
        print("\n✅ Diagramas gerados com sucesso!")
        print(f"📁 Localização: {output_dir}")
        print("\n📋 Arquivos criados:")
        
        for file in sorted(os.listdir(".")):
            if file.endswith(".png"):
                print(f"   📊 {file}")
        
        print("\n💡 Para visualizar:")
        print("   - Abra os arquivos .png em qualquer visualizador de imagens")
        print("   - Use VS Code: code diagrams/")
        print("   - Copie para o host: docker cp container:/workspace/docs/diagrams .")
        
    except Exception as e:
        print(f"❌ Erro ao gerar diagramas: {e}")
        print("💡 Verifique se o diretório /workspace/docs existe")
        sys.exit(1)