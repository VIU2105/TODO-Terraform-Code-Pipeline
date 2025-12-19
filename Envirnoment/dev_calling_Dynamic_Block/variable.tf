# ressource group variable
variable "mod_rg" {
  type = map(object({
    name       = string
    location   = string
    managed_by = string
    tags       = optional(map(any))
  }))
}

#Vnet and subnet variable
variable "mod_vnet_subnet" {
  type = map(object({
    vnet_name     = string
    rg_name       = string
    location      = string
    address_space = list(string)
    tags          = optional(map(string))
    subnet_v = optional(list(object({ # list main value jayegi ye hume registry se pta chala 
      name             = string
      address_prefixes = list(string)
    })), []) # here we are passing the [] list value 
  }))
}

#Nic variable
variable "mod_nic1" {

  type = map(object({
    pip_name    = optional(string)
    nic_name    = string
    location    = string
    rg_name     = string
    subnet_name = string
    vnet_name   = string
    ip_conf = map(object({
      name               = string
      private_ip         = string
      private_ip_version = optional(string)
      public_ip          = optional(string)
    }))
  }))
}

variable "mod_vms" {
  type = map(object({
    vm_name                         = string
    rg_name                         = string
    location                        = string
    size                            = string
    # admin_username                  = string
    # admin_password                  = string
      kv_name = string
  secret_username = string
  secret_password = string
    disable_password_authentication = bool
    custom_data = optional(string)
    os_disk = map(object({
      caching              = string
      storage_account_type = string
    }))
    source_image_references = map(object({

      publisher = string
      offer     = string
      sku       = string
      version   = string
    }))
    tags = optional(map(string))
  }))
}

variable "mod_pip" {
  type = map(object({
    pip_name          = string
    rg_name           = string
    location          = string
    allocation_method = string
    tags              = optional(map(string))
    zones             = optional(list(string)) # collection containing the availability zone
    ip_version        = optional(string)
    sku               = optional(string)
  }))
}

variable "mod_key_vault" {
    type= map(object({
        kv_name = string
        kv_location = string
        rg_name = string
        enabled_for_deployment = optional(string)
        rbac_authorization_enabled = optional(bool)
        public_network_access_enabled = optional(bool)
        access_policy1 = optional(map(object({
                key_permissions = list(string)
                secret_permissions = list(string)
                storage_permissions = list(string)
        })))
    }))  
}

variable "mod_kv_secret" {
    type = map(object({
        kv_name = string
        rg_name = string
        secret_name = string
        secret_value = string
    }))  
}

# variable "mod_stg" {
#   type = map(object({
#     stg_name = string
#     rg_name = string
#     location = string
#     account_tier = string
#     account_replication_type = string
#     access_tier = optional(string)
#     min_tls_version = optional(string)
#     tags = optional(map(string))
#     # below are argument of container
#     container_name = string
#     container_access_type = string
#     default_encryption_scope = optional(string)
#   }))
# }

variable "mod_sql_server" {
   type = map(object({
        sql_name = string
        kv_name = string
        rg_name = string
        secret_username = string
        secret_password = string
        location = string
        version = string
        tls = string
        tags = optional(map(string))
    }))
}

variable "mod_sql_database" {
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

# variable "mod_bastion"{
#     type =map(object({
#         bastion_name = string
#         rg_name = string
#         location= string
#         vnet_name = string
#         subnet_name = string
#         pip_name = string
#         ip_configuration_name = string
#         sku = optional(string)
#         file_copy_enabled = optional(bool)
#         ip_connect_enabled = optional(bool)
#     }))
# }


variable "mod_nsg_rule" {
type = map(object({
    nsg_name = string
    location = string
    rg_name = string
    subnet_name = string
    vnet_name = string
    rule = map(object({
        rule_name                    = string
    priority                   = number
    direction                  = string
    access                     = string    
    protocol                   = string
    source_port_range          = string
    destination_port_ranges     = list(string)
    source_address_prefix      = string
    destination_address_prefix =string
    }))
    tags = optional(map(string))
}))
   
}