# Azure Enterprise Landing Zone - Terraform & Ansible

A production-ready Azure infrastructure deployment demonstrating Infrastructure as Code (IaC) best practices using Terraform, configuration management with Ansible, and secure remote access via Azure Bastion.

![Architecture Diagram](diagrams/architecture-overview.png)

## 🎯 Project Overview

This project showcases the deployment of a complete Azure enterprise landing zone following Microsoft Cloud Adoption Framework (CAF) principles with:

- **Infrastructure as Code** with Terraform
- **Configuration Management** with Ansible
- **Network Security** with NSGs and Route Tables
- **Secure Access** with Azure Bastion
- **Governance** with Management Groups and RBAC
- **Cost Optimization** using Azure free tier where possible

## 🏗️ Architecture

### Management Group Hierarchy
```
DSL (Root)
├── Platform
│   ├── Connectivity
│   ├── Identity
│   ├── Management
│   └── Security
└── Landing-Zones
    ├── Corp
    └── Online
```

### Network Topology
- **8 Virtual Networks** with /22 CIDR blocks
- **Hub-Spoke architecture** ready for VNet peering
- **Network Security Groups** with baseline rules
- **Route Tables** for custom routing
- **Azure Bastion** for secure RDP/SSH access

### Compute Resources
- **Windows Server 2025** virtual machines
- **Automated configuration** via Ansible
- **Golden image** creation workflow
- **RBAC** via Azure AD Security Groups

## 🚀 Quick Start

### Prerequisites
- Azure subscription
- Terraform >= 1.5.0
- Ansible >= 2.9
- Azure CLI
- Git

### 1. Clone Repository
```bash
git clone https://github.com/YOUR_USERNAME/azure-terraform-ansible-infrastructure.git
cd azure-terraform-ansible-infrastructure
```

