
resource "azurerm_subnet" "vnet_subnets" {
  #count = 3 # 0 1 2
  count = length(var.vnet1_subnet_names)
  name  = element(var.vnet1_subnet_names, count.index)
  # subnets has implicit dependencies on resource group and virtual network
  resource_group_name  = azurerm_resource_group.rg1.name
  virtual_network_name = azurerm_virtual_network.vnet1.name
  address_prefixes     = [element(var.vnet1_subnet_cidrs, count.index)]
}
