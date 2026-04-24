# output "subnet_id" {
#   value = azurerm_subnet.subnet.id
# }
output "subnet" {
  value = azurerm_subnet.sub[*].name
}
output "subnet_ids" {
  value = azurerm_subnet.sub[*].id
  
}
  
