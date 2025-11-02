# 📚 Documentação de Arquitetura - SRM Soluções

Este diretório contém toda a documentação de arquitetura do projeto SRM Soluções, incluindo diagramas, decisões arquiteturais e guias de implementação.

## 📁 Estrutura

```
docs/
├── README.md                           # Este arquivo
├── architecture-diagrams-guide.md     # Guia principal de diagramas
├── amazon-q-cli-guide.md              # Guia do Amazon Q CLI
├── setup-amazon-q.md                  # Setup e configuração
├── diagrams/                          # Diagramas SVG gerados
│   ├── current-ecs-architecture.svg
│   ├── future-serverless-architecture.svg
│   ├── cicd-pipeline.svg
│   ├── security-compliance.svg
│   └── network-topology.svg
├── architecture-decisions/            # ADRs (Architecture Decision Records)
│   ├── adr-001-containerization.md
│   ├── adr-002-ecs-vs-lambda.md
│   └── adr-003-networking-strategy.md
└── scripts/                          # Automação
    ├── generate-diagrams.sh
    └── validate-architecture.sh
```

## 🎯 Quick Start

### 1. Gerar Diagramas com Amazon Q

```bash
# Usar Amazon Q CLI integrado no projeto
cd amazon-q-cli
cargo run --bin chat_cli

# Ou usar Amazon Q instalado globalmente
q --version

# Fazer login
q login

# Configurar MCP servers
cat > ~/.aws/amazonq/mcp.json << EOF
{
  "mcpServers": {
    "aws-diagram": {
      "command": "awslabs.aws-diagram-mcp-server",
      "args": []
    },
    "aws-documentation": {
      "command": "awslabs.aws-documentation-mcp-server", 
      "args": []
    }
  }
}
EOF

# Iniciar chat e usar os prompts do guia
q chat
```

### 2. Usar Prompts Prontos

Copie os prompts do arquivo `architecture-diagrams-guide.md` para gerar:
- ✅ Arquitetura atual (ECS + ALB)
- ✅ Arquitetura futura (Serverless)
- ✅ Pipeline CI/CD
- ✅ Segurança e Compliance

### 3. Validar Documentação

```bash
# Verificar links
./scripts/validate-architecture.sh

# Gerar todos os diagramas
./scripts/generate-diagrams.sh
```

## 📊 Diagramas Disponíveis

| Diagrama | Descrição | Status |
|----------|-----------|--------|
| `current-ecs-architecture.svg` | Arquitetura atual com ECS Fargate | 🟡 Pendente |
| `future-serverless-architecture.svg` | Evolução para serverless | 🟡 Pendente |
| `cicd-pipeline.svg` | Pipeline CI/CD completo | 🟡 Pendente |
| `security-compliance.svg` | Camadas de segurança | 🟡 Pendente |
| `network-topology.svg` | Topologia de rede | 🟡 Pendente |

**Legenda**: 🟢 Atualizado | 🟡 Pendente | 🔴 Desatualizado

## 📝 ADRs (Architecture Decision Records)

### Índice de Decisões

| ADR | Título | Status | Data |
|-----|--------|--------|------|
| [ADR-001](./architecture-decisions/adr-001-containerization.md) | Estratégia de Containerização | ✅ Aceito | 2025-11-02 |
| [ADR-002](./architecture-decisions/adr-002-ecs-vs-lambda.md) | ECS vs Lambda para Frontend | ✅ Aceito | 2025-11-02 |
| [ADR-003](./architecture-decisions/adr-003-networking-strategy.md) | Estratégia de Networking | ✅ Aceito | 2025-11-02 |

### Próximas Decisões
- ADR-004: Estratégia de Observabilidade
- ADR-005: Backup e Disaster Recovery
- ADR-006: Segurança e Compliance

## 🛠️ Ferramentas Utilizadas

### Geração de Diagramas
- **Amazon Q Developer CLI**: IA para geração automática
- **AWS Diagram MCP Server**: Ícones e padrões oficiais
- **AWS Documentation MCP**: Validação de melhores práticas

### Documentação
- **Markdown**: Formato padrão
- **Mermaid**: Diagramas inline (backup)
- **PlantUML**: Diagramas as code (alternativa)

