data "azurerm_key_vault" "userhub" {
  name                = "userhub-secrets-ibmax001"
  resource_group_name = "UserHub-Security"
}

resource "azurerm_role_assignment" "vm_keyvault_secrets" {
  scope                = data.azurerm_key_vault.userhub.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_linux_virtual_machine.userhub.identity[0].principal_id
}