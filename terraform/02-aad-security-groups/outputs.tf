# Outputs for AAD Security Groups

# ========================================
# Management Group Scope Groups
# ========================================

output "mg_groups" {
  description = "All Management Group scoped security groups"
  value = {
    ofa = {
      owner       = { id = azuread_group.mg_ofa_owner.object_id, name = azuread_group.mg_ofa_owner.display_name }
      contributor = { id = azuread_group.mg_ofa_contributor.object_id, name = azuread_group.mg_ofa_contributor.display_name }
      reader      = { id = azuread_group.mg_ofa_reader.object_id, name = azuread_group.mg_ofa_reader.display_name }
    }
    platform = {
      owner       = { id = azuread_group.mg_pf_owner.object_id, name = azuread_group.mg_pf_owner.display_name }
      contributor = { id = azuread_group.mg_pf_contributor.object_id, name = azuread_group.mg_pf_contributor.display_name }
      reader      = { id = azuread_group.mg_pf_reader.object_id, name = azuread_group.mg_pf_reader.display_name }
    }
    landing_zones = {
      owner       = { id = azuread_group.mg_lz_owner.object_id, name = azuread_group.mg_lz_owner.display_name }
      contributor = { id = azuread_group.mg_lz_contributor.object_id, name = azuread_group.mg_lz_contributor.display_name }
      reader      = { id = azuread_group.mg_lz_reader.object_id, name = azuread_group.mg_lz_reader.display_name }
    }
    decommissioned = {
      owner       = { id = azuread_group.mg_decom_owner.object_id, name = azuread_group.mg_decom_owner.display_name }
      contributor = { id = azuread_group.mg_decom_contributor.object_id, name = azuread_group.mg_decom_contributor.display_name }
      reader      = { id = azuread_group.mg_decom_reader.object_id, name = azuread_group.mg_decom_reader.display_name }
    }
    sandbox = {
      owner       = { id = azuread_group.mg_sbx_owner.object_id, name = azuread_group.mg_sbx_owner.display_name }
      contributor = { id = azuread_group.mg_sbx_contributor.object_id, name = azuread_group.mg_sbx_contributor.display_name }
      reader      = { id = azuread_group.mg_sbx_reader.object_id, name = azuread_group.mg_sbx_reader.display_name }
    }
    management = {
      owner       = { id = azuread_group.mg_mgmt_owner.object_id, name = azuread_group.mg_mgmt_owner.display_name }
      contributor = { id = azuread_group.mg_mgmt_contributor.object_id, name = azuread_group.mg_mgmt_contributor.display_name }
      reader      = { id = azuread_group.mg_mgmt_reader.object_id, name = azuread_group.mg_mgmt_reader.display_name }
    }
    identity = {
      owner       = { id = azuread_group.mg_id_owner.object_id, name = azuread_group.mg_id_owner.display_name }
      contributor = { id = azuread_group.mg_id_contributor.object_id, name = azuread_group.mg_id_contributor.display_name }
      reader      = { id = azuread_group.mg_id_reader.object_id, name = azuread_group.mg_id_reader.display_name }
    }
    security = {
      owner       = { id = azuread_group.mg_sec_owner.object_id, name = azuread_group.mg_sec_owner.display_name }
      contributor = { id = azuread_group.mg_sec_contributor.object_id, name = azuread_group.mg_sec_contributor.display_name }
      reader      = { id = azuread_group.mg_sec_reader.object_id, name = azuread_group.mg_sec_reader.display_name }
    }
    connectivity = {
      owner       = { id = azuread_group.mg_conn_owner.object_id, name = azuread_group.mg_conn_owner.display_name }
      contributor = { id = azuread_group.mg_conn_contributor.object_id, name = azuread_group.mg_conn_contributor.display_name }
      reader      = { id = azuread_group.mg_conn_reader.object_id, name = azuread_group.mg_conn_reader.display_name }
    }
    corp = {
      owner       = { id = azuread_group.mg_corp_owner.object_id, name = azuread_group.mg_corp_owner.display_name }
      contributor = { id = azuread_group.mg_corp_contributor.object_id, name = azuread_group.mg_corp_contributor.display_name }
      reader      = { id = azuread_group.mg_corp_reader.object_id, name = azuread_group.mg_corp_reader.display_name }
    }
    online = {
      owner       = { id = azuread_group.mg_onl_owner.object_id, name = azuread_group.mg_onl_owner.display_name }
      contributor = { id = azuread_group.mg_onl_contributor.object_id, name = azuread_group.mg_onl_contributor.display_name }
      reader      = { id = azuread_group.mg_onl_reader.object_id, name = azuread_group.mg_onl_reader.display_name }
    }
  }
}

