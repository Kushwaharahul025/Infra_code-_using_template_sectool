
# variable "rg_name" {}
# variable "location" {}
# variable "tags" {}

variable "resource_group" {
     type = map(object({
        name = string
        location = string
        tags = map(string)
    }))
}