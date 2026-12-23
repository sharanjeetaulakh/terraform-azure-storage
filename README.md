# Terraform Azure Storage

Reusable Terraform implementation for provisioning and managing Azure Storage infrastructure using Infrastructure as Code (IaC).

## Overview

This repository contains Terraform configurations for deploying Azure Storage Accounts, Blob Containers, and Blob Storage resources through reusable and modular infrastructure code.

Environment-specific configurations can be maintained independently based on project requirements.

## Azure Resources

| Resource | Terraform Resource |
|---|---|
| Storage Account | `azurerm_storage_account` |
| Storage Container | `azurerm_storage_container` |
| Storage Blob | `azurerm_storage_blob` |

## Repository Structure

```text
terraform-azure-storage/
│
├── modules/
│   └── azurerm_storage/
│       ├── storage_account.tf
│       ├── container.tf
│       ├── blob.tf
│       ├── variable.tf
│       └── output.tf
│
├── environment/
│   ├── dev/
│   ├── qa/
│   └── prod/
│
├── .gitignore
└── README.md
```

## Deployment Workflow

1. Configure Azure authentication.
2. Navigate to the required environment directory.
3. Update environment-specific variable values.
4. Initialize Terraform.
5. Validate the configuration.
6. Review the execution plan.
7. Deploy Azure Storage infrastructure.

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

## Technology Stack

- Microsoft Azure
- Terraform
- AzureRM Provider
- Infrastructure as Code (IaC)
- Git and GitHub

## Best Practices

- Use reusable Terraform modules.
- Maintain separate environment configurations.
- Use variables for resource customization.
- Follow Azure naming conventions.
- Enable appropriate storage security settings.
- Protect storage access keys and sensitive values.
- Use remote state management.
- Never commit Terraform state files or secrets.

## Objective

To provision scalable, secure, and reusable Azure Storage infrastructure using Terraform, supporting consistent deployments across multiple environments.

---

**Maintained by:** [@sharanjeetaulakh](https://github.com/sharanjeetaulakh)
