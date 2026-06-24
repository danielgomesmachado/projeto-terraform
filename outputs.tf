# ==============================================================================================
# outputs.tf
# Exibe informações úteis após o terraform apply.
# Outputs também permitem que outros módulos Terraform consumam valores deste módulo no futuro.
# ==============================================================================================

output "instance_id" {
  description = "ID da instância EC2 criada"
  value       = aws_instance.linux.id
}

output "instance_type" {
  description = "Tipo da instância EC2 criada"
  value       = aws_instance.linux.instance_type
}
