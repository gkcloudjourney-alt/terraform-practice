resource "azurerm_storage_account" "stggk001" {
  name                     = "stggk001"
  resource_group_name      = azurerm_resource_group.rg1.name
  location                 = azurerm_resource_group.rg1.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    Env = var.env
  }

  #explicit dependency on Vnet
  depends_on = [azurerm_virtual_network.vnet1]
}

resource "azurerm_storage_account" "stggk002" {
  name                     = "stggk002"
  resource_group_name      = azurerm_resource_group.rg1.name
  location                 = azurerm_resource_group.rg1.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    Env = var.env
  }

  #explicit dependency on stggk001
  depends_on = [azurerm_storage_account.stggk001]
}

resource "azurerm_storage_account" "stggk003" {
  name                     = "stggk003"
  resource_group_name      = azurerm_resource_group.rg1.name
  location                 = azurerm_resource_group.rg1.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    Env = var.env
  }

  #explicit dependency on stggk002
  depends_on = [azurerm_storage_account.stggk002]
}