locals {
  # --- Identificação ---
  project_name = "lab"
  environment  = "dev"
  name         = "${local.project_name}-${local.environment}"

  # --- AWS ---
  region  = "us-east-1"
  profile = "meu-profile-aws"

  # --- Rede ---
  vpc_cidr = "10.0.0.0/16"

  # Quantidade de AZs a utilizar: 1, 2 ou 3
  # Altere apenas este valor — as listas abaixo serão cortadas automaticamente
  az_count = 2

  # Todas as AZs disponíveis na região (máximo 3)
  # O slice() abaixo seleciona apenas as primeiras `az_count`
  _all_azs = [
    "${local.region}a",
    "${local.region}b",
    "${local.region}c",
  ]

  # Subnets públicas — uma por AZ (mantenha ao menos `az_count` entradas)
  _all_public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24",
    "10.0.3.0/24",
  ]

  # Subnets privadas — uma por AZ (mantenha ao menos `az_count` entradas)
  _all_private_subnets = [
    "10.0.11.0/24",
    "10.0.12.0/24",
    "10.0.13.0/24",
  ]

  # Valores efetivos — derivados automaticamente de az_count
  azs             = slice(local._all_azs, 0, local.az_count)
  public_subnets  = slice(local._all_public_subnets, 0, local.az_count)
  private_subnets = slice(local._all_private_subnets, 0, local.az_count)

  # --- Tags comuns ---
  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "terraform"
  }
}
