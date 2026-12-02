# we need to use Terraform Workspace to manage multiple environments (dev, uat, prod) with the same Terraform codebase.
# Each environment will have its own state file and variable values.
# The following are the variable values for the Dev environment.

rg_name = "gk-dev-rg-1"
rg_location = "eastus"
env = "Dev"
batch = 61
owner = "Ragini"
vnet1_address_space = ["10.71.0.0/16"]
vnet1_dns_servers = ["8.8.8.8", "8.8.4.4"]
vnet1_subnet_names = ["dev-appservers", "dev-dbservers", "dev-webservers"]
vnet1_subnet_cidrs = ["10.71.1.0/24", "10.71.2.0/24", "10.71.3.0/24"]