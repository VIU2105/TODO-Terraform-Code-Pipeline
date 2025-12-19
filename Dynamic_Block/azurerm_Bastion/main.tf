
data "azurerm_public_ip" "b_pip" {
  for_each = var.bastion
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
}
data "azurerm_subnet" "b_subnet" {
  for_each = var.bastion
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}
resource "azurerm_bastion_host" "bastion_dev" {
    for_each = var.bastion
  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  sku = each.value.sku
  ip_connect_enabled = each.value.ip_connect_enabled #if its false then bastion se IP-address ke through connect nahi hoga — VM ke Name ke through hoga.
  file_copy_enabled = each.value.file_copy_enabled  #File tranfer enabled

  ip_configuration {
    name                 = each.value.ip_configuration_name
    subnet_id            = data.azurerm_subnet.b_subnet[each.key].id # Always remember that bastion have it own dedicated subnet name
    public_ip_address_id = data.azurerm_public_ip.b_pip[each.key].id
  }
}