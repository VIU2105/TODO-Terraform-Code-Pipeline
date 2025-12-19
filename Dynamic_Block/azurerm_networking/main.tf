resource "azurerm_virtual_network" "vnet_subnet" {
    for_each = var.vnet
  name                = each.value.vnet_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  address_space       = each.value.address_space
  tags                = each.value.tags

  dynamic "subnet" {
    for_each = lookup(each.value , "subnet_v" ,[]) # ab humne 
  content{
    name             = subnet.value.name  # here subnet.key is 0 and 1
    address_prefixes = subnet.value.address_prefixes
    }
  }

  
}

# Outputs to expose subnet information for each vnet
output "vnet_subnets" {
  description = "Map of vnet key => list of subnet objects (name, address_prefixes, id after create)"
  value = { for k, v in azurerm_virtual_network.vnet_subnet : k => v.subnet }
}

output "first_subnet_id_by_vnet" {
  description = "Map of vnet key => id of the first subnet (empty string if none)"
  value = { for k, v in azurerm_virtual_network.vnet_subnet : k => try(tolist(v.subnet)[0].id, "") }
}