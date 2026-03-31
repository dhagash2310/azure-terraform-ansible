#!/bin/bash
# Run this on your Ansible VM (9.9.9.9) to configure it for Windows management

echo "=== Setting up Ansible for Windows Management ==="
echo ""

# Update package manager
echo "1. Updating package manager..."
sudo apt update

# Install Python3 and pip
echo "2. Installing Python3 and pip..."
sudo apt install -y python3 python3-pip

# Install Ansible (if not already installed)
echo "3. Installing/Upgrading Ansible..."
sudo apt install -y ansible

# Install WinRM Python library
echo "4. Installing pywinrm for Windows management..."
pip3 install pywinrm
pip3 install pywinrm[credssp]
pip3 install requests-credssp

# Install Ansible Windows collections
echo "5. Installing Ansible Windows collections..."
ansible-galaxy collection install ansible.windows
ansible-galaxy collection install community.windows

# Verify installations
echo ""
echo "=== Verification ==="
echo "Ansible version:"
ansible --version

echo ""
echo "Python version:"
python3 --version

echo ""
echo "Checking WinRM module:"
python3 -c "import winrm; print('✅ WinRM module installed successfully')"

echo ""
echo "Ansible collections:"
ansible-galaxy collection list | grep windows

echo ""
echo "=== Setup Complete! ==="
echo ""
echo "Next steps:"
echo "1. Deploy Azure VM with Terraform"
echo "2. Update ansible/inventory.ini with VM details"
echo "3. Run: ansible-playbook -i inventory.ini playbooks/00-test-connection.yml"