variable "nsg_rule" {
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