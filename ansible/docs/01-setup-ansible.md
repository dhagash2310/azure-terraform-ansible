# Setting Up Ansible VM for Windows Management

## Step 1: Run Setup Script

On your Ansible VM (9.9.9.9):
```bash
cd /path/to/project/ansible
chmod +x setup-ansible-vm.sh
./setup-ansible-vm.sh
```

## Step 2: Verify WinRM Connectivity Tools
```bash
# Test WinRM Python module
python3 << EOF
import winrm
print("WinRM module working!")
EOF
```

## Step 3: Configure Ansible

Ansible configuration is already set in `ansible/ansible.cfg`.

## Step 4: Test Ansible
```bash
ansible --version
ansible-doc win_ping
```

## Troubleshooting

### Issue: "winrm module not found"
```bash
pip3 install --upgrade pywinrm
```

### Issue: "ansible.windows collection not found"
```bash
ansible-galaxy collection install ansible.windows --force
```

### Issue: "Connection refused"
- Check NSG allows traffic from 9.9.9.9
- Verify VM is running
- Test with: `nc -zv <VM_PUBLIC_IP> 5986`