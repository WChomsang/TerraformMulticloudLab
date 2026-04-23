# TerraformMulticloudLab

A laboratory repository for deploying and managing multi-cloud infrastructure using Terraform.

## 📁 Project Structure

```
TerraformMulticloudLab/
├── environment/
│   ├── dev/           # Development environment
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── provider.tf
│   │   ├── outputs.tf
│   │   └── dev.tfvars
│   ├── staging/       # Staging environment
│   └── prod/          # Production environment
└── modules/
    ├── network/       # Network resources (VNet, Subnets)
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    ├── compute/       # Compute resources (VMs)
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── data/          # Data resources (Storage, Databases)
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## 🚀 Prerequisites

Before you begin, ensure you have the following installed:

- **Terraform** >= 1.0 ([Download](https://www.terraform.io/downloads))
- **Azure CLI** ([Download](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli))
- Active **Azure subscription**
- Appropriate Azure permissions to create resources

## 🔐 Authentication

Authenticate to Azure before running Terraform:

```powershell
# Login to Azure
az login

# List available subscriptions
az account list --output table

# Set specific subscription (if needed)
az account set --subscription "your-subscription-id"

# Verify current subscription
az account show
```

## 📋 Usage

### Initialize Terraform

Navigate to the environment directory and initialize:

```powershell
cd environment\dev
terraform init
```

### Plan Deployment

Preview the resources that will be created:

```powershell
terraform plan -var-file="dev.tfvars"
```

### Apply Configuration

Deploy the infrastructure:

```powershell
terraform apply -var-file="dev.tfvars"
```

Type `yes` when prompted to confirm the deployment.

### Verify Deployment

Check the deployed resources:

```powershell
# Using Terraform
terraform show

# Using Azure CLI
az group show --name rg-dev-001
```

### Destroy Resources

When you're done, clean up all resources:

```powershell
terraform destroy -var-file="dev.tfvars"
```

Type `yes` when prompted to confirm the destruction.

## 🏗️ Current Resources

The current **dev** environment deploys:

- **Azure Resource Group** (`rg-dev-001`) in East US region

## 🔧 Customization

### Modify Variables

Edit the `.tfvars` file for your environment:

```hcl
# environment/dev/dev.tfvars
resource_group_name = "rg-dev-001"
location            = "East US"
tags = {
  Environment = "dev"
  ManagedBy   = "Terraform"
}
```

### Add More Resources

To deploy additional resources (networks, VMs, storage), add module references in your `main.tf` file.

Example module configuration:

```hcl
module "network" {
  source              = "../../modules/network"
  vnet_name           = "vnet-dev"
  address_space       = ["10.0.0.0/16"]
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = var.tags
}
```

## 📊 State Management

- Terraform state files are stored locally by default
- **Important**: State files contain sensitive data and should never be committed to Git
- The `.gitignore` file is configured to exclude state files

### Remote State (Recommended for Teams)

For team collaboration, configure remote state in Azure Storage:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "tfstatestorage"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}
```

## 🛡️ Best Practices

1. **Always run `terraform plan`** before `apply`
2. **Use separate workspaces** for dev/staging/prod
3. **Store state remotely** for team collaboration
4. **Never commit `.tfvars` files** with sensitive data
5. **Use variables** instead of hardcoded values
6. **Tag all resources** for cost tracking and management
7. **Lock the provider version** for consistency

## 📚 Additional Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)

## 📝 License

This project is licensed under the terms specified in the LICENSE file.

## 🤝 Contributing

Feel free to submit issues and enhancement requests!
