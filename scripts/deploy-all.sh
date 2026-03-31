#!/bin/bash
set -e

echo "🚀 Deploying Azure Infrastructure..."

MODULES=(
    "00-backend-setup"
    "01-management-groups"
    "02-aad-security-groups"
    "03-resource-groups"
    "04-networking"
    "05-compute-vm"
)

for mod in "${MODULES[@]}"; do
    echo ""
    echo "================================================"
    echo "📦 Module: $mod"
    echo "================================================"
    
    cd "terraform/$mod" || exit 1
    
    if [ ! -f terraform.tfvars ]; then
        echo "⚠️  Missing terraform.tfvars"
        echo "   Copy from terraform.tfvars.example and edit"
        exit 1
    fi
    
    terraform init
    terraform plan -out=tfplan
    
    read -p "Apply this plan? (yes/no): " confirm
    if [ "$confirm" = "yes" ]; then
        terraform apply tfplan
        rm tfplan
    else
        echo "Skipped $mod"
    fi
    
    cd - > /dev/null
done

echo ""
echo "✅ Deployment complete!"
