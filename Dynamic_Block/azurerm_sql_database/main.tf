data "azurerm_mssql_server" "data_sql_server" {
  for_each            = var.sql_database
  name                = each.value.sql_server_name
  resource_group_name = each.value.rg_name
}

resource "azurerm_mssql_database" "my_sql_database" {
  for_each     = var.sql_database
  name         = each.value.sql_database_name
  server_id    = data.azurerm_mssql_server.data_sql_server[each.key].id
  collation    = each.value.collation
  license_type = each.value.license_type
  max_size_gb  = each.value.size
  sku_name     = each.value.sku_name
  enclave_type = each.value.enclave_type
  tags         = each.value.tags
}

