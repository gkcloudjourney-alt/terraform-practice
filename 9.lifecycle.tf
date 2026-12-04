resource "random_integer" "priority" {
  count = 3
  min = 10000
  max = 50000
}

resource "azurerm_storage_account" "devstraccounts" {
  count = 3
  name                     = "gkstorageacc-${element(random_integer.priority[*].result, count.index)}"
  resource_group_name      = azurerm_resource_group.rg1.name
  location                 = azurerm_resource_group.rg1.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    Env   = var.env
    Batch = var.batch
    Owner = var.owner
  }

  lifecycle {
    # create_before_destroy = true
    prevent_destroy       = true
    # ignore_changes        = [tags]
  }
}