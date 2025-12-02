variable "rgs" {
     type = map(object({
        name = string
        location = string
        tags = map(string)
    }))
}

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
variable "dev_aks" {
     type = map(object({
        resource_group_name = string
        location = string
         aks_name = string
         dns_prefix = string
         default_node_pool = map(object({
        pool_name = string
        node_count = number
        vm_size = string
         }))
        
        
    }))
}
variable "dev_key_vault" {
    type = map(object({
     key_name = string
  location    = string
  resource_group_name = string
  }))
}



# variable "devpip" {
#      type = map(object({
#         name = string
#         location = string
#          pip_name = string
#          sku = string
#         tags = map(string)
#     }))
# }