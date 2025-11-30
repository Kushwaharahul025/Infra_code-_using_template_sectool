
module "rg1" {
    source = "../../Child Module/Resource_group"
    resource_group = var.rgs
}


module "acr" {
  depends_on = [module.rg1]
  source     = "../../Child Module/ACR"
  dev_acr   = var.dev_acr
}

module "aks" {
  depends_on = [module.rg1]
  source     = "../../Child Module/K8S"
  dev_aks = var.dev_aks
  
}

module "kv" {
  depends_on = [ module.rg1 ]
  source = "../../Child Module/Azure_Keyvault"
  key_vault = var.dev_key_vault
}



# module "pip" {
#   depends_on = [module.rg1 ]
#   source   = "../../Child Module/Public_ip"
#   for_each = var.devpip
#   pip_name = each.value.pip_name
#   rg_name  = each.value.name
#   location = each.value.location
#   sku      = each.value.sku
#   tags     = each.value.tags
# }