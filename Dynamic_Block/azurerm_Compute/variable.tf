variable "nic" {
  type = map(object({
    pip_name = string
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


variable "vms" {
  type = map(object({
  vm_name = string
  rg_name = string 
  location = string 
 size                = string
  # after adding the key vault and secret below 2 argument not required
  # admin_username      = string
  # admin_password = string
    kv_name = string
  secret_username = string
  secret_password = string
  custom_data = string
  disable_password_authentication = bool
    os_disk = map(object({
    caching              = string
    storage_account_type = string
  }))
  source_image_references= map(object({
  
    publisher = string
    offer     = string
    sku       = string
    version   = string
  }))
  tags = optional(map(string))
  }))
}