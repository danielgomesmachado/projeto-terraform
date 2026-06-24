# ============================================================
# providers.tf
# Define qual versão do Terraform e dos providers será usada.
# Separar aqui evita poluir o main.tf com configurações técnicas.
# ============================================================

terraform {
  # Trava a versão mínima do Terraform para evitar incompatibilidades
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0" # Aceita qualquer 5.x, mas não 6.x
    }
  }
}

# ============================================================
# Provider AWS apontando para o LocalStack (ambiente local).
# Em produção, remover os endpoints e as credenciais falsas,
# e deixar o provider autenticar via variáveis de ambiente
# ou IAM Role.
# ============================================================
provider "aws" {
  region     = var.aws_region
  access_key = "test" # Credencial falsa exigida pelo LocalStack
  secret_key = "test" # Credencial falsa exigida pelo LocalStack

  # Desabilita validações que falhariam contra o LocalStack
  skip_credentials_validation = true
  skip_requesting_account_id  = true

  # Redireciona as chamadas de EC2 para o LocalStack em vez da AWS real
  endpoints {
    ec2 = "http://localhost:4566"
  }
}
