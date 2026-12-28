# Azure Storage – Terraform Module

This repository provides a reusable Terraform module to provision and manage Azure Storage infrastructure using Infrastructure as Code (IaC).

The module supports Storage Accounts, Blob Containers, and Blob resources through configurable variables and environment-specific `.tfvars` files.

## Infrastructure Resources

- **Azure Storage Account** – Creates configurable storage accounts.
- **Azure Storage Container** – Provisions blob containers with configurable access levels.
- **Azure Storage Blob** – Creates and manages blob objects.

## Repository Structure

```text
terraform-azure-storage/
│
├── environments/
│   ├── dev/
│   │   ├── data.tf
│   │   ├── main.tf
│   │   ├── variable.tf
│   │   └── dev.tfvars
│   │
│   └── qa/
│       ├── data.tf
│       ├── main.tf
│       ├── variable.tf
│       └── qa.tfvars
│
├── modules/
│   └── azure_storage/
│       ├── data.tf
│       ├── main.tf
│       └── variable.tf
│
└── README.md
```

## Module Features

- Reusable and configurable Terraform module.
- Multiple Storage Account provisioning using `for_each`.
- Blob Container management.
- Blob object management.
- Environment-based configuration.
- Separate Dev and QA environments.
- User-defined infrastructure through `.tfvars` files.
- No project-specific resource configuration hardcoded in the module.

## Configuration

Define infrastructure values in the respective environment `.tfvars` file.

Users can customize:

- Storage Account name and location.
- Account tier and replication type.
- Container name and access type.
- Blob name, type, and source file path.

The module can be reused across different projects and environments by changing only the configuration values.

## Deployment

Navigate to the required environment directory.

**Development Environment**

```bash
cd environments/dev
terraform init
terraform validate
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

**QA Environment**

```bash
cd environments/qa
terraform init
terraform validate
terraform plan -var-file="qa.tfvars"
terraform apply -var-file="qa.tfvars"
```

## Prerequisites

- Microsoft Azure subscription.
- Terraform CLI installed.
- AzureRM Terraform provider.
- Authenticated Azure account with appropriate permissions.
- Required local blob source files.

## Best Practices

- Keep reusable infrastructure logic inside the modules directory.
- Maintain separate configurations for each environment.
- Store environment-specific values in `.tfvars` files.
- Avoid committing credentials and sensitive information.
- Use private containers unless public access is required.
- Review Terraform plans before applying changes.

## Technologies Used

- Microsoft Azure
- Terraform
- AzureRM Provider
- Infrastructure as Code (IaC)
- Git & GitHub

## Author

**Sharanjeet Kaur**
