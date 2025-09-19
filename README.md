# TSJ - Ambiente de Homologação (Terraform)

Este projeto provisiona um ambiente de homologação completo para o sistema CRM da TSJ usando Terraform.

## Arquitetura

- **VPC** com subnets públicas e privadas
- **Application Load Balancer** para distribuição de tráfego
- **EC2 Auto Scaling Group** com instâncias t3.large
- **RDS Aurora PostgreSQL** cluster dedicado
- **NAT Gateway** para acesso à internet das instâncias privadas

## Recursos Provisionados

### Rede
- VPC (10.0.0.0/16)
- 2 Subnets públicas (10.0.1.0/24, 10.0.2.0/24)
- 2 Subnets privadas (10.0.10.0/24, 10.0.20.0/24)
- Internet Gateway
- NAT Gateway
- Route Tables

### Computação
- Application Load Balancer
- Launch Template com t3.large
- Auto Scaling Group (min: 1, max: 2)
- Security Groups

### Banco de Dados
- Aurora PostgreSQL Cluster
- Instância db.t4g.medium
- Subnet Group
- Backup automático (7 dias)

## Pré-requisitos

1. **Terraform** >= 1.0 instalado
2. **AWS CLI** configurado
3. **Credenciais AWS** com permissões adequadas

## Como Usar

### 1. Clonar e configurar
```bash
cd /home/hpiloto/projetos/tsj-homologacao-terraform
```

### 2. Editar variáveis
Edite o arquivo `terraform.tfvars` com suas configurações:
```bash
nano terraform.tfvars
```

### 3. Inicializar Terraform
```bash
terraform init
```

### 4. Planejar deployment
```bash
terraform plan
```

### 5. Aplicar configuração
```bash
terraform apply
```

### 6. Destruir recursos (quando necessário)
```bash
terraform destroy
```

## Variáveis Importantes

| Variável | Descrição | Padrão |
|----------|-----------|--------|
| `aws_region` | Região AWS | us-east-1 |
| `project_name` | Nome do projeto | tsj-hml |
| `instance_type` | Tipo da instância EC2 | t3.large |
| `db_instance_class` | Classe da instância RDS | db.t4g.medium |
| `db_password` | Senha do banco | (definir no tfvars) |

## Outputs

Após o deployment, você terá acesso a:
- DNS do Load Balancer
- Endpoint do RDS
- ID da VPC
- IP público do NAT Gateway

## Custos Estimados

- **EC2 t3.large**: ~$60/mês
- **ALB**: ~$22/mês
- **RDS Aurora t4g.medium**: ~$45/mês
- **EBS 50GB**: ~$5/mês
- **NAT Gateway**: ~$32/mês
- **Total**: ~$164/mês

## Segurança

- Instâncias EC2 em subnets privadas
- RDS isolado em subnets privadas
- Security Groups restritivos
- Acesso SSH apenas via VPC

## Monitoramento

Recomenda-se adicionar:
- CloudWatch dashboards
- Alarmes de CPU e memória
- Log Groups para aplicação
- SNS para notificações
