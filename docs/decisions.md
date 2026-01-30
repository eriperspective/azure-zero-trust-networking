# Design Decisions

## Hub and Spoke Architecture
A hub and spoke topology was selected to centralize security controls in the hub while isolating workloads in spokes. This pattern aligns with Azure enterprise-scale architecture guidance.

## Use of Azure Firewall
Azure Firewall provides centralized traffic inspection and outbound control. It supports zero trust principles by ensuring all traffic is explicitly allowed.

## Use of Private Endpoints
Private endpoints ensure that Storage and Key Vault are accessible only through the virtual network. This reduces exposure to the public internet.

## Use of Private DNS Zones
Private DNS zones provide internal name resolution for private endpoints. This ensures that traffic remains inside the virtual network.

## Use of Azure Policy
Azure Policy enforces compliance with zero trust standards. Policies ensure that resources are deployed securely and consistently.

## Use of Terraform
Terraform provides reproducible, version-controlled infrastructure. The configuration is modular and separated into logical files for clarity.
