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

