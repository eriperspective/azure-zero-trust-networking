# Azure Zero Trust Networking

This project implements a zero trust network architecture in Azure using Terraform. It focuses on secure network segmentation, private endpoints, Azure Firewall, private DNS zones, and Azure Policy enforcement.

## Objectives

- Deploy a hub and spoke virtual network architecture.
- Configure Azure Firewall or NSGs for traffic inspection and control.
- Implement private endpoints for platform services.
- Configure private DNS zones for name resolution.
- Apply Azure Policy to enforce zero trust standards.
- Enable diagnostic logging for monitoring and auditing.

## Architecture Overview

The deployment includes:

- Hub virtual network with Azure Firewall
- Spoke virtual network for workloads
- Private endpoints for Storage and Key Vault
- Private DNS zones linked to the virtual networks
- Azure Policy assignments for network and resource compliance
- Log Analytics workspace for diagnostics

A diagram is included in the diagrams directory.

## Repository Structure

diagrams/
docs/
terraform/
README.md

## Prerequisites

- Azure CLI
- Terraform

## Deployment

1. Authenticate with Azure CLI.
2. Navigate to the terraform directory.
3. Run `terraform init`.
4. Run `terraform plan` to review changes.
5. Run `terraform apply` to deploy the environment.

## Security Controls Implemented

- Hub and spoke segmentation
- Azure Firewall or NSG-based filtering
- Private endpoints for service isolation
- Private DNS for internal resolution
- Azure Policy for governance
- Diagnostic logging and monitoring

## Documentation

Additional details are available in the docs directory, including security controls, threat model, and design decisions.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.