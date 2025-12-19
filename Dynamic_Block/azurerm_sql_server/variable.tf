variable "sql_server" {
    type = map(object({
        kv_name= string
        sql_name = string
        rg_name = string
        secret_username = string
        secret_password = string
        location = string
        version = string
        tls = string
        tags = optional(map(string))
    }))
}