#!/bin/bash
# Cleanup script - destroys all resources in reverse order

set -e

echo "⚠️  WARNING: This will destroy ALL resources created by this project!"
echo ""
read -p "Are you sure? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    echo "Cleanup cancelled."
    exit 0
fi

echo "Starting cleanup..."

# Destroy in reverse order
cd terraform/05-compute-vm && terraform destroy -auto-approve
cd ../04-networking && terraform destroy -auto-approve
cd ../03-resource-groups && terraform destroy -auto-approve
cd ../02-aad-security-groups && terraform destroy -auto-approve
cd ../01-management-groups && terraform destroy -auto-approve

echo "✅ All resources destroyed!"