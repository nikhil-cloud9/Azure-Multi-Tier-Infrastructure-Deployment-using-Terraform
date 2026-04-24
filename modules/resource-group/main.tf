resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.rg_location
}
# resource "azurerm_resource_group" "newname" {
#   name     = var.resource_name
#   location = var.resource_location

# }
# resource "azurerm_resource_group" "demo" {
#   name = var.name
#   location = var.locaton
# }


# resource "azurerm_resource_group" "lion" {
#   name = var.name
#   location = var.location
# }

# resource "azurerm_resource_group" "killer" {
#   name     = var.rg_name
#   location = var.rg_location
# }