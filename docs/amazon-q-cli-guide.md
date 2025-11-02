# Amazon Q Developer CLI - Guia de Uso

## 🎯 **Objetivo**
Container Docker com Amazon Q Developer CLI configurado para gerar diagramas de arquitetura AWS com IA.

## 🚀 **Início Rápido**

### 1. **Configurar Credenciais AWS**
```bash
# Copiar arquivo de exemplo
cp .env.example .env

# Editar com suas credenciais AWS
nano .env
```

### 2. **Construir e Executar Container**
```bash
# Construir imagem
docker-compose -f docker-compose.amazonq.yml build

# Executar container interativo
docker-compose -f docker-compose.amazonq.yml run --rm amazonq-cli
```

### 3. **Configuração Inicial (dentro do container)**
```bash
# Verificar se credenciais foram carregadas
aws sts get-caller-identity

# Iniciar Amazon Q Developer
q dev
```

## 📋 **Comandos Principais**

### **Dentro do Container:**
```bash
# Navegar para projeto
cd /workspace

# Verificar configuração AWS
aws configure list

# Listar recursos AWS
aws s3 ls
aws ec2 describe-instances

# Iniciar Amazon Q
q dev
```

### **Prompts para Diagramas de Arquitetura:**

#### 1. **Diagrama de Infraestrutura Atual**
```
Generate an AWS architecture diagram for a Next.js application deployed on ECS Fargate with:
- Application Load Balancer
- ECS Fargate cluster with auto-scaling
- ECR for container images
- VPC with public/private subnets
- Security groups and IAM roles
- CloudWatch for monitoring
```

#### 2. **Diagrama de CI/CD Pipeline**
```
Create a CI/CD architecture diagram showing:
- GitHub repository with Actions
- Docker image build and push to ECR
- Terraform infrastructure deployment
- ECS service update and rolling deployment
- CloudWatch monitoring and alerts
```

#### 3. **Diagrama de Segurança**
```
Generate a security architecture diagram for AWS ECS deployment showing:
- VPC security boundaries
- Security groups rules
- IAM roles and policies
- ALB security features
- Network access control
```

## 🔧 **Estrutura do Container**

### **Ferramentas Incluídas:**
- ✅ Python 3.11
- ✅ AWS CLI v2
- ✅ Amazon Q Developer CLI
- ✅ Node.js 18
- ✅ MCP Servers (AWS Diagram, AWS Docs)
- ✅ Ferramentas básicas (git, curl, jq, nano, vim)

### **Volumes Montados:**
- 📁 `/workspace` → Seu projeto atual
- 📁 `/root/.config/amazonq` → Configurações Amazon Q
- 📁 `/root/.npm` → Cache NPM

## 🎨 **Exemplos de Uso**

### **1. Gerar Diagrama da Arquitetura Atual**
```bash
# Dentro do container
q dev

# Prompt para Amazon Q:
"Based on the Terraform files in /workspace/terraform/, generate an AWS architecture diagram showing all resources and their relationships"
```

### **2. Documentar Arquitetura de Segurança**
```bash
# Prompt para Amazon Q:
"Create a detailed security architecture diagram for this ECS Fargate deployment, highlighting security boundaries, IAM roles, and network security"
```

### **3. Visualizar Pipeline de Deploy**
```bash
# Prompt para Amazon Q:
"Generate a flow diagram showing the complete CI/CD pipeline from GitHub Actions to ECS deployment, including all AWS services involved"
```

## 🛠️ **Troubleshooting**

### **Problema: Credenciais AWS não encontradas**
```bash
# Verificar variáveis de ambiente
env | grep AWS

# Configurar manualmente
aws configure
```

### **Problema: MCP servers não funcionando**
```bash
# Reconfigurar MCP
/usr/local/bin/setup-mcp.sh

# Verificar instalação
which mcp-server-aws-diagram
which mcp-server-aws-docs
```

### **Problema: Amazon Q não responde**
```bash
# Verificar conectividade
curl -I https://q.amazonaws.com

# Reiniciar Amazon Q
q dev --reset
```

## 📚 **Referências**

- [Amazon Q Developer CLI](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/)
- [MCP Server AWS Diagram](https://github.com/aws-community/mcp-server-aws-diagram)
- [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest)

## 🔐 **Segurança**

⚠️ **IMPORTANTE:**
- Nunca commite o arquivo `.env` com credenciais
- Use credenciais com permissões mínimas necessárias
- Para produção, prefira IAM roles ou AWS SSO
- Monitore o uso das credenciais no CloudTrail

---

**Criado por:** SRM Soluções  
**Versão:** 1.0  
**Data:** $(date)