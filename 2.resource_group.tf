resource "azurerm_resource_group" "rg1" {
  name     = "gk-rg-1"
  location = "eastus"
   tags = {
    Env = "Prod"
    Batch = 61
    Owner = "Ragini"
    DeployedBy = "Terraform"
  }
}

resource "azurerm_resource_group" "rg2" {
  name     = "gk-rg-2"
  location = "centralindia"
   tags = {
    Env = "Prod"
    Batch = 61
    Owner = "Sparks"
    DeployedBy = "Terraform"
  }
}

resource "azurerm_resource_group" "rg3" {
  name     = "gk-rg-3"
  location = "westus"
  tags = {
    Env = "Prod"
    Batch = 61
    Owner = "Samy"
    DeployedBy = "Terraform"
  }
}
