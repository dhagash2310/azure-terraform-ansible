# Architecture Documentation

## Overview

This project implements a multi-tier Azure landing zone following Microsoft Cloud Adoption Framework (CAF) best practices.

## Architecture Diagram

![Architecture Overview](diagrams/architecture-overview.png)

## Components

### 1. Management Groups

Organizational hierarchy for governance:
```
DSL (Root)
├── Platform
│   ├── Connectivity - Network infrastructure
│   ├── Identity - Identity services (AD, AAD)
│   ├── Management - Monitoring, backup, automation
│   └── Security - Security services, compliance
└── Landing-Zones
    ├── Corp - Corporate connected applications
    │   ├── Dev-App-01
    │   ├── Test-App-01
    │   └── Production-App-01
    └── Online - Internet-facing applications
        └── Sandbox-01
```

**Benefits:**
- Policy inheritance
- RBAC at scale
- Cost management
- Compliance enforcement

### 2. Network Architecture

**Design Pattern:** Hub-Spoke Topology (Ready for VNet Peering)

**VNets:**
- vnet-conn-bastion-prd-cc-01 (172.18.4.0/22) - Bastion/Hub
- vnet-prd01-prd-cc-01 (172.18.8.0/22) - Production
- vnet-dev01-dev-cc-01 (172.18.12.0/22) - Development
- vnet-test01-test-cc-01 (172.18.16.0/22) - Testing
- vnet-id-dc-prd-cc-01 (172.18.28.0/22) - Identity
- vnet-mgmt-prd-cc-01 (172.18.32.0/22) - Management
- vnet-sec-prd-cc-01 (172.18.36.0/22) - Security
- vnet-sbox01-prd-cc-01 (172.18.40.0/22) - Sandbox

**Security:**
- NSGs on every subnet
- Route tables for custom routing
- No default internet access
- Azure Bastion for secure access

### 3. Compute

**Virtual Machines:**
- Windows Server 2025 Datacenter
- D2s_v3 (2 vCPU, 8 GB RAM)
- Managed disks (Standard HDD)
- Automated WinRM configuration
- Ansible-ready

### 4. Security

**Identity & Access:**
- 54 Azure AD Security Groups
- RBAC assignments at MG, Subscription, and RG levels
- Principle of least privilege

**Network Security:**
- NSG rules restrict traffic by source IP
- WinRM over HTTPS only
- RDP access via Bastion

## Data Flow

### VM Deployment Flow
```
Developer → Terraform → Azure → VM Created → Custom Script Extension → WinRM Configured
```

### Configuration Flow
```
Ansible Controller → WinRM (5986) → Windows VM → Applications Installed
```

### Access Flow
```
Admin → Azure Bastion → RDP/SSH → Virtual Machine
```

## Disaster Recovery

- State files stored in Azure Storage (geo-redundant)
- Infrastructure fully codified (can be rebuilt)
- Ansible playbooks version controlled
- Golden images for rapid deployment

## Scalability

- Add subscriptions under Management Groups
- Deploy new VNets for workload isolation
- VNet peering for connectivity
- Load balancers for application scaling

## Cost Optimization

- Use free tier resources where possible
- Standard HDD for non-production
- Deallocate VMs when not needed
- Right-size VMs based on usage

## Future Enhancements

- [ ] VNet Peering (Hub-Spoke)
- [ ] Azure Firewall for centralized security
- [ ] Azure Policy assignments
- [ ] Log Analytics workspace
- [ ] Azure Backup
- [ ] Azure Site Recovery
- [ ] Application Gateway
- [ ] Azure DevOps CI/CD integration