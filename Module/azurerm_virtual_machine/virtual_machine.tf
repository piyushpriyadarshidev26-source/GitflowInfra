variable "vmx"{

}

resource "azurerm_linux_virtual_machine" "vm" {
    for_each=var.vmx
  name                = each.value.virtual_machine_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.vm_size
  admin_username      = data.azurerm_key_vault_secret.name[each.key].value
  admin_password      =data.azurerm_key_vault_secret.pwd[each.key].value
  network_interface_ids = [
    data.azurerm_network_interface.dnic[each.key].id
  ]
  disable_password_authentication="false"

#   admin_ssh_key {
#     username   = "adminuser"
#     public_key = file("~/.ssh/id_rsa.pub")
#   }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}