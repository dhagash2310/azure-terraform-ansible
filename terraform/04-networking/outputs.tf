# Outputs for Networking

output "vnets" {
  description = "Virtual Network details"
  value = {
    conn_bastion = {
      id            = azurerm_virtual_network.conn_bastion.id
      name          = azurerm_virtual_network.conn_bastion.name
      address_space = azurerm_virtual_network.conn_bastion.address_space
    }
    prd01 = {
      id            = azurerm_virtual_network.prd01.id
      name          = azurerm_virtual_network.prd01.name
      address_space = azurerm_virtual_network.prd01.address_space
    }
    dev01 = {
      id            = azurerm_virtual_network.dev01.id
      name          = azurerm_virtual_network.dev01.name
      address_space = azurerm_virtual_network.dev01.address_space
    }
    test01 = {
      id            = azurerm_virtual_network.test01.id
      name          = azurerm_virtual_network.test01.name
      address_space = azurerm_virtual_network.test01.address_space
    }
    identity = {
      id            = azurerm_virtual_network.identity.id
      name          = azurerm_virtual_network.identity.name
      address_space = azurerm_virtual_network.identity.address_space
    }
    management = {
      id            = azurerm_virtual_network.management.id
      name          = azurerm_virtual_network.management.name
      address_space = azurerm_virtual_network.management.address_space
    }
    security = {
      id            = azurerm_virtual_network.security.id
      name          = azurerm_virtual_network.security.name
      address_space = azurerm_virtual_network.security.address_space
    }
    sandbox01 = {
      id            = azurerm_virtual_network.sandbox01.id
      name          = azurerm_virtual_network.sandbox01.name
      address_space = azurerm_virtual_network.sandbox01.address_space
    }
  }
}

output "subnets" {
  description = "Subnet details"
  value = {
    conn_bastion = {
      id               = azurerm_subnet.conn_bastion.id
      name             = azurerm_subnet.conn_bastion.name
      address_prefixes = azurerm_subnet.conn_bastion.address_prefixes
    }
    prd01 = {
      id               = azurerm_subnet.prd01.id
      name             = azurerm_subnet.prd01.name
      address_prefixes = azurerm_subnet.prd01.address_prefixes
    }
    dev01 = {
      id               = azurerm_subnet.dev01.id
      name             = azurerm_subnet.dev01.name
      address_prefixes = azurerm_subnet.dev01.address_prefixes
    }
    test01 = {
      id               = azurerm_subnet.test01.id
      name             = azurerm_subnet.test01.name
      address_prefixes = azurerm_subnet.test01.address_prefixes
    }
    identity = {
      id               = azurerm_subnet.identity.id
      name             = azurerm_subnet.identity.name
      address_prefixes = azurerm_subnet.identity.address_prefixes
    }
    management = {
      id               = azurerm_subnet.management.id
      name             = azurerm_subnet.management.name
      address_prefixes = azurerm_subnet.management.address_prefixes
    }
    security = {
      id               = azurerm_subnet.security.id
      name             = azurerm_subnet.security.name
      address_prefixes = azurerm_subnet.security.address_prefixes
    }
    sandbox01 = {
      id               = azurerm_subnet.sandbox01.id
      name             = azurerm_subnet.sandbox01.name
      address_prefixes = azurerm_subnet.sandbox01.address_prefixes
    }
  }
}

output "nsgs" {
  description = "Network Security Group details"
  value = {
    conn_bastion = azurerm_network_security_group.conn_bastion.id
    prd01        = azurerm_network_security_group.prd01.id
    dev01        = azurerm_network_security_group.dev01.id
    test01       = azurerm_network_security_group.test01.id
    identity     = azurerm_network_security_group.identity.id
    management   = azurerm_network_security_group.management.id
    security     = azurerm_network_security_group.security.id
    sandbox01    = azurerm_network_security_group.sandbox01.id
  }
}

output "route_tables" {
  description = "Route Table details"
  value = {
    conn_bastion = azurerm_route_table.conn_bastion.id
    prd01        = azurerm_route_table.prd01.id
    dev01        = azurerm_route_table.dev01.id
    test01       = azurerm_route_table.test01.id
    identity     = azurerm_route_table.identity.id
    management   = azurerm_route_table.management.id
    security     = azurerm_route_table.security.id
    sandbox01    = azurerm_route_table.sandbox01.id
  }
}

output "summary" {
  description = "Networking deployment summary"
  value = {
    total_vnets        = 8
    total_subnets      = 8
    total_nsgs         = 8
    total_route_tables = 8
    dns_mode           = var.use_custom_dns ? "Custom DNS" : "Azure Default DNS"
  }
}