### 2. Configure Azure Authentication
```bash
az login
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

### 3. Deploy Infrastructure

#### Step 1: Backend Setup
```bash
cd terraform/00-backend-setup
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values
terraform init
terraform apply
```

#### Step 2: Management Groups
```bash
cd ../01-management-groups
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars
terraform init
terraform apply
```

#### Step 3: Security Groups
```bash
cd ../02-aad-security-groups
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
```

#### Step 4: Resource Groups
```bash
cd ../03-resource-groups
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
```

#### Step 5: Networking
```bash
cd ../04-networking
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
```

#### Step 6: Virtual Machines
```bash
cd ../05-compute-vm
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars - set admin_password
terraform init
terraform apply
```

### 4. Configure with Ansible

#### Setup Ansible VM
```bash
cd ../../ansible
chmod +x scripts/setup-ansible-vm.sh
./scripts/setup-ansible-vm.sh
```

#### Configure Inventory
```bash
cp inventory.ini.example inventory.ini
# Edit inventory.ini with VM details from Terraform output
```

#### Test Connection
```bash
ansible-playbook -i inventory.ini playbooks/00-test-connection.yml
```

#### Deploy Configuration
```bash
ansible-playbook -i inventory.ini playbooks/01-windows-baseline.yml
ansible-playbook -i inventory.ini playbooks/02-install-iis.yml
```

## 📊 Features Demonstrated

### Terraform
- ✅ Remote state management (Azure Storage)
- ✅ Modular infrastructure design
- ✅ Resource dependencies and data sources
- ✅ Output values for cross-module references
- ✅ Variable management and .tfvars
- ✅ Azure provider configuration
- ✅ Custom scripts via VM extensions

### Ansible
- ✅ Windows management with WinRM
- ✅ Inventory management
- ✅ Playbook organization
- ✅ Role-based configuration
- ✅ Variable management (group_vars, host_vars)
- ✅ Idempotent deployments
- ✅ Windows features and applications

### Azure Services
- ✅ Management Groups
- ✅ Azure AD Security Groups
- ✅ Resource Groups
- ✅ Virtual Networks (VNets)
- ✅ Subnets
- ✅ Network Security Groups (NSGs)
- ✅ Route Tables
- ✅ Public IPs
- ✅ Network Interfaces
- ✅ Windows Virtual Machines
- ✅ Managed Disks
- ✅ Azure Bastion (optional)
- ✅ VM Extensions

### DevOps Best Practices
- ✅ Infrastructure as Code
- ✅ Version control with Git
- ✅ Modular and reusable code
- ✅ Documentation
- ✅ Secrets management (not hardcoded)
- ✅ State file isolation
- ✅ Cost optimization
- ✅ Security hardening

## 💰 Cost Analysis

| Component | Monthly Cost | Notes |
|-----------|--------------|-------|
| Management Groups | $0 | Free |
| Resource Groups | $0 | Free |
| Security Groups | $0 | Free |
| VNets & Subnets | $0 | Free |
| NSGs | $0 | Free |
| Route Tables | $0 | Free |
| VM (D2s_v3) | ~$96 | 2 vCPU, 8 GB RAM |
| Managed Disk (127 GB) | ~$15 | Standard HDD |
| Public IP | ~$4 | Static IP |
| Bandwidth | ~$0 | 15 GB free tier |
| **Total** | **~$115/month** | **Production-ready** |

**Cost Optimization:**
- Use Azure free tier where possible
- Deallocate VMs when not in use
- Use Standard HDD for non-production
- Reserved instances for 1-3 year commitments

See [COST-ANALYSIS.md](COST-ANALYSIS.md) for detailed breakdown.

## 📖 Documentation

- [Getting Started](docs/01-getting-started.md)
- [Management Groups Setup](docs/02-management-groups.md)
- [Networking Configuration](docs/03-networking.md)
- [Compute Deployment](docs/04-compute.md)
- [Ansible Configuration](docs/05-ansible-configuration.md)

## 🏛️ Architecture Decisions

### Why Management Groups?
Provides governance at scale with policy and RBAC inheritance across multiple subscriptions.

### Why Hub-Spoke Network?
Centralized security and connectivity management with isolated workload environments.

### Why Ansible for Windows?
Idempotent configuration management, version-controlled infrastructure state, and repeatable deployments.

### Why Azure Bastion?
Secure RDP/SSH access without exposing VMs to the internet, no need for jump boxes.

## 🔐 Security Considerations

- **No hardcoded secrets** - Use environment variables or Azure Key Vault
- **NSG rules** restrict traffic to specific IPs
- **RBAC** via Azure AD Security Groups
- **WinRM over HTTPS** for Ansible connections
- **Bastion** for secure remote access
- **Managed identities** where applicable

## 🧪 Testing
```bash
# Validate Terraform configurations
cd terraform/01-management-groups
terraform validate

# Test Ansible connectivity
cd ../../ansible
ansible windows -m win_ping -i inventory.ini

# Run validation script
cd ..
./scripts/validate.sh
```

## 🧹 Cleanup

To destroy all resources:
```bash
# Automated cleanup
./scripts/cleanup.sh

# Manual cleanup (reverse order of creation)
cd terraform/05-compute-vm && terraform destroy
cd ../04-networking && terraform destroy
cd ../03-resource-groups && terraform destroy
cd ../02-aad-security-groups && terraform destroy
cd ../01-management-groups && terraform destroy
```

## 📚 Learning Resources

- [Azure Cloud Adoption Framework](https://docs.microsoft.com/azure/cloud-adoption-framework/)
- [Terraform Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Ansible Windows Documentation](https://docs.ansible.com/ansible/latest/os_guide/windows_usage.html)
- [Azure Bastion](https://docs.microsoft.com/azure/bastion/bastion-overview)

## 🤝 Contributing

This is a portfolio project, but suggestions and improvements are welcome!

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📝 License

MIT License - see [LICENSE](LICENSE) file for details.


## 🙏 Acknowledgments

- Microsoft Cloud Adoption Framework
- HashiCorp Terraform
- Ansible Community
- Azure Documentation

---

**⭐ If you found this project helpful, please give it a star!**