# Resource Group

variable "rg_name" {
  description = "Name of the resource group"
  type        = string
  #default     = "gk-rg-1"
}

variable "rg_location" {
  description = "Location of the resource group"
  type        = string
  #default     = "eastus"
}

variable "env" {
  description = "Environment of the resource group"
  type        = string
  #default     = "Prod"
}

variable "batch" {
  description = "Batch Number"
  type        = number
  #default     = 61
}

variable "owner" {
  description = "Owner of the resource group"
  type        = string
  #default     = "Ragini"
}

# Virtual Network

variable "vnet1_address_space" {
  type    = list(any)
  #default = ["10.61.0.0/16"]
}

variable "vnet1_dns_servers" {
  type    = list(any)
  #default = ["8.8.8.8", "8.8.4.4"]
}


# Subnets
variable "vnet1_subnet_names" {
  type    = list(any)
  #default = ["appservers", "dbservers", "webservers"]
}

variable "vnet1_subnet_cidrs" {
  type    = list(any)
  #default = ["10.61.1.0/24", "10.61.2.0/24", "10.61.3.0/24"]

}