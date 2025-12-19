variable "vnet"{
    type = map(object({
        vnet_name= string
        rg_name= string
        location= string
        address_space = list(string)
        tags = optional(map(string))
        subnet_v = optional(list(object({   # list main value jayegi ye hume registry se pta chala 
            name = string
            address_prefixes = list(string)
        })),[]) # here we are passing the [] list value 
    }))
}