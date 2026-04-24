resource "azurerm_route_table" "rt" {
  name                = var.route_table_name
  location            = var.location
  resource_group_name = var.resource_name
}

resource "azurerm_route" "route" {
  name                = var.route_name
  resource_group_name = var.resource_name
  route_table_name    = azurerm_route_table.rt.name
  address_prefix      = var.address_prefix
  next_hop_type       = var.next_hop_type
}

resource "azurerm_subnet_route_table_association" "rt_assoc" {
  subnet_id      = var.subnet_id
  route_table_id = azurerm_route_table.rt.id
}
