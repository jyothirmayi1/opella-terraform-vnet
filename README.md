# 🏗️ Opella Terraform Azure VNet Module

This Terraform module provisions a **Virtual Network (VNet)** in Microsoft Azure along with subnets and related networking resources.  
It is designed to be reusable and extendable for multiple environments — such as `dev`, `staging`, and `prod`.

---

## 📦 Module Structure

opella-terraform-vnet/
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
├── versions.tf
├── envs/
│ ├── dev/
│ │ ├── terraform.tfvars
│ │ └── backend.tf
│ └── prod/
│ ├── terraform.tfvars
│ └── backend.tf
└── README.md


---

## ⚙️ Prerequisites

- **Terraform** ≥ 1.6  
- **Azure CLI** (for authentication)
- **An Azure Subscription**
- **Service Principal** (optional for automation)

---

## 🔐 Authentication with Azure

Before running Terraform, you must authenticate to Azure.

### Option 1: Using Azure CLI
```bash
az login
az account set --subscription "<your-subscription-id>"

Terraform automatically uses these credentials when you run commands.

Option 2: Using a Service Principal

If you’re running Terraform in CI/CD or automation:
az ad sp create-for-rbac --name "terraform-sp" --role="Contributor" --scopes="/subscriptions/<your-subscription-id>"

Then export environment variables:
export ARM_CLIENT_ID="<appId>"
export ARM_CLIENT_SECRET="<password>"
export ARM_SUBSCRIPTION_ID="<subscription>"
export ARM_TENANT_ID="<tenant>"

To initialize and apply:
cd envs/dev
terraform init
terraform plan
terraform apply -auto-approve

| Name         | Description                             |
| ------------ | --------------------------------------- |
| `vnet_id`    | The ID of the created Virtual Network   |
| `vnet_name`  | The name of the created Virtual Network |
| `subnet_ids` | A list of IDs for the created subnets   |


How to Extend for Production

For production environments:

Use a Remote Backend
Configure backend.tf in each environment (e.g., use Azure Storage for state):

Add Network Security Groups (NSGs)
Extend the module to create NSGs and associate them with subnets.

Integrate with CI/CD
Use GitHub Actions, Azure DevOps, or Jenkins to run terraform plan and terraform apply automatically on commits.

Enable Logging and Monitoring
Add diagnostic settings for the VNet to send logs to Log Analytics or a storage account.

