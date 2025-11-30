# variable "acr_name" {}
# variable "rg_name" {}
# variable "location" {}
# variable "tags" {}

variable "dev_acr" {
     type = map(object({
        resource_group_name = string
        location = string
         acr_name = string
         admin_enabled = string
         sku = string
        tags = map(string)
    }))
}