## 🔄 Processo de Atualização

### 1. Mudanças na Arquitetura
1. Criar/atualizar ADR relevante
2. Regenerar diagramas afetados
3. Revisar documentação
4. Commit e PR para review

### 2. Review de Documentação
- **Frequência**: Mensal
- **Responsável**: Arquiteto de Soluções
- **Critério**: Alinhamento com implementação

### 3. Versionamento
- Usar tags Git para versões principais
- Incluir data nos nomes de arquivo
- Manter histórico de mudanças

## 🎯 Casos de Uso

### Para Desenvolvedores
```bash
# Entender arquitetura atual
open docs/diagrams/current-ecs-architecture.svg

# Consultar decisões técnicas
grep -r "performance" docs/architecture-decisions/

# Planejar mudanças
cat docs/architecture-decisions/adr-002-ecs-vs-lambda.md
```

### Para Product Managers
```bash
# Visão geral da arquitetura
open docs/diagrams/current-ecs-architecture.svg

# Entender custos e trade-offs
grep -A5 "Custos" docs/architecture-decisions/*.md

# Pipeline de entrega
open docs/diagrams/cicd-pipeline.svg
```

### Para Stakeholders
```bash
# Apresentação executiva
open docs/diagrams/future-serverless-architecture.svg

# Segurança e compliance
open docs/diagrams/security-compliance.svg

# ROI de decisões técnicas
grep -A10 "Consequências" docs/architecture-decisions/*.md
```

## 📋 Checklist de Qualidade

### Diagramas
- [ ] Ícones oficiais AWS utilizados
- [ ] Legendas claras e objetivas
- [ ] Fluxo de dados indicado
- [ ] Múltiplas AZs representadas
- [ ] Segurança visível

### ADRs
- [ ] Contexto bem definido
- [ ] Alternativas consideradas
- [ ] Trade-offs documentados
- [ ] Implementação detalhada
- [ ] Critérios de review definidos

### Documentação
- [ ] Links funcionais
- [ ] Exemplos práticos
- [ ] Comandos testados
- [ ] Versionamento adequado
- [ ] Review realizado

## 🚀 Próximos Passos

### Curto Prazo (1-2 semanas)
1. Gerar todos os diagramas pendentes
2. Implementar script de validação
3. Configurar Q CLI no CI/CD
4. Criar templates reutilizáveis

### Médio Prazo (1-2 meses)
1. Automatizar geração de diagramas
2. Integrar com processo de PR
3. Criar dashboard de arquitetura
4. Treinar equipe no processo

### Longo Prazo (3-6 meses)
1. Implementar arquitetura evolutiva
2. Métricas de qualidade da documentação
3. Compliance automatizado
4. Arquitetura as Code completa

## 🔗 Referências

### Documentação AWS
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)
- [AWS Architecture Center](https://aws.amazon.com/architecture/)
- [AWS Solutions Library](https://aws.amazon.com/solutions/)

### Ferramentas
- [Amazon Q Developer CLI](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/)
- [AWS Diagram MCP Server](https://github.com/awslabs/aws-diagram-mcp-server)
- [C4 Model](https://c4model.com/)

### Metodologias
- [Architecture Decision Records](https://adr.github.io/)
- [Evolutionary Architecture](https://evolutionaryarchitecture.com/)
- [ThoughtWorks Tech Radar](https://www.thoughtworks.com/radar)

## 🤖 Amazon Q CLI Integrado

Este projeto inclui uma versão completa do Amazon Q CLI na pasta `/amazon-q-cli/`. Para mais informações:

- **Setup e instalação**: Ver `/amazon-q-cli/README-SRMSOLUCOES.md`
- **Guia de uso**: Ver `amazon-q-cli-guide.md`
- **Configuração**: Ver `setup-amazon-q.md`

### Comandos rápidos:
```bash
# Compilar e executar
cd amazon-q-cli
cargo run --bin chat_cli

# Build para produção
cargo build --release

# Docker
docker build -f ../Dockerfile.aws-tools -t aws-tools .
```

---

**Maintainer**: SRM Soluções Development Team  
**Last Update**: 2025-11-02  
**Version**: 1.0