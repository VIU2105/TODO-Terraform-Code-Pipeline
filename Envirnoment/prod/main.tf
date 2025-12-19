module "rg_mod" {
  source        = "../../Child_Module_Dynamic_block/azurerm_resource_group"
  rg_name       = "rg_vm"
  location_name = "mexicocentral"
}

module "vnet_mod" {
  depends_on    = [module.rg_mod]
  source        = "../../Child_Module_Dynamic_block/azurerm_virtual_network"
  vnet_name     = "dev_vnet"
  location_vnet = "mexicocentral"
  rg_name       = "rg_vm"
  ad_space      = ["10.0.0.0/16"]
  subnet_value = {
    sub1 = {
      name = "subnet3"
      ad_prefixes = ["10.0.0.0/24"]
    }
    sub2 = {
      name = "subnet4"
      ad_prefixes = ["10.0.1.0/24"]
    }
  }
}

# module "subnet_mod" {
# #   depends_on     = [module.vnet_mod]
#   source         = "../../Child_Module_Dynamic_block/azurerm_subnet"
#   subnet_name    = "dev_subnet1"
#   vnet_name      = module.vnet_mod.vnet_name1 # here we are defining the output block in child resource and calling it's value 
#   ad_prefix      = ["10.0.0.0/24"]
#   rg_subnet_name = module.vnet_mod.rg_name1 # if we are using the implicat dependency here but without the output block it will give error
# }

module "vm_mod" {
  depends_on  = [module.vnet_mod]
  # name_vnet = module.vnet_mod.subnet1
  source      = "../../Child_Module_Dynamic_block/azurerm_virtual_machine"
  vm_name     = "dev-vm"
  rg_name     = module.vnet_mod.rg_name1
  nic_name    = "nic21"
  location_vm = "mexicocentral"
  username    = "adminuser"
  password    = "Pasword@#123"
  vm_size     = "Standard_F2"
  vnet_name = module.vnet_mod.vnet_name1
  # vnet_name = "dev_vnet"
  # subnet_id   = module.vnet_mod.subnet3_id # here we are consuming the value from output block and providing the output block name
  subnet_id = module.vnet_mod.first_subnet_id
}

output "vm_private_ip"{  
    value = module.vm_mod.vm
}

# output "subnet_id" {
#   value = module.vm_mod.subnet_id1
# }

# output "subnet_id" {
#   value = module.vm_mod.subnet_id1
# }