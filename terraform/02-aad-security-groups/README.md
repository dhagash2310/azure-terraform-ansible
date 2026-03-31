# Azure AD Security Groups - Complete Set

Creates 54 security groups for RBAC across Management Groups and Subscriptions.

## Groups Created

### Management Group Scope (33 groups)

| Management Group | Owner | Contributor | Reader |
|-----------------|-------|-------------|--------|
| OFA (DSL) | sg-mg-ofa-owner | sg-mg-ofa-contributor | sg-mg-ofa-reader |
| Platform | sg-mg-pf-owner | sg-mg-pf-contributor | sg-mg-pf-reader |
| Landing Zones | sg-mg-lz-owner | sg-mg-lz-contributor | sg-mg-lz-reader |
| Decommissioned | sg-mg-decom-owner | sg-mg-decom-contributor | sg-mg-decom-reader |
| Sandbox | sg-mg-sbx-owner | sg-mg-sbx-contributor | sg-mg-sbx-reader |
| Management | sg-mg-mgmt-owner | sg-mg-mgmt-contributor | sg-mg-mgmt-reader |
| Identity | sg-mg-id-owner | sg-mg-id-contributor | sg-mg-id-reader |
| Security | sg-mg-sec-owner | sg-mg-sec-contributor | sg-mg-sec-reader |
| Connectivity | sg-mg-conn-owner | sg-mg-conn-contributor | sg-mg-conn-reader |
| Corp | sg-mg-corp-owner | sg-mg-corp-contributor | sg-mg-corp-reader |
| Online | sg-mg-onl-owner | sg-mg-onl-contributor | sg-mg-onl-reader |

### Subscription Scope (21 groups)

| Subscription | Owner | Contributor | Reader |
|--------------|-------|-------------|--------|
| Connectivity | sg-sub-conn-owner | sg-sub-conn-contributor | sg-sub-conn-reader |
| Identity | sg-sub-id-owner | sg-sub-id-contributor | sg-sub-id-reader |
| PRODUCTION-APP-01 | sg-sub-prd01-owner | sg-sub-prd01-contributor | sg-sub-prd01-reader |
| DEV-APP-01 | sg-sub-dev01-owner | sg-sub-dev01-contributor | sg-sub-dev01-reader |
| TEST-APP-01 | sg-sub-test01-owner | sg-sub-test01-contributor | sg-sub-test01-reader |
| MANAGEMENT | sg-sub-mgmt-owner | sg-sub-mgmt-contributor | sg-sub-mgmt-reader |
| SANDBOX-01 | sg-sub-sbox01-owner | sg-sub-sbox01-contributor | sg-sub-sbox01-reader |
| SECURITY | sg-sub-sec-owner | sg-sub-sec-contributor | sg-sub-sec-reader |

## Total: 54 Security Groups

- Management Group scope: 33 groups
- Subscription scope: 21 groups
- Owner roles: 18 groups
- Contributor roles: 18 groups
- Reader roles: 18 groups

## What This Creates

✅ 54 empty Azure AD Security Groups  
✅ Descriptive names following naming convention  
✅ Detailed descriptions for each group  
❌ NO members assigned  
❌ NO RBAC role assignments  

## Deployment
```bash
cd terraform/02-aad-security-groups
terraform init
terraform plan
terraform apply
```

## Verification
```bash
# List all groups
az ad group list \
  --filter "startswith(displayName, 'sg-')" \
  --query "[].{Name:displayName, ObjectId:id}" \
  --output table

# Count groups
az ad group list \
  --filter "startswith(displayName, 'sg-')" \
  --query "length([])"
```

## Next Steps

1. Add members to groups (manually or via Terraform)
2. Create RBAC assignments (in `04-rbac-assignments`)
3. Test access with group members

## State File

State: `sttfstatedsl/tfstate/aad-security-groups.tfstate`

## Cost

**$0** - Security groups are free in Azure AD