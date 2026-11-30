output "public_ip" {
  value = azurerm_public_ip.public_ip.ip_address
}

output "ssh_command" {
  value = "ssh ${var.admin_username}@${azurerm_public_ip.public_ip.ip_address}"
}

output "frontend_url" {
  value = "http://${azurerm_public_ip.public_ip.ip_address}:3000"
}

output "backend_url" {
  value = "http://${azurerm_public_ip.public_ip.ip_address}:5000"
}