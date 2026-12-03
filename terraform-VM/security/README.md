@'
# UserHub - Persistent Security Infrastructure

This Terraform directory manages the persistent security resources
used by the UserHub project.

Unlike the other Terraform deployment directories, these resources
are NOT destroyed during daily practice cleanup.

## Infrastructure managed here

- Azure Resource Group: UserHub-Security
- Azure Key Vault: userhub-secrets-ibmax001
- Application secrets:
  - DB-PASSWORD
  - JWT-SECRET

## Purpose

The Key Vault securely stores application credentials used by
UserHub deployments.

Temporary Azure infrastructure, including the VM and future
App Service deployments, retrieves the required secrets from
this Key Vault.

Access is controlled using Azure Role-Based Access Control (RBAC).

## Terraform State

This directory maintains its own independent Terraform state.

Its state must remain separate from the temporary deployment
states located in:

- ../
- ../../terraform-acr-appservice/

## Terraform Commands

Initialize:

```powershell
terraform init