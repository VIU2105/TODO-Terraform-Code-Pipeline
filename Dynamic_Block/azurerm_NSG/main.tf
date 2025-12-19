data "azurerm_subnet" "nsg_subnet" {
    for_each = var.nsg_rule
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

resource "azurerm_network_security_group" "nsg1" {
    for_each = var.nsg_rule
  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  dynamic "security_rule" {
    for_each = each.value.rule  # this value will be passed from tfvars which is map
    content {
    name                       = security_rule.value.rule_name
    priority                   = security_rule.value.priority
    direction                  = security_rule.value.direction
    access                     = security_rule.value.access
    protocol                   = security_rule.value.protocol
    source_port_range          = security_rule.value.source_port_range
    destination_port_ranges     = security_rule.value.destination_port_ranges
    source_address_prefix      = security_rule.value.source_address_prefix
    destination_address_prefix = security_rule.value.destination_address_prefix
  }
  }
  tags = each.value.tags
}

resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
    for_each = var.nsg_rule
  subnet_id                 = data.azurerm_subnet.nsg_subnet[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg1[each.key].id
}