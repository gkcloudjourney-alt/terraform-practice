# we need to use Terraform Workspace to manage multiple environments (dev, uat, prod) with the same Terraform codebase.
# Each environment will have its own state file and variable values.
# The following are the variable values for the UAT environment.

rg_name = "gk-uat-rg-1"
rg_location = "eastus"
env = "uat"
batch = 61
owner = "Ragini"
vnet1_address_space = ["10.81.0.0/16"]
vnet1_dns_servers = ["8.8.8.8", "8.8.4.4"]
vnet1_subnet_names = ["uat-appservers", "uat-dbservers", "uat-webservers"]
vnet1_subnet_cidrs = ["10.81.1.0/24", "10.81.2.0/24", "10.81.3.0/24"]