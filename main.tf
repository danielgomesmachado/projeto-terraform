# =======================================================================================
# main.tf
# Define os recursos de infraestrutura que o Terraform vai criar.
# Mantemos aqui apenas os recursos. Provider e variáveis ficam em seus próprios arquivos.
# =======================================================================================

resource "aws_instance" "linux" {
  # AMI fictícia — o LocalStack aceita qualquer valor aqui
  ami           = "ami-12345678"
  instance_type = var.instance_type

  tags = {
    Name        = var.instance_name
    Environment = "lab"     # Boa prática: identificar o ambiente
    ManagedBy   = "terraform"
  }
}
