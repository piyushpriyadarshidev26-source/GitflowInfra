variable "nicx"{
    
}



resource "azurerm_network_interface" "nic" {
    for_each=var.nicx
  name                = each.value.network_interface_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

#nic kisi subnet se attach rahega
  ip_configuration {
    name                          = "internal"
    public_ip_address_id          = data.azurerm_public_ip.dpip[each.key].id
    subnet_id                     = data.azurerm_subnet.dsnet[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}