

resource "azurerm_resource_group" "rg1" {
  name     = var.rg_name
  location = var.rg_location
  tags = {
    Env   = var.env
    Batch = var.batch
    Owner = var.owner
  }
}

