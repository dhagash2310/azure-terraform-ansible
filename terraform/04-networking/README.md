# Networking Infrastructure

8 VNets with subnets, NSGs, and route tables.

## IP Ranges (Updated)

All VNets use **10.100.x.x** range:
- Connectivity: 10.100.0.0/22
- Production: 10.100.4.0/22
- Development: 10.100.8.0/22
- Testing: 10.100.12.0/22
- Identity: 10.100.16.0/22
- Management: 10.100.20.0/22
- Security: 10.100.24.0/22
- Sandbox: 10.100.28.0/22

## DNS Configuration

Set `use_custom_dns = true` in terraform.tfvars after deploying Domain Controllers.

Custom DNS servers: 10.100.16.10, 10.100.16.11

## Deploy

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
```
