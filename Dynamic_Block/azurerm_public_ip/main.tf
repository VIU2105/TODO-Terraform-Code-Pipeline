

resource "azurerm_public_ip" "pip" {
  for_each            = var.pip
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
  tags                = each.value.tags
  sku = each.value.sku
  zones = each.value.zones
  ip_version = each.value.ip_version

}

output "Public_ip" {
#   value = azurerm_public_ip.pip["pip1"].ip_address this will fail in case of for_each
value ={for key, pip in azurerm_public_ip.pip :
    key => pip.ip_address
}
}