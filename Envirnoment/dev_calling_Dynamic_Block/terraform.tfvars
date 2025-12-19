mod_rg = {
  rg1 = {
    name       = "rg1"
    location   = "australiaeast"
    managed_by = "nishant"
    tags = {
      env = "dev"
      #   timecreation = timestamp() # tfvars file main kbhi function value pass nahi hota only text data jate hai
    }
  }
  rg2 = {
    name       = "rg2"
    location   = "australiaeast"
    managed_by = "viu"
    # tags = {
    #   env          = "dev"
    # #   timecreation = "${timestamp()}" # hum main.tf main merge function use krege for this function
    # }
  }
}

mod_vnet_subnet = {
  vnet1 = {
    vnet_name     = "nishant"
    rg_name       = "rg1"
    location      = "australiaeast"
    address_space = ["10.0.0.0/16"]
    tags = {
      env = "dev"
    }
  }
  vnet2 = {
    vnet_name     = "nishant1"
    rg_name       = "rg1"
    location      = "australiaeast"
    address_space = ["11.0.0.0/16"]
    tags = {
      env = "dev"
    }
    subnet_v = [{
      address_prefixes = ["11.0.1.0/24"]
      name             = "subnet1"
      },
      { address_prefixes = ["11.0.2.0/24"]
      name = "subnet2" 
      }
      # { address_prefixes = ["11.0.3.0/26"]
      # name = "AzureBastionSubnet"
      # }
    ]
    # subnet_v = {
    #   sub = {
    #     name             = "subnet1"
    #     address_prefixes = ["11.0.1.0/24"]
    #   }
  }
}

mod_nic1 = {
  nic1 = {
    pip_name    = "FrontendPublicIp"
    nic_name    = "nic_f_dev"
    location    = "australiaeast"
    rg_name     = "rg1"
    subnet_name = "subnet1"
    vnet_name   = "nishant1"
    ip_conf = {
      ip_conf1 = {
        name               = "internal"
        private_ip         = "Dynamic"
        private_ip_version = "IPv4"

    } }
  }
  nic2 = {
    pip_name    = "BackendPublicIp"
    nic_name    = "nic_b_dev"
    location    = "australiaeast"
    rg_name     = "rg1"
    subnet_name = "subnet2"
    vnet_name   = "nishant1"
    ip_conf = {
      ip_conf1 = {
        name               = "internal"
        private_ip         = "Dynamic"
        private_ip_version = "IPv4"

    } }
  }
}


mod_vms = {
  # vm1 = {
  nic1 = {
    vm_name  = "frontendvm" # doesn't contain any special character with _
    rg_name  = "rg1"
    location = "australiaeast"
    size     = "Standard_F2"
    # admin_username                  = "adminuser"
    # admin_password                  = "admin@123456"
    kv_name                         = "Likuhanvinbeni"
    secret_username                 = "vm-username"
    secret_password                 = "vm-password"
    disable_password_authentication = false
    custom_data                     = "./nginx.sh"
    os_disk = {
      os1 = {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    } }
    source_image_references = {
      sour1 = {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts"
        version   = "latest"
      }
    }
    tags = {
      env        = "dev"
      managed_by = "vinod_LH"
  } }
  nic2 = {
    vm_name  = "backendvm" # doesn't contain any special character with _
    rg_name  = "rg1"
    location = "australiaeast"
    size     = "Standard_F2"
    # admin_username                  = "adminuser"
    # admin_password                  = "admin@123456"
    kv_name                         = "Likuhanvinbeni"
    secret_username                 = "vm-username"
    secret_password                 = "vm-password"
    disable_password_authentication = false
    #custom_data                     = "./nginx.sh"
    os_disk = {
      os1 = {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    } }
    source_image_references = {
      sour1 = {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts"
        version   = "latest"
      }
    }
    tags = {
      env        = "dev"
      managed_by = "vinod_LH"
  } }
}

mod_pip = {
  pip1 = {
    pip_name          = "FrontendPublicIp"
    rg_name           = "rg1"
    location          = "australiaeast"
    allocation_method = "Static"
    sku               = "Standard"
    tags = {
      env        = "dev"
      managed_by = "vinod_LH"
    }
  }
  pip2 = {
    pip_name          = "BackendPublicIp"
    rg_name           = "rg1"
    location          = "australiaeast"
    allocation_method = "Static"
    sku               = "Standard"
    tags = {
      env        = "dev"
      managed_by = "vinod_LH"
    }
  }
}

