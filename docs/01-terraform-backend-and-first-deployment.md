
# Phase 1: Terraform Backend and First Azure Deployment

## 1. Objective

Configure Terraform with Azure Blob Storage as a remote backend and deploy the first Azure resource using Infrastructure as Code (IaC).

## 2. Azure Backend Infrastructure

| Component | Configuration |
|---|---|
| Resource Group | rg-hybrid-tfstate |
| Region | Central India |
| Storage Account | sthybridtfstate2026 |
| Storage SKU | Standard_LRS |
| Container | tfstate |
| State File | enterprise-hybrid-network.tfstate |
| Authentication | Microsoft Entra ID |
| RBAC Role | Storage Blob Data Contributor |

## 3. Terraform Configuration

The backend is configured in environments/dev/backend.tf.

- Azure Blob Storage stores the Terraform state remotely.
- Entra ID authentication avoids storing storage account access keys in the configuration.
- Blob lease-based state locking is supported by the AzureRM backend.

## 4. Azure Provider

The AzureRM provider is configured with the target subscription ID.

Provider version constraint: ~> 4.0

## 5. Development Environment

| Setting | Value |
|---|---|
| Environment | dev |
| Region | centralindia |
| Project | enterprise-hybrid-network |
| Resource Group | rg-enterprise-hybrid-dev |

## 6. First Terraform Resource

Created the Azure Resource Group using Terraform.

Resource:
azurerm_resource_group.main

Tags:
- Project: enterprise-hybrid-network
- Environment: dev
- ManagedBy: Terraform

## 7. Validation and Deployment

Commands executed:

    terraform init
    terraform fmt
    terraform validate
    terraform plan
    terraform apply
    terraform state list

Terraform plan:

    Plan: 1 to add, 0 to change, 0 to destroy.

Deployment result:

    Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

## 8. Remote State Verification

Verified the state file in Azure Blob Storage:

    enterprise-hybrid-network.tfstate

Verified Terraform state resource:

    azurerm_resource_group.main

## 9. Outcome

- Azure remote backend initialized successfully.
- Entra ID authentication and Blob RBAC configured.
- First development resource group deployed successfully.
- Remote Terraform state verified in Azure Blob Storage.

## 10. Next Phase

Build reusable Terraform modules and implement the Azure Hub-and-Spoke network architecture.
