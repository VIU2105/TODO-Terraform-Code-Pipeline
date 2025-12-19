variable "stg" {
  type = map(object({
    stg_name = string
    rg_name = string
    location = string
    account_tier = string
    account_replication_type = string
    access_tier = optional(string)
    min_tls_version = optional(string)
    tags = optional(map(string))
    container_name = string
    container_access_type = string
    default_encryption_scope = optional(string)
  }))
}
