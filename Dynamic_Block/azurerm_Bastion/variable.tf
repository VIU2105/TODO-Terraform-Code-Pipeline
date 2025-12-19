variable "bastion"{
    type =map(object({
        bastion_name = string
        rg_name = string
        location= string
        vnet_name = string
        subnet_name = string
        pip_name = string
        ip_configuration_name = string
        sku = optional(string)
        file_copy_enabled = optional(bool)
        ip_connect_enabled = optional(bool)
    }))
}