# Threat Model

## Threat: Unauthorized Network Access
Mitigation:
- Hub and spoke segmentation
- Azure Firewall controlling all traffic
- NSGs applied to subnets

## Threat: Public Exposure of Services
Mitigation:
- Private endpoints for Storage and Key Vault
- Private DNS zones for internal resolution
- No public IPs on workloads

## Threat: Misconfigured Resources
Mitigation:
- Azure Policy assignments enforce secure configurations
- Terraform ensures consistent deployment

## Threat: Lateral Movement
Mitigation:
- Segmented networks
- Firewall rules restricting east-west traffic
- Diagnostic logs for detection