# ========================================
# Subscription Scope Groups
# ========================================

output "sub_groups" {
  description = "All Subscription scoped security groups"
  value = {
    connectivity = {
      owner       = { id = azuread_group.sub_conn_owner.object_id, name = azuread_group.sub_conn_owner.display_name }
      contributor = { id = azuread_group.sub_conn_contributor.object_id, name = azuread_group.sub_conn_contributor.display_name }
      reader      = { id = azuread_group.sub_conn_reader.object_id, name = azuread_group.sub_conn_reader.display_name }
    }
    identity = {
      owner       = { id = azuread_group.sub_id_owner.object_id, name = azuread_group.sub_id_owner.display_name }
      contributor = { id = azuread_group.sub_id_contributor.object_id, name = azuread_group.sub_id_contributor.display_name }
      reader      = { id = azuread_group.sub_id_reader.object_id, name = azuread_group.sub_id_reader.display_name }
    }
    production_app_01 = {
      owner       = { id = azuread_group.sub_prd01_owner.object_id, name = azuread_group.sub_prd01_owner.display_name }
      contributor = { id = azuread_group.sub_prd01_contributor.object_id, name = azuread_group.sub_prd01_contributor.display_name }
      reader      = { id = azuread_group.sub_prd01_reader.object_id, name = azuread_group.sub_prd01_reader.display_name }
    }
    dev_app_01 = {
      owner       = { id = azuread_group.sub_dev01_owner.object_id, name = azuread_group.sub_dev01_owner.display_name }
      contributor = { id = azuread_group.sub_dev01_contributor.object_id, name = azuread_group.sub_dev01_contributor.display_name }
      reader      = { id = azuread_group.sub_dev01_reader.object_id, name = azuread_group.sub_dev01_reader.display_name }
    }
    test_app_01 = {
      owner       = { id = azuread_group.sub_test01_owner.object_id, name = azuread_group.sub_test01_owner.display_name }
      contributor = { id = azuread_group.sub_test01_contributor.object_id, name = azuread_group.sub_test01_contributor.display_name }
      reader      = { id = azuread_group.sub_test01_reader.object_id, name = azuread_group.sub_test01_reader.display_name }
    }
    management = {
      owner       = { id = azuread_group.sub_mgmt_owner.object_id, name = azuread_group.sub_mgmt_owner.display_name }
      contributor = { id = azuread_group.sub_mgmt_contributor.object_id, name = azuread_group.sub_mgmt_contributor.display_name }
      reader      = { id = azuread_group.sub_mgmt_reader.object_id, name = azuread_group.sub_mgmt_reader.display_name }
    }
    sandbox_01 = {
      owner       = { id = azuread_group.sub_sbox01_owner.object_id, name = azuread_group.sub_sbox01_owner.display_name }
      contributor = { id = azuread_group.sub_sbox01_contributor.object_id, name = azuread_group.sub_sbox01_contributor.display_name }
      reader      = { id = azuread_group.sub_sbox01_reader.object_id, name = azuread_group.sub_sbox01_reader.display_name }
    }
    security = {
      owner       = { id = azuread_group.sub_sec_owner.object_id, name = azuread_group.sub_sec_owner.display_name }
      contributor = { id = azuread_group.sub_sec_contributor.object_id, name = azuread_group.sub_sec_contributor.display_name }
      reader      = { id = azuread_group.sub_sec_reader.object_id, name = azuread_group.sub_sec_reader.display_name }
    }
  }
}

