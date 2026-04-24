output "lb_id" {
  value = azurerm_lb.lb.id
}

output "public_ip" {
  value = azurerm_public_ip.lb_pip.ip_address
}