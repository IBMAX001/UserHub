@'
# UserHub - Azure VM Infrastructure

This Terraform directory manages the temporary Azure infrastructure
used to deploy UserHub on an Azure Virtual Machine.

## Infrastructure managed here

- Azure Resource Group for UserHub
- Azure Virtual Network and Subnet
- Network Security Group
- Public IP Address
- Network Interface
- Azure Linux Virtual Machine
- VM Managed Identity
- Temporary Key Vault access role assignment
- Automated VM provisioning using cloud-init.yaml

## Automated deployment

The cloud-init.yaml script automates the VM configuration.

It installs the required tools, retrieves application secrets
from Azure Key Vault using the VM Managed Identity, and deploys
UserHub using Docker Compose.

## Deployment commands

Initialize Terraform:

```powershell
terraform init