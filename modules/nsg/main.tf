resource "azurerm_network_security_group" "nsg" {
  count = length(var.nsg_name)
  name                = var.nsg_name[count.index]
  location            = var.location
  resource_group_name = var.rg_name
}

resource "azurerm_network_security_rule" "rule" {
  count = length(var.nsg_name)
  name                        = "allow-ssh-${count.index}"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = var.rg_name
  network_security_group_name = azurerm_network_security_group.nsg[count.index].name
}

resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
  count = length(var.subnet_ids)
  subnet_id                 = var.subnet_ids[count.index]
  network_security_group_id = azurerm_network_security_group.nsg[count.index].id
}
