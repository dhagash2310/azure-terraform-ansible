# Resource Groups Deployment

This Terraform configuration creates 16 resource groups across all landing zones.

## What This Creates

16 Resource Groups in `canadacentral`:

### Connectivity (3)
- rg-conn-vwanhub-prd-cc-01
- rg-conn-bast-prd-cc-01
- rg-conn-bastjb-prd-cc-01

### Identity (2)
- rg-id-vmdc-prd-cc-01
- rg-id-netdc-prd-cc-01

### Management (2)
- rg-mgmt-vm-prd-cc-01
- rg-mgmt-net-prd-cc-01

### Security (2)
- rg-sec-vm-prd-cc-01
- rg-sec-net-prd-cc-01

### Dev-App-01 (2)
- rg-dev01-vm-dev-cc-01
- rg-dev01-net-dev-cc-01

### Test-App-01 (2)
- rg-test01-vm-dev-cc-01
- rg-test01-net-prd-cc-01

### Production-App-01 (2)
- rg-prd01-vm-prd-cc-01
- rg-prd01-net-prd-cc-01

### Sandbox-01 (2)
- rg-sbox01-vm-prd-cc-01
- rg-sbox01-net-prd-cc-01

## Files

- `backend.tf` - Terraform state backend configuration
- `provider.tf` - Azure provider and version constraints
- `variables.tf` - Variable definitions
- `terraform.tfvars` - Variable values
- `main.tf` - Resource group definitions
- `outputs.tf` - Output values

## Deployment

### Via Azure DevOps Pipeline (Recommended)
```bash
git add .
git commit -m "Add resource groups configuration"
git push origin main
```

Pipeline `02-resource-groups-pipeline.yml` will automatically run.

### Via Local Terraform (Optional)
```bash
cd terraform/03-resource-groups
terraform init
terraform plan
terraform apply
```

## State File

State is stored in Azure Storage:
- **Location:** sttfstatedsl/tfstate/resource-groups.tfstate
- **Backend:** azurerm
- **Auth:** Azure AD

## Permissions Required

- Contributor role on subscription: c2098d7a-674a-4b2b-bae4-1a93cb62aaed

## Outputs

All resource group details (ID, name, location) are exported as outputs.

## Cost

**$0** - Resource Groups are free in Azure