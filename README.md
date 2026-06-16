# 🚀 Desafio Stone - Mensageria SQS com Terraform

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.6-844FBA)](https://www.terraform.io)
[![AWS](https://img.shields.io/badge/AWS-%3E%3D5.0-FF9900)](https://aws.amazon.com)

> **🇧🇷 PT-BR:** Projeto de infraestrutura como código para provisionar um sistema de mensageria escalável na AWS utilizando SQS, Lambda e CloudWatch.
>
> **🇺🇸 EN:** Infrastructure-as-code project to provision a scalable messaging system on AWS using SQS, Lambda, and CloudWatch.

---

## 📋 Tabela de Conteúdos / Table of Contents

- [🇧🇷 Descrição (PT-BR)](#-descrição-pt-br)
- [🇺🇸 Description (EN)](#-description-en)
- [📁 Estrutura / Structure](#-estrutura--structure)
- [🚀 Como usar / How to Use](#-como-usar--how-to-use)
- [🧪 Testes / Tests](#-testes--tests)
- [🔄 Rollback](#-rollback)

---

## 🇧🇷 Descrição (PT-BR)

Este projeto utiliza **Terraform** para provisionar recursos AWS de mensageria:

- **SQS**: Fila principal com DLQ (Dead Letter Queue)
- **Lambda**: Funções producer e consumer para enviar/consumir mensagens
- **CloudWatch**: Dashboard e alarmes para monitoramento
- **SNS**: Notificações por e-mail quando o alarme disparar

### Requisitos

| Ferramenta | Versão |
|------------|--------|
| Terraform  | >= 1.6  |
| AWS CLI    | >= 2.x  |
| Python     | 3.9+    |

---

## 🇺🇸 Description (EN)

This project uses **Terraform** to provision AWS messaging resources:

- **SQS**: Main queue with DLQ (Dead Letter Queue)
- **Lambda**: Producer and consumer functions to send/consume messages
- **CloudWatch**: Dashboard and alarms for monitoring
- **SNS**: Email notifications when alarms trigger

### Requirements

| Tool       | Version |
|------------|---------|
| Terraform  | >= 1.6  |
| AWS CLI    | >= 2.x  |
| Python     | 3.9+    |

---

## 📁 Estrutura / Structure

```plaintext
.
├── project/
│   ├── main.tf                    # Terraform root module
│   ├── variables.tf               # Root variables
│   ├── outputs.tf                 # Root outputs
│   ├── versions.tf                # Provider & Terraform versions
│   ├── terraform.tfvars.example   # Example variables file
│   ├── modules/
│   │   ├── sqs/                   # SQS queue + DLQ module
│   │   ├── cloudwatch/            # CloudWatch monitoring module
│   │   └── lambda/                # Lambda functions source code
│   ├── scripts/
│   │   ├── pre_requisitos.sh      # Install AWS CLI + Terraform
│   │   └── envio_de_mensagem_awscli.sh  # Load test script
│   └── entregaveis/               # Deliverables & analysis
├── docs/
│   └── ARCHITECTURE.md            # Architecture document
└── .gitignore
```

---

## 🚀 Como usar / How to Use

```bash
# 1. Configure AWS credentials
export AWS_PROFILE=your-profile

# 2. Deploy infrastructure
cd project
terraform init
terraform plan
terraform apply

# 3. Send test messages
bash scripts/envio_de_mensagem_awscli.sh
```

---

## 🧪 Testes / Tests

See [project/entregaveis/testes_analises.md](project/entregaveis/testes_analises.md) for detailed test results and analysis.

---

## 🔄 Rollback

```bash
# Destroy all resources
cd project
terraform destroy

# Or destroy specific resources
terraform destroy -target=module.sqs
terraform destroy -target=module.cloudwatch
```
