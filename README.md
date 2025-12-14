DevOps Project
This repository contains Terraform code for provisioning and managing cloud infrastructure. The project is modularized to ensure reusability and maintainability.

Project Structure

terrafrom/
├── backend.tf          # Backend configuration for Terraform state
├── main.tf             # Main entry point for Terraform resources
├── output.tf           # Outputs for Terraform resources
├── providers.tf        # Provider configurations
├── variables.tf        # Input variables for the project
├── terrafrom-dev.tfvars # Dev var file
├── terrafrom-prod.tfvars # prod var file
├── modules/            # Reusable Terraform modules
│   ├── acr/            # Azure Container Registry module
│   ├── aks/            # Azure Kubernetes Service module
│   ├── keyvault/       # Azure Key Vault module
│   ├── log-analytics/  # Log Analytics module
│   ├── network/        # Networking module
│   ├── resource-group/ # Resource Group module
│   └── identity/       # Managed identity module