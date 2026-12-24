rgx={
    rg1={
        resource_group_name="jhingalala"
        location="eastus"
    }
}

vnetx={
    vnet1={
        virtual_network_name="landboundary"
        location="eastus"
        resource_group_name="jhingalala"
        address_space=["10.0.0.0/16"]
    }
}

snetx={
    snet1={
        subnet_name="Fundboundary"
        resource_group_name="Jhingalala"
        virtual_network_name="landboundary"
        address_prefixes=["10.0.1.0/24"]
    }
}


nicx={
    nic1={
        network_interface_name="AdharCard"
        location="eastus"
        resource_group_name="jhingalala"
        subnet_name="Fundboundary"
        virtual_network_name="landboundary"
        pip_name="loaded_pip"
    }
}


pipx={

    pip1={
        pip_name="loaded_pip"
        resource_group_name="jhingalala"
        location="eastus"
    }
}

vmx={
    vm1={
        virtual_machine_name="Loading"
        resource_group_name="Jhingalala"
         virtual_network_name="landboundary"
         location="eastus"
         vm_size="Standard_D2als_v7"
        #  admin_username="Lelo"
         network_interface_name="AdharCard"


    }
}