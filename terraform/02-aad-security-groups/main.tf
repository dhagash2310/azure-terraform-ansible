# Azure AD Security Groups for RBAC
# Creates groups without role assignments

# Data source for current config
data "azuread_client_config" "current" {}

# ========================================
# Management Group: OFA (DSL Root)
# ========================================

resource "azuread_group" "mg_ofa_owner" {
  display_name     = "sg-mg-ofa-owner"
  description      = "Owner role for OFA (DSL) root Management Group. Full administrative access to entire organization hierarchy."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_ofa_contributor" {
  display_name     = "sg-mg-ofa-contributor"
  description      = "Contributor role for OFA (DSL) root Management Group. Can manage resources but not access control."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_ofa_reader" {
  display_name     = "sg-mg-ofa-reader"
  description      = "Reader role for OFA (DSL) root Management Group. Read-only access to entire organization."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Platform
# ========================================

resource "azuread_group" "mg_pf_owner" {
  display_name     = "sg-mg-pf-owner"
  description      = "Owner role for Platform Management Group. Full control over platform infrastructure (Connectivity, Identity, Management, Security)."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_pf_contributor" {
  display_name     = "sg-mg-pf-contributor"
  description      = "Contributor role for Platform Management Group. Can manage platform resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_pf_reader" {
  display_name     = "sg-mg-pf-reader"
  description      = "Reader role for Platform Management Group. Read-only access to platform resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Landing Zones
# ========================================

resource "azuread_group" "mg_lz_owner" {
  display_name     = "sg-mg-lz-owner"
  description      = "Owner role for Landing Zones Management Group. Full control over all application landing zones."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_lz_contributor" {
  display_name     = "sg-mg-lz-contributor"
  description      = "Contributor role for Landing Zones Management Group. Can manage landing zone resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_lz_reader" {
  display_name     = "sg-mg-lz-reader"
  description      = "Reader role for Landing Zones Management Group. Read-only access to landing zones."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Decommissioned
# ========================================

resource "azuread_group" "mg_decom_owner" {
  display_name     = "sg-mg-decom-owner"
  description      = "Owner role for Decommissioned Management Group. Manages deprecated/retired resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_decom_contributor" {
  display_name     = "sg-mg-decom-contributor"
  description      = "Contributor role for Decommissioned Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_decom_reader" {
  display_name     = "sg-mg-decom-reader"
  description      = "Reader role for Decommissioned Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Sandbox
# ========================================

resource "azuread_group" "mg_sbx_owner" {
  display_name     = "sg-mg-sbx-owner"
  description      = "Owner role for Sandbox Management Group. Manages experimental/testing environments."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_sbx_contributor" {
  display_name     = "sg-mg-sbx-contributor"
  description      = "Contributor role for Sandbox Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_sbx_reader" {
  display_name     = "sg-mg-sbx-reader"
  description      = "Reader role for Sandbox Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Management
# ========================================

resource "azuread_group" "mg_mgmt_owner" {
  display_name     = "sg-mg-mgmt-owner"
  description      = "Owner role for Management Management Group. Manages monitoring, logging, and operational tools."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_mgmt_contributor" {
  display_name     = "sg-mg-mgmt-contributor"
  description      = "Contributor role for Management Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_mgmt_reader" {
  display_name     = "sg-mg-mgmt-reader"
  description      = "Reader role for Management Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Identity
# ========================================

resource "azuread_group" "mg_id_owner" {
  display_name     = "sg-mg-id-owner"
  description      = "Owner role for Identity Management Group. Manages identity and access infrastructure."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_id_contributor" {
  display_name     = "sg-mg-id-contributor"
  description      = "Contributor role for Identity Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_id_reader" {
  display_name     = "sg-mg-id-reader"
  description      = "Reader role for Identity Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Security
# ========================================

resource "azuread_group" "mg_sec_owner" {
  display_name     = "sg-mg-sec-owner"
  description      = "Owner role for Security Management Group. Manages security services and compliance."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_sec_contributor" {
  display_name     = "sg-mg-sec-contributor"
  description      = "Contributor role for Security Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_sec_reader" {
  display_name     = "sg-mg-sec-reader"
  description      = "Reader role for Security Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Connectivity
# ========================================

resource "azuread_group" "mg_conn_owner" {
  display_name     = "sg-mg-conn-owner"
  description      = "Owner role for Connectivity Management Group. Manages network infrastructure and connectivity."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_conn_contributor" {
  display_name     = "sg-mg-conn-contributor"
  description      = "Contributor role for Connectivity Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_conn_reader" {
  display_name     = "sg-mg-conn-reader"
  description      = "Reader role for Connectivity Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Corp
# ========================================

resource "azuread_group" "mg_corp_owner" {
  display_name     = "sg-mg-corp-owner"
  description      = "Owner role for Corp Management Group. Manages corporate connected applications."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_corp_contributor" {
  display_name     = "sg-mg-corp-contributor"
  description      = "Contributor role for Corp Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_corp_reader" {
  display_name     = "sg-mg-corp-reader"
  description      = "Reader role for Corp Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Management Group: Online
# ========================================

resource "azuread_group" "mg_onl_owner" {
  display_name     = "sg-mg-onl-owner"
  description      = "Owner role for Online Management Group. Manages internet-facing applications."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_onl_contributor" {
  display_name     = "sg-mg-onl-contributor"
  description      = "Contributor role for Online Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "mg_onl_reader" {
  display_name     = "sg-mg-onl-reader"
  description      = "Reader role for Online Management Group."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Subscription: Connectivity
# ========================================

resource "azuread_group" "sub_conn_owner" {
  display_name     = "sg-sub-conn-owner"
  description      = "Owner role for Connectivity Subscription. Full access to connectivity subscription resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_conn_contributor" {
  display_name     = "sg-sub-conn-contributor"
  description      = "Contributor role for Connectivity Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_conn_reader" {
  display_name     = "sg-sub-conn-reader"
  description      = "Reader role for Connectivity Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Subscription: Identity
# ========================================

resource "azuread_group" "sub_id_owner" {
  display_name     = "sg-sub-id-owner"
  description      = "Owner role for Identity Subscription. Full access to identity subscription resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_id_contributor" {
  display_name     = "sg-sub-id-contributor"
  description      = "Contributor role for Identity Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_id_reader" {
  display_name     = "sg-sub-id-reader"
  description      = "Reader role for Identity Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Subscription: PRODUCTION-APP-01
# ========================================

resource "azuread_group" "sub_prd01_owner" {
  display_name     = "sg-sub-prd01-owner"
  description      = "Owner role for PRODUCTION-APP-01 Subscription. Full access to production application resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_prd01_contributor" {
  display_name     = "sg-sub-prd01-contributor"
  description      = "Contributor role for PRODUCTION-APP-01 Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_prd01_reader" {
  display_name     = "sg-sub-prd01-reader"
  description      = "Reader role for PRODUCTION-APP-01 Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Subscription: DEV-APP-01
# ========================================

resource "azuread_group" "sub_dev01_owner" {
  display_name     = "sg-sub-dev01-owner"
  description      = "Owner role for DEV-APP-01 Subscription. Full access to development application resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_dev01_contributor" {
  display_name     = "sg-sub-dev01-contributor"
  description      = "Contributor role for DEV-APP-01 Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_dev01_reader" {
  display_name     = "sg-sub-dev01-reader"
  description      = "Reader role for DEV-APP-01 Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Subscription: TEST-APP-01
# ========================================

resource "azuread_group" "sub_test01_owner" {
  display_name     = "sg-sub-test01-owner"
  description      = "Owner role for TEST-APP-01 Subscription. Full access to test application resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_test01_contributor" {
  display_name     = "sg-sub-test01-contributor"
  description      = "Contributor role for TEST-APP-01 Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_test01_reader" {
  display_name     = "sg-sub-test01-reader"
  description      = "Reader role for TEST-APP-01 Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Subscription: MANAGEMENT
# ========================================

resource "azuread_group" "sub_mgmt_owner" {
  display_name     = "sg-sub-mgmt-owner"
  description      = "Owner role for MANAGEMENT Subscription. Full access to management subscription resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_mgmt_contributor" {
  display_name     = "sg-sub-mgmt-contributor"
  description      = "Contributor role for MANAGEMENT Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_mgmt_reader" {
  display_name     = "sg-sub-mgmt-reader"
  description      = "Reader role for MANAGEMENT Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Subscription: SANDBOX-01
# ========================================

resource "azuread_group" "sub_sbox01_owner" {
  display_name     = "sg-sub-sbox01-owner"
  description      = "Owner role for SANDBOX-01 Subscription. Full access to sandbox resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_sbox01_contributor" {
  display_name     = "sg-sub-sbox01-contributor"
  description      = "Contributor role for SANDBOX-01 Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_sbox01_reader" {
  display_name     = "sg-sub-sbox01-reader"
  description      = "Reader role for SANDBOX-01 Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

# ========================================
# Subscription: SECURITY
# ========================================

resource "azuread_group" "sub_sec_owner" {
  display_name     = "sg-sub-sec-owner"
  description      = "Owner role for SECURITY Subscription. Full access to security subscription resources."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_sec_contributor" {
  display_name     = "sg-sub-sec-contributor"
  description      = "Contributor role for SECURITY Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}

resource "azuread_group" "sub_sec_reader" {
  display_name     = "sg-sub-sec-reader"
  description      = "Reader role for SECURITY Subscription."
  security_enabled = true
  
  lifecycle {
    prevent_destroy = false
  }
}