module "resource_group"{
    source="../../Module/azurerm_resource_group"
    rgx=var.rgx
}

module "virtual_network"{
    source="../../Module/azurerm_virtual_network"
    depends_on=[module.resource_group]
    vnetx=var.vnetx
}
module "subnet"{
    source="../../Module/azurerm_subnet"
    depends_on=[module.resource_group,module.virtual_network]
    snetx=var.snetx
}

module "nic"{
    source="../../Module/azurerm_network_interface"
    depends_on=[module.resource_group,module.virtual_network,module.subnet,module.pip]
    nicx=var.nicx
}

module "pip"{
    source="../../Module/azurerm_public_ip"
    depends_on=[module.resource_group,module.virtual_network,module.subnet]
    pipx=var.pipx

}

module "virtual_machine"{
    source="../../Module/azurerm_virtual_machine"
    depends_on=[module.resource_group,module.virtual_network,module.subnet,module.nic]
    vmx=var.vmx
}