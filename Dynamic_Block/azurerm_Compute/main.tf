data "azurerm_key_vault" "kv_name" {
  for_each = var.vms
  name                = each.value.kv_name
  resource_group_name = each.value.rg_name
}

data "azurerm_key_vault_secret" "vm_username" {
  for_each = var.vms
  name         = each.value.secret_username
  key_vault_id = data.azurerm_key_vault.kv_name[each.key].id
}

data "azurerm_key_vault_secret" "vm_password" {
  for_each = var.vms
  name         = each.value.secret_password
  key_vault_id = data.azurerm_key_vault.kv_name[each.key].id
}

data "azurerm_public_ip" "d_pip" {
  for_each = var.nic
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
}

data "azurerm_subnet" "d_subnet" {
  for_each = var.nic
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}
resource "azurerm_network_interface" "nic" {
  for_each            = var.nic
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  dynamic "ip_configuration" { 
    for_each = each.value.ip_conf
    content {
      name                          = ip_configuration.value.name 
      subnet_id                     = data.azurerm_subnet.d_subnet[each.key].id # in data block we are using the for_each so key is using 
      private_ip_address_allocation = ip_configuration.value.private_ip 
      private_ip_address_version    = ip_configuration.value.private_ip_version
      public_ip_address_id = data.azurerm_public_ip.d_pip[each.key].id   
    }
  }
}

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each = var.vms
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.size
  admin_username = data.azurerm_key_vault_secret.vm_username[each.key].value
  admin_password = data.azurerm_key_vault_secret.vm_password[each.key].value
  disable_password_authentication = each.value.disable_password_authentication
  network_interface_ids = [
     azurerm_network_interface.nic[each.key].id, # here we are using the each.key because tfvars file we are passing same vlaue for each.key in vms variable is same as nic variable 
  ]

  dynamic "os_disk" {
    for_each = each.value.os_disk
    content {
    caching              = os_disk.value.caching
    storage_account_type = os_disk.value.storage_account_type
  }
  }

  dynamic "source_image_reference" {
    for_each = each.value.source_image_references
    content {
    publisher = source_image_reference.value.publisher
    offer     = source_image_reference.value.offer
    sku       = source_image_reference.value.sku
    version   = source_image_reference.value.version
  }
  }
  tags = each.value.tags
  custom_data = each.value.custom_data != null ? base64encode(file(each.value.custom_data)) : null

}
