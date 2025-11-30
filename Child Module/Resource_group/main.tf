# resource "azurerm_resource_group" "dev1" {

#  name = var.rg_name
#     location = var.location
#     tags = var.tags

# }

resource "azurerm_resource_group" "dev1" {
for_each = var.resource_group
name = each.value.name
location = each.value.location
tags = each.value.tags
lifecycle {
  prevent_destroy = true
}

}