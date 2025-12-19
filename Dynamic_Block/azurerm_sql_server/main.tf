data "azurerm_key_vault" "kv_name" {
  for_each = var.sql_server
  name                = each.value.kv_name
  resource_group_name = each.value.rg_name
}

data "azurerm_key_vault_secret" "sql_username" {
  for_each = var.sql_server
  name         = each.value.secret_username
  key_vault_id = data.azurerm_key_vault.kv_name[each.key].id
}

data "azurerm_key_vault_secret" "sql_password" {
  for_each = var.sql_server
  name         = each.value.secret_password
  key_vault_id = data.azurerm_key_vault.kv_name[each.key].id
}

resource "azurerm_mssql_server" "mysql_s" {
  for_each = var.sql_server
  name                         = each.value.sql_name
  resource_group_name          = each.value.rg_name
  location                     = each.value.location
  version                      = each.value.version
  administrator_login          = data.azurerm_key_vault_secret.sql_username[each.key].value
  administrator_login_password = data.azurerm_key_vault_secret.sql_password[each.key].value
  minimum_tls_version          = each.value.tls
  tags = each.value.tags
}