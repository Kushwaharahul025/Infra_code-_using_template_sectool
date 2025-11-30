variable "rgs" {
     type = map(object({
        name = string
        location = string
        tags = map(string)
    }))
}

variable "dev_acr" {}
variable "dev_aks" {}
variable "dev_key_vault" {}



# variable "devpip" {
#      type = map(object({
#         name = string
#         location = string
#          pip_name = string
#          sku = string
#         tags = map(string)
#     }))
# }