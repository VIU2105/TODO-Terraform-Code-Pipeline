variable "sql_database" {
  type = map(object({
    sql_database_name = string
    collation         = string
    license_type      = string
    size              = number
    sku_name          = string
    enclave_type      = string
    tags              = optional(map(string))
    rg_name           = string
    sql_server_name   = string
  }))
}
