# Projeto Terraform

Laboratório de estudo de Terraform com LocalStack, simulando provisionamento de infraestrutura AWS em ambiente local, sem custos e sem acesso à nuvem real.

---

## Objetivo

Praticar os conceitos fundamentais de Infrastructure as Code (IaC) com Terraform, incluindo estrutura de arquivos, uso de variáveis, outputs e configuração de providers.

---

## Tecnologias utilizadas

| Ferramenta | Versão | Função |
|---|---|---|
| Terraform | 1.15.5 | Provisionamento de infraestrutura |
| Provider AWS (HashiCorp) | ~> 5.0 | Plugin para recursos AWS |
| LocalStack | 2026.3.0 | Simulação local dos serviços AWS |

---

## Estrutura do projeto

```
terraform-lab/
├── providers.tf    # Configuração do Terraform e do provider AWS
├── variables.tf    # Declaração de variáveis reutilizáveis
├── main.tf         # Definição dos recursos de infraestrutura
├── outputs.tf      # Valores exportados após o apply
└── .gitignore      # Arquivos excluídos do controle de versão
```

---

## O que é provisionado

Uma instância EC2 Linux (`t2.micro`) criada via LocalStack, com as seguintes tags:

```hcl
Name        = "terraform-lab"
Environment = "lab"
ManagedBy   = "terraform"
```

---

## Pré-requisitos

- [Terraform](https://www.terraform.io/downloads) instalado e no PATH do sistema
- [LocalStack](https://docs.localstack.cloud/getting-started/installation/) instalado e em execução

---

## Como executar

**1. Inicie o LocalStack:**
```bash
localstack start
```

**2. Entre na pasta do projeto:**
```bash
cd terraform-lab
```

**3. Inicialize o Terraform (baixa o provider):**
```bash
terraform init
```

**4. Visualize o plano de execução:**
```bash
terraform plan
```

**5. Aplique a infraestrutura:**
```bash
terraform apply
```

Ao final do apply, os outputs exibirão o ID e o tipo da instância criada.

---

## Observações

- As credenciais `access_key` e `secret_key` definidas no `providers.tf` são **fictícias**, exigidas apenas pelo LocalStack. Em produção, a autenticação deve ser feita via variáveis de ambiente ou IAM Role.
- O arquivo `terraform.tfstate` e a pasta `.terraform/` estão no `.gitignore` — o state pode conter dados sensíveis e os providers são regenerados pelo `terraform init`.

---

## Autor

Daniel Gomes Machado é Analista de Operações/Devops na Caixa Econômica Federal. Este repositório faz parte da minha trilha prática de estudos em IaC.

---

## Evidência de execução

![terraform show](assets/terraform-show.png)