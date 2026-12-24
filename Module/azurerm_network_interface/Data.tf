
data "azurerm_subnet" "dsnet"{
    for_each=var.nicx
    name=each.value.subnet_name
    virtual_network_name=each.value.virtual_network_name
    resource_group_name=each.value.resource_group_name
}


data "azurerm_public_ip" "dpip" {
    for_each=var.nicx
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}