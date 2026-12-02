data "azurerm_key_vault" "gk_keyvault" {
  name                = "azureb61kv-gk"
  resource_group_name = "COMMON-RG"
}

resource "azurerm_key_vault_secret" "tf_gen_password" {
  name         = "tf-gen-password"
  value        = random_password.password.result
  key_vault_id = data.azurerm_key_vault.gk_keyvault.id
}
