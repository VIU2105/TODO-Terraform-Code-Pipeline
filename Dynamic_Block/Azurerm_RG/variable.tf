variable "rgs1" {
  type = map(object({
    name       = string
    location   = string
    managed_by = string
    tags       = optional(map(string))
  }))
}