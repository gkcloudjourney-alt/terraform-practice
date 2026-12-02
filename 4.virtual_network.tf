
resource "azurerm_virtual_network" "vnet1" {
  name = "${var.rg_name}-vnet-1"
  # vnet1 has implicit dependencies on resource group
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name
  address_space       = var.vnet1_address_space
  dns_servers         = var.vnet1_dns_servers

  tags = {
    Env   = var.env
    Batch = var.batch
    Owner = var.owner
  }
}