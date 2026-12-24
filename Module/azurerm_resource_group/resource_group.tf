variable "rgx"{

}

resource "azurerm_resource_group" "rg"{
    for_each=var.rgx
    name=each.value.resource_group_name
    location=each.value.location
}