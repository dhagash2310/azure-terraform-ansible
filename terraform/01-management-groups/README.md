# Management Groups Deployment

This Terraform configuration creates the Azure Management Group hierarchy following the Azure Cloud Adoption Framework (CAF).

## What This Creates
```
DSL
├── Platform
│   ├── Connectivity
│   ├── Identity
│   ├── Management
│   └── Security
└── Landing-Zones
    ├── Corp
    │   ├── Dev-App-01
    │   ├── Test-App-01
    │   └── Production-App-01
    └── Online
        └── Sandbox-01
```

## Files

- `backend.tf` - Terraform state backend configuration
- `provider.tf` - Azure provider and version constraints
- `variables.tf` - Variable definitions
- `terraform.tfvars` - Variable values
- `main.tf` - Management group resource definitions
- `outputs.tf` - Output values

## Deployment

### Via Azure DevOps Pipeline (Recommended)
```bash
git add .
git commit -m "Add management groups configuration"
git push origin main
```

Pipeline `01-management-groups-pipeline.yml` will automatically run.

### Via Local Terraform (Optional)
```bash
cd terraform/01-management-groups
terraform init
terraform plan
terraform apply
```

## State File

State is stored in Azure Storage:
- **Location:** sttfstatedsl/tfstate/management-groups.tfstate
- **Backend:** azurerm
- **Auth:** Azure AD

## Permissions Required

- Management Group Contributor at Tenant Root level

## Outputs

All management group IDs are exported as outputs and can be referenced by other Terraform configurations.

## Cost

**$0** - Management Groups are free in Azure