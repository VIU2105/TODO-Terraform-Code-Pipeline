data "azurerm_key_vault" "key_vault" {
    for_each = var.kv_secret
  name                = each.value.kv_name
  resource_group_name = each.value.rg_name
}
# resource "azurerm_key_vault_secrets" "kv_secret" {} # ye ek dep

resource "azurerm_key_vault_secret" "kv_secret" {
    for_each = var.kv_secret
  name         = each.value.secret_name  
  value        = each.value.secret_value
  key_vault_id = data.azurerm_key_vault.key_vault[each.key].id
}