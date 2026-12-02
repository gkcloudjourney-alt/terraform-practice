resource "azurerm_network_security_group" "nsg1" {
  name                = "${var.rg_name}-nsg-1"
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name

  tags = {
    Env   = var.env
    Batch = var.batch
    Owner = var.owner
  }
}

# Associate the NSG with a subnet
resource "azurerm_subnet_network_security_group_association" "subnet_nsg_association" {
  # count = 3 # 0 1 2
  count = length(var.vnet1_subnet_names)

  # Splat Syntax to get the subnet ID from the azurerm_subnet resource
  subnet_id                 = element(azurerm_subnet.vnet_subnets.*.id, count.index)
  # subnet_id = element(azurerm_subnet.vnet_subnets[*].id, count.index)
  network_security_group_id = azurerm_network_security_group.nsg1.id
}

resource "azurerm_network_security_rule" "security_rule_allow_all" {
  name                        = "Allow_All_Traffic"
  priority                    = 1000
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.rg1.name
  network_security_group_name = azurerm_network_security_group.nsg1.name
}