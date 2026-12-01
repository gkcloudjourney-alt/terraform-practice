terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.15.0"
    }
    google = {
      source  = "hashicorp/google"
      version = "8.12.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
}

provider "google" {
  # Configuration options
}

provider "aws" {
  # Configuration options
}

