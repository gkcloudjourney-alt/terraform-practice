data "azurerm_key_vault" "gk_keyvault" {
  name                = "azureb61kv-gk"
  resource_group_name = "COMMON-RG"
}

resource "azurerm_key_vault_secret" "tf_gen_password" {
  name         = "tf-gen-password"
  value        = random_password.password.result
  key_vault_id = data.azurerm_key_vault.gk_keyvault.id
}

data "azurerm_key_vault_secret" "cosmos_conn_string" {
  name         = "cosmos-conn-string"
  key_vault_id = data.azurerm_key_vault.gk_keyvault.id
}

# Accessing Existing Secret with Emphermal Resource From Key Vault
ephemeral "azurerm_key_vault_secret" "cosmos_conn_string_ephemeral" {
  name         = "cosmos-conn-string"
  key_vault_id = data.azurerm_key_vault.gk_keyvault.id
}

output "secret_value" {
  value     = data.azurerm_key_vault_secret.cosmos_conn_string.value
  sensitive = true
}

