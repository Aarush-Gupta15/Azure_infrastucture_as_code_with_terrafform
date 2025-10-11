# Azure Terraform Modular Infrastructure

This repository provisions a modular, production-ready Azure infrastructure using Terraform. It supports multiple environments (dev, staging, prod), secure SSL via Azure Key Vault, Dockerized NGINX, and automated CI/CD with Azure Pipelines and Jenkins.

## Structure

```
.
├── .gitignore                # Git ignore rules for Terraform, secrets, and editor files
├── Jenkinsfile               # Jenkins pipeline for multi-environment automation
├── README.md                 # Project documentation and usage instructions
├── azure-pipelines.yml       # Azure DevOps pipeline for CI/CD across all environments
├── versions.tf               # Terraform and provider version constraints
├── environments/             # Per-environment configuration folders
│   ├── dev/                  # Development environment
│   │   ├── backend.tf        # Remote backend config for state storage
│   │   ├── dev.tfvars        # Dev-specific variable overrides
│   │   ├── local.tf          # Local values (e.g., environment name)
│   │   ├── main.tf           # Main environment configuration, wires all modules
│   │   ├── outputs.tf        # Outputs exported from this environment
│   │   └── variables.tf      # Input variables for this environment
│   ├── prod/                 # Production environment
│   │   ├── backend.tf        # Remote backend config for state storage
│   │   ├── local.tf          # Local values (e.g., environment name)
│   │   ├── main.tf           # Main environment configuration, wires all modules
│   │   ├── outputs.tf        # Outputs exported from this environment
│   │   ├── prod.tfvars       # Prod-specific variable overrides
│   │   └── variables.tf      # Input variables for this environment
│   └── staging/              # Staging environment
│       ├── backend.tf        # Remote backend config for state storage
│       ├── local.tf          # Local values (e.g., environment name)
│       ├── main.tf           # Main environment configuration, wires all modules
│       ├── outputs.tf        # Outputs exported from this environment
│       ├── staging.tfvars    # Staging-specific variable overrides
│       └── variables.tf      # Input variables for this environment
├── modules/                  # Reusable Terraform modules
│   ├── compute/              # Compute resources (e.g., VMs)
│   │   ├── main.tf           # Compute resource definitions
│   │   ├── outputs.tf        # Outputs from compute resources
│   │   └── variables.tf      # Input variables for compute module
│   ├── keyvault/             # Azure Key Vault for secrets and SSL
│   │   ├── main.tf           # Key Vault and certificate resources
│   │   ├── outputs.tf        # Outputs from Key Vault
│   │   └── variables.tf      # Input variables for Key Vault module
│   ├── loadbalancer/         # Azure Load Balancer
│   │   ├── main.tf           # Load balancer, rules, and backend associations
│   │   ├── outputs.tf        # Outputs from load balancer
│   │   └── variables.tf      # Input variables for load balancer module
│   ├── networking/           # Virtual network and subnet
│   │   ├── main.tf           # VNet and subnet resources
│   │   ├── outputs.tf        # Outputs from networking
│   │   └── variables.tf      # Input variables for networking module
│   └── nginx/                # NGINX VM with Docker
│       ├── main.tf           # VM, Docker install, and NGINX container
│       ├── outputs.tf        # Outputs from NGINX module
│       └── variables.tf      # Input variables for NGINX module
```

## Environments

Each environment (`dev`, `staging`, `prod`) is fully isolated and contains everything needed for independent deployments. This includes:

- **backend.tf**: Configures remote state storage (e.g., Azure Storage Account) for safe, collaborative state management.
- **local.tf**: Defines local values such as the environment name, which can be used for tagging and logic.
- **main.tf**: The main entry point for the environment, wiring together all modules (compute, networking, nginx, loadbalancer, keyvault, etc.) and passing environment-specific variables.
- **variables.tf**: Declares all input variables for the environment, with defaults or required values.
- **outputs.tf**: Exports key outputs (e.g., public IPs, URLs, resource IDs) for use in automation or documentation.
- **dev.tfvars / staging.tfvars / prod.tfvars**: Variable override files for each environment, allowing you to customize settings (like VM size, VNet CIDR, ports, etc.) without changing code.

This structure allows you to:

- Deploy, update, or destroy each environment independently
- Use different settings, secrets, and backends per environment
- Safely collaborate with remote state and clear separation

## Modules

Modules are reusable building blocks for your infrastructure. Each module encapsulates a specific resource or set of resources (e.g., compute, networking, load balancer, key vault, nginx) and exposes variables and outputs for easy integration.

- **compute/**: Defines Azure VMs and related resources
- **networking/**: Provisions VNets and subnets
- **nginx/**: Deploys a VM, installs Docker, and runs NGINX as a container
- **loadbalancer/**: Sets up Azure Load Balancer, backend pools, and health probes
- **keyvault/**: Provisions Azure Key Vault and SSL certificates

## CI/CD

- **Azure Pipelines**: Multi-environment plan/apply with manual approvals. Each environment is planned and applied independently, with artifacts and approvals for safe changes.
- **Jenkins**: Parameterized pipeline for dev, staging, and prod. Select the environment at build time and control apply with a parameter.

## SSL & Key Vault

SSL certificates are provisioned and stored in Azure Key Vault. The Key Vault is created and managed by Terraform, and access is granted to the Terraform user and services (e.g., Load Balancer). Certificates can be referenced in downstream modules for secure HTTPS.

## Load Balancer & Backends

The load balancer module automatically registers backend NICs for VMs (e.g., NGINX) and supports health probes and rules. This enables scalable, highly available web services.

## NGINX & Docker

The NGINX module provisions a VM, installs Docker, and runs NGINX as a container. Ports and image can be customized per environment. This allows for rapid updates and consistent deployments.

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