mod_key_vault = {
  kv1 = {
    kv_name                       = "Likuhanvinbeni"
    kv_location                   = "australiaeast"
    rg_name                       = "rg1"
    public_network_access_enabled = true
    access_policy1 = {
      access_policy = {
        key_permissions = ["Create",
          "Delete",
          "Get",
          "Purge",
          "Recover",
          "Update",
          "GetRotationPolicy",
        "SetRotationPolicy"]
        secret_permissions  = ["Get", "Set" , "List" ]
        storage_permissions = ["Get", "Set" , "List" ]
      }
    }
  }

}

mod_kv_secret = {
  "vm_secret_user" = {
    kv_name      = "Likuhanvinbeni"
    rg_name      = "rg1"
    secret_name  = "vm-username"
    secret_value = "adminuser"
  }
  "vm_secret_pass" = {
    kv_name      = "Likuhanvinbeni"
    rg_name      = "rg1"
    secret_name  = "vm-password"
    secret_value = "admin@123456"
  }
  "sql_secret_user" = {
    kv_name      = "Likuhanvinbeni"
    rg_name      = "rg1"
    secret_name  = "sql-username"
    secret_value = "adminuser"
  }
  "sql_secret_pass" = {
    kv_name      = "Likuhanvinbeni"
    rg_name      = "rg1"
    secret_name  = "sql-password"
    secret_value = "admin@123456"
  }
}

# Not creating the Storage account from Terraform 
# mod_stg = {
#   stg1 = {
#     stg_name                 = "likuhanvinbeni1"
#     rg_name                  = "stg-rg1"
#     location                 = "australiaeast"
#     account_tier             = "Standard"
#     account_replication_type = "LRS"
#     tags = {
#       env        = "dev"
#       managed_by = "vinod_LH"
#     }
#     container_name        = "terraform-tfstate"
#     container_access_type = "blob"
#   }
# }

mod_sql_server = {
  sql1 = {
    kv_name         = "Likuhanvinbeni"
    sql_name        = "nishtiwari"
    rg_name         = "rg1"
    secret_username = "sql-username"
    secret_password = "sql-password"
    location        = "australiaeast"
    version         = "12.0"
    tls             = "1.2"
    tags = {
      env        = "dev"
      managed_by = "vinod_LH"
    }
  }
}

mod_sql_database = {
  sql_data = {
    sql_database_name = "nishutiwaridb"
    collation         = "SQL_Latin1_General_CP1_CI_AS"
    license_type      = "LicenseIncluded"
    size              = 2
    sku_name          = "S0"
    enclave_type      = "VBS"
    tags = {
      env        = "dev"
      managed_by = "vinod_LH"
    }
    rg_name         = "rg1"
    sql_server_name = "nishtiwari"
  }
}

# Bastion is creating for Todo APP deployment
# mod_bastion = {
#   bastion1 = {
#     rg_name = "rg1"
#     bastion_name = "bastion_vm"
#         location= "australiaeast"
#         vnet_name = "nishant1"
#         subnet_name = "AzureBastionSubnet"
#         pip_name = "BastionPublicIP"
#         ip_configuration_name = "configuration"
#   }
# }

mod_nsg_rule=  {
  nsg_rule1 ={
    nsg_name = "rule_for_subnet1"
    location = "australiaeast"
    rg_name = "rg1"
    subnet_name = "subnet1"
    vnet_name = "nishant1"
    rule = {
      rule1={
        rule_name                    = "ssh_rule"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"    
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_ranges    = [ "22", "80" ]
    source_address_prefix      = "*"
    destination_address_prefix = "*"
    }
    }
    tags = {
      env        = "dev"
      managed_by = "vinod_LH"
    }
}
 nsg_rule2 ={
    nsg_name = "rule_for_subnet2"
    location = "australiaeast"
    rg_name = "rg1"
    subnet_name = "subnet2"
    vnet_name = "nishant1"
    rule = {
      rule2={
        rule_name                    = "ssh_rule"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"    
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_ranges     = [ "22", "8000" ]
    source_address_prefix      = "*"
    destination_address_prefix = "*"
    } 
    }
    tags = {
      env        = "dev"
      managed_by = "vinod_LH"
    }
}

   
}