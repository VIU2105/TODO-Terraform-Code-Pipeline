variable "key_vault" {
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