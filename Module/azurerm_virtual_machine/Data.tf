
data "azurerm_network_interface" "dnic"{
    for_each=var.vmx
    name=each.value.network_interface_name
    resource_group_name=each.value.resource_group_name
}

data "azurerm_key_vault" "dkey" {
  name                = "FSI333"
  resource_group_name = "Bhandar-Rg"
}

data "azurerm_key_vault_secret" "username"{
    name="username"
    key_vault_id = data.azurerm_key_vault.dkey.id
}

data "azurerm_key_vault_secret" "password"{
    name="password"
    key_vault_id = data.azurerm_key_vault.dkey.id
}
