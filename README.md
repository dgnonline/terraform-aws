# terraform-aws

Repositório de exemplos de infraestrutura AWS com Terraform, organizado por recurso/serviço.

Cada diretório é um módulo independente e pode ser executado separadamente com `terraform init`, `terraform plan` e `terraform apply`.

---

## Estrutura

```
terraform-aws/
└── vpc/          # VPC com subnets públicas e privadas, IGW e NAT Gateway
```

---

## Exemplos disponíveis

### vpc

Cria uma VPC completa usando o módulo oficial [`terraform-aws-modules/vpc/aws`](https://github.com/terraform-aws-modules/terraform-aws-vpc), com:

- Subnets públicas e privadas em 2 AZs
- Internet Gateway
- NAT Gateway (single, para reduzir custo em ambientes não-produtivos)
- DNS habilitado
- Tags padronizadas por projeto e ambiente

---

## Como usar

```bash
cd <diretório-do-recurso>

# Inicializa providers e módulos
terraform init

# Visualiza o que será criado
terraform plan

# Aplica a infraestrutura
terraform apply
```

---

## Pré-requisitos

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.5.0
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) configurado com um profile válido
- Permissões suficientes na conta AWS para criar os recursos

---

## Convenções

| Item | Padrão |
|---|---|
| Nome dos recursos | `<project_name>-<environment>` |
| Variáveis de configuração | Centralizadas em `locals.tf` |
| Tags obrigatórias | `Project`, `Environment`, `ManagedBy` |
| Estado Terraform | Não versionado (ver `.gitignore`) |

---

## Contribuindo

Novos exemplos devem ser adicionados como diretórios independentes na raiz do repositório, seguindo a mesma estrutura de arquivos:

```
<recurso>/
├── locals.tf
├── main.tf
├── outputs.tf
├── provider.tf
└── versions.tf
```
