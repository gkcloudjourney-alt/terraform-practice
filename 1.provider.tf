terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.15.0"
    }
    # google = {
    #   source  = "hashicorp/google"
    #   version = "8.12.0"
    # }
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "COMMON-RG"
    storage_account_name = "azb61datagk"
    container_name       = "terraform-state-file"
    key                  = "prod.tfstate"
    #use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
}

# provider "google" {
#   # Configuration options
# }

provider "aws" {
  # Configuration options
}

