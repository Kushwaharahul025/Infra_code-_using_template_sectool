rgs = {
    rg1 = {
        name = "infra_sonar1"
        location = "west Europe"
        tags = {
            "Environment" = "dev"
        }
        
    }
    
#        rg_vm = {
#         rg_name = "tinku1"
#         location = "westus2"
#         tags = {
#             "Environment" = "dev"
#     }

# }
}



dev_acr = {
    acr1 = {
             acr_name   = "devacrsonar"
        resource_group_name  = "infra_sonar1"
             location   = "west Europe"
             sku = "Standard"
             admin_enabled = "false"
             tags       = {
             "Environment" = "dev"

  }
    }
}

dev_aks = {
    aks1 = {

  aks_name   = "devaks-sonar1"
  location   = "West Europe"
  resource_group_name   = "infra_sonar1"
  dns_prefix = "aks-dev-todoapp"
  default_node_pool =  {
    worker = {
     pool_name = "worker1"
  node_count = 1
  vm_size = "Standard_D2s_v4"
    }
  }

    }
}



dev_key_vault = {
    key1 = {
         key_name = "tinku-key-dev6-sonar1"
  location    = "west Europe"
  resource_group_name = "infra_sonar1"
    }
}








# devpip = {

#     pip1 = {
#   pip_name = "devpip1"
#   name  = "dev1"
#   location = "West US"
#   sku      = "Standard"
#   tags     = {
#     "Environment" = "dev"
#   }
#     }
# }
