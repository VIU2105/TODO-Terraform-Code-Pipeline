data "azurerm_client_config" "ad_config" {}

resource "azurerm_key_vault" "key_vault" {
    for_each = var.key_vault
  name                        = each.value.kv_name
  location                    = each.value.kv_location
  resource_group_name         = each.value.rg_name
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.ad_config.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = true
  enabled_for_deployment      = each.value.enabled_for_deployment 
#   rbac_authorization_enabled =  each.value.rbac_authorization_enabled
  public_network_access_enabled = each.value.public_network_access_enabled
  sku_name = "standard"

    dynamic "access_policy" {
        for_each = each.value.access_policy1
        content{
    tenant_id = data.azurerm_client_config.ad_config.tenant_id
    object_id = data.azurerm_client_config.ad_config.object_id

    key_permissions = access_policy.value.key_permissions

    secret_permissions = access_policy.value.secret_permissions

    storage_permissions = access_policy.value.storage_permissions
  }
  }
}