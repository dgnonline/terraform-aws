module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.6"

  name = local.name
  cidr = local.vpc_cidr

  # Duas AZs
  azs             = local.azs
  public_subnets  = local.public_subnets
  private_subnets = local.private_subnets

  # DNS
  enable_dns_hostnames = true
  enable_dns_support   = true

  # Internet Gateway é criado automaticamente quando há public_subnets

  # NAT Gateway
  # single_nat_gateway = true     → 1 NAT GW compartilhado (menor custo, sem HA)
  # one_nat_gateway_per_az = true → 1 NAT GW por AZ (HA real, custo * az_count)
  # Recomendação: single=true em dev/homolog, one_per_az=true em produção
  enable_nat_gateway     = true
  single_nat_gateway     = true
  one_nat_gateway_per_az = false

  # Tags específicas de subnet — úteis para autodiscovery (ex.: EKS)
  public_subnet_tags = {
    "subnet/type" = "public"
  }

  private_subnet_tags = {
    "subnet/type" = "private"
  }

  tags = local.common_tags
}
