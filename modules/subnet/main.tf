# resource "azurerm_subnet" "subnet" {
#   name                 = var.subnet_name
#   resource_group_name  = var.rg_name
#   virtual_network_name = var.vnet_name
#   address_prefixes     = var.address_prefix
# }
resource "azurerm_subnet" "sub" {
  count = length(var.subnet_name)
  name = var.subnet_name[count.index]
  resource_group_name = var.rg_name
  virtual_network_name = var.vnet_name
  address_prefixes = [var.address_prefixes[count.index]]
}