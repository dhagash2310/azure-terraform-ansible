# Ansible Configuration

Automates Windows Server configuration.

## Setup

```bash
# Install dependencies
./scripts/setup-ansible-vm.sh

# Configure inventory
cp inventory.ini.example inventory.ini
# Edit with your VM IPs and credentials

# Test
ansible-playbook -i inventory.ini playbooks/00-test-connection.yml
```

## Playbooks

- `00-test-connection.yml` - Test WinRM connectivity
- `01-windows-baseline.yml` - Base configuration
- `02-install-applications.yml` - Install apps via Chocolatey

## Variables

Edit `group_vars/windows.yml` for:
- Chocolatey packages
- Windows features
- Firewall rules
