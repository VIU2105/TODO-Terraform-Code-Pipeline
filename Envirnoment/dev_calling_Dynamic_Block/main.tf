module "rg" {
  source = "../../Dynamic_Block/Azurerm_RG"
  rgs1   = var.mod_rg
}

module "vnet_subnet" {
  depends_on = [module.rg]
  source     = "../../Dynamic_Block/azurerm_networking"
  vnet       = var.mod_vnet_subnet
}


module "nic_vms" {
  depends_on = [module.vnet_subnet, module.pip, module.key_secret]
  source     = "../../Dynamic_Block/azurerm_Compute"
  nic        = var.mod_nic1
  vms        = var.mod_vms
}

module "pip" {
  depends_on = [ module.rg ]
  source = "../../Dynamic_Block/azurerm_public_ip"
  pip    = var.mod_pip
}
output "Public_ip_from_child" {
  value = module.pip.Public_ip

}

module "key_vault" {
    depends_on = [ module.rg ]
    source = "../../Dynamic_Block/azurerm_key_vault"
    key_vault = var.mod_key_vault
  
}

module "key_secret" {
    depends_on = [ module.key_vault ]
    source = "../../Dynamic_Block/azurerm_key_secret"
    kv_secret = var.mod_kv_secret
}

# module "storage_account_container" {
#     depends_on = [ module.rg ]
#     source = "../../Dynamic_Block/azurerm_storage_account"
#     stg = var.mod_stg
# }

# output "storage_account_name" {
#     value = module.storage_account_container.storage_account
# }

output "vnet_sub" {
    value = module.vnet_subnet.vnet_subnets
}

module "sql_server"{
  depends_on = [ module.key_secret ]
  source = "../../Dynamic_Block/azurerm_sql_server"
  sql_server = var.mod_sql_server
}

module "sql_database"{
  depends_on = [ module.sql_server ]
  source = "../../Dynamic_Block/azurerm_sql_database"
  sql_database = var.mod_sql_database
}

# module "bastion"{
#     depends_on =[module.vnet_subnet]
#     source = "../../Dynamic_Block/azurerm_Bastion"
#     bastion = var.mod_bastion
# }

module "nsg_rule" {
  depends_on = [ module.nic_vms ]
source = "../../Dynamic_Block/azurerm_NSG"
 nsg_rule = var.mod_nsg_rule
}