# ========================================
# Summary Outputs
# ========================================

output "total_groups_created" {
  description = "Total number of security groups created"
  value       = 54
}

output "groups_by_scope" {
  description = "Count of groups by scope"
  value = {
    management_group_scope = 33
    subscription_scope     = 21
  }
}

output "groups_by_role" {
  description = "Count of groups by role type"
  value = {
    owner       = 18
    contributor = 18
    reader      = 18
  }
}

# List all group names for easy reference
output "all_group_names" {
  description = "List of all security group display names"
  value = [
    # Management Groups
    azuread_group.mg_ofa_owner.display_name,
    azuread_group.mg_ofa_contributor.display_name,
    azuread_group.mg_ofa_reader.display_name,
    azuread_group.mg_pf_owner.display_name,
    azuread_group.mg_pf_contributor.display_name,
    azuread_group.mg_pf_reader.display_name,
    azuread_group.mg_lz_owner.display_name,
    azuread_group.mg_lz_contributor.display_name,
    azuread_group.mg_lz_reader.display_name,
    azuread_group.mg_decom_owner.display_name,
    azuread_group.mg_decom_contributor.display_name,
    azuread_group.mg_decom_reader.display_name,
    azuread_group.mg_sbx_owner.display_name,
    azuread_group.mg_sbx_contributor.display_name,
    azuread_group.mg_sbx_reader.display_name,
    azuread_group.mg_mgmt_owner.display_name,
    azuread_group.mg_mgmt_contributor.display_name,
    azuread_group.mg_mgmt_reader.display_name,
    azuread_group.mg_id_owner.display_name,
    azuread_group.mg_id_contributor.display_name,
    azuread_group.mg_id_reader.display_name,
    azuread_group.mg_sec_owner.display_name,
    azuread_group.mg_sec_contributor.display_name,
    azuread_group.mg_sec_reader.display_name,
    azuread_group.mg_conn_owner.display_name,
    azuread_group.mg_conn_contributor.display_name,
    azuread_group.mg_conn_reader.display_name,
    azuread_group.mg_corp_owner.display_name,
    azuread_group.mg_corp_contributor.display_name,
    azuread_group.mg_corp_reader.display_name,
    azuread_group.mg_onl_owner.display_name,
    azuread_group.mg_onl_contributor.display_name,
    azuread_group.mg_onl_reader.display_name,
    # Subscriptions
    azuread_group.sub_conn_owner.display_name,
    azuread_group.sub_conn_contributor.display_name,
    azuread_group.sub_conn_reader.display_name,
    azuread_group.sub_id_owner.display_name,
    azuread_group.sub_id_contributor.display_name,
    azuread_group.sub_id_reader.display_name,
    azuread_group.sub_prd01_owner.display_name,
    azuread_group.sub_prd01_contributor.display_name,
    azuread_group.sub_prd01_reader.display_name,
    azuread_group.sub_dev01_owner.display_name,
    azuread_group.sub_dev01_contributor.display_name,
    azuread_group.sub_dev01_reader.display_name,
    azuread_group.sub_test01_owner.display_name,
    azuread_group.sub_test01_contributor.display_name,
    azuread_group.sub_test01_reader.display_name,
    azuread_group.sub_mgmt_owner.display_name,
    azuread_group.sub_mgmt_contributor.display_name,
    azuread_group.sub_mgmt_reader.display_name,
    azuread_group.sub_sbox01_owner.display_name,
    azuread_group.sub_sbox01_contributor.display_name,
    azuread_group.sub_sbox01_reader.display_name,
    azuread_group.sub_sec_owner.display_name,
    azuread_group.sub_sec_contributor.display_name,
    azuread_group.sub_sec_reader.display_name,
  ]
}