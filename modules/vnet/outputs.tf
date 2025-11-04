output "vnet_id" {
  value = azurerm_virtual_network.this.id
}
output "private_subnet_ids" {
  value = { for k, v in azurerm_subnet.private : k => v.id }
}
