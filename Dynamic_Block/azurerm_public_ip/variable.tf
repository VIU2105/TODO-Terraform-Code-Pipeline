variable "pip" {
  type = map(object({
    pip_name          = string
    rg_name           = string
    location          = string
    allocation_method = string
    tags              = optional(map(string))
    zones             = optional(list(string))
    ip_version        = optional(string)
    sku               = optional(string)
  }))
}