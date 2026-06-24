# ============================================================
# variables.tf
# Centraliza todos os valores configuráveis do projeto.
# Assim, para mudar região ou tipo de instância, basta alterar aqui sem precisar mexer nos outros arquivos.
# ============================================================

variable "aws_region" {
  description = "Região AWS onde os recursos serão criados"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Tipo da instância EC2"
  type        = string
  default     = "t2.micro"
}

variable "instance_name" {
  description = "Nome da instância EC2 (aplicado via tag)"
  type        = string
  default     = "terraform-lab"
}
