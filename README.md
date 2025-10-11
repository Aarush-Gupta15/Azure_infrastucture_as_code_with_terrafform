# Azure Terraform Modular Infrastructure

This repository provisions a modular, production-ready Azure infrastructure using Terraform. It supports multiple environments (dev, staging, prod), secure SSL via Azure Key Vault, Dockerized NGINX, and automated CI/CD with Azure Pipelines and Jenkins.

## Structure

- `environments/` — Per-environment configs (dev, staging, prod)
  - `main.tf`, `variables.tf`, `outputs.tf`, `local.tf`, `*.tfvars`
- `modules/` — Reusable Terraform modules
  - `compute/`, `networking/`, `nginx/`, `loadbalancer/`, `keyvault/`
- `Jenkinsfile` — Jenkins pipeline for all environments
- `azure-pipelines.yml` — Azure DevOps pipeline for all environments
- `versions.tf` — Provider and Terraform version constraints
- `.gitignore` — Standard ignores for Terraform and sensitive files

## Environments

Each environment folder contains all files needed for isolated deployments. Use `terraform plan -var-file=dev.tfvars` (or `staging.tfvars`, `prod.tfvars`) for environment-specific values.

## SSL & Key Vault

SSL certificates are provisioned and stored in Azure Key Vault. The Key Vault is created and managed by Terraform, and access is granted to the Terraform user and services (e.g., Application Gateway, Load Balancer).

## Load Balancer & Backends

The load balancer module automatically registers backend NICs for VMs (e.g., NGINX) and supports health probes and rules.

## NGINX & Docker

The NGINX module provisions a VM, installs Docker, and runs NGINX as a container. Ports and image can be customized per environment.

## CI/CD

- **Azure Pipelines**: Multi-environment plan/apply with manual approvals.
- **Jenkins**: Parameterized pipeline for dev, staging, and prod.

## Getting Started

1. Clone the repo and configure your Azure credentials.
2. Edit `*.tfvars` and `local.tf` in each environment as needed.
3. Run:
   ```sh
   cd environments/dev
   terraform init
   terraform plan -var-file=dev.tfvars
   terraform apply -var-file=dev.tfvars
   ```
4. Use the pipelines for automated deployments.

## Security

- Never commit secrets or state files.
- Use Key Vault for all sensitive data.

## .gitignore

See `.gitignore` for recommended exclusions.

---
