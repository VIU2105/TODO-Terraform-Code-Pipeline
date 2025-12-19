resource "azurerm_storage_account" "stg1" {
    for_each = var.stg
    name = each.value.stg_name
    resource_group_name = each.value.rg_name
    location = each.value.location
    account_tier = each.value.account_tier 
    account_replication_type = each.value.account_replication_type
    access_tier = each.value.access_tier 
    min_tls_version = each.value.min_tls_version 
    tags = each.value.tags
}

resource "azurerm_storage_container" "cont1" {
    for_each = var.stg
  name                  = each.value.container_name
#   storage_account_name = it deprecated
  storage_account_id    = azurerm_storage_account.stg1[each.key].id
  container_access_type = each.value.container_access_type
  default_encryption_scope = each.value.default_encryption_scope
}

output "storage_account" {
value ={for key, stg in azurerm_storage_account.stg1 :
    key => stg.name
}
}