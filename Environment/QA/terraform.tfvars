rgx={
    rg1={
        resource_group_name="Git_Flow"
        location="eastus"
    }
}

vnetx={
    vnet1={
        virtual_network_name="DQP"
        location="eastus"
        resource_group_name="Git_Flow"
        address_space=["10.0.0.0/16"]
    }
}

snetx={
    snet1={
        subnet_name="qa_Subnet"
        resource_group_name="Git_Flow"
        virtual_network_name="landboundary"
        address_prefixes=["10.0.1.0/24"]
    }

    #  snet2={
    #     subnet_name="QA_Subnet"
    #     resource_group_name="Jhingalala"
    #     virtual_network_name="landboundary"
    #     address_prefixes=["10.0.2.0/24"]
    # }
    #  snet3={
    #     subnet_name="Prod_Subnet"
    #     resource_group_name="Jhingalala"
    #     virtual_network_name="landboundary"
    #     address_prefixes=["10.0.3.0/24"]
    # }
}


nicx={
    nic1={
        network_interface_name="Dev_nic"
        location="eastus"
        resource_group_name="Git_Flow"
        subnet_name="Fundboundary"
        virtual_network_name="landboundary"
        pip_name="Dev_pip"
    }
#  nic2={
#         network_interface_name="QA_nic"
#         location="eastus"
#         resource_group_name="jhingalala"
#         subnet_name="Fundboundary"
#         virtual_network_name="landboundary"
#         pip_name="Dev_pip"
#     }
#      nic3={
#         network_interface_name="Prod_nic"
#         location="eastus"
#         resource_group_name="jhingalala"
#         subnet_name="Fundboundary"
#         virtual_network_name="landboundary"
#         pip_name="Dev_pip"
#     }

}


pipx={

    # pip1={
    #     pip_name="Dev_pip"
    #     resource_group_name="jhingalala"
    #     location="eastus"
    # }
    #   pip2={
    #     pip_name="QA_pip"
    #     resource_group_name="jhingalala"
    #     location="eastus"
    # }
      pip3={
        pip_name="Prod_pip"
        resource_group_name="jhingalala"
        location="eastus"
    }


}

vmx={
    vm1={
        virtual_machine_name="QA"
        resource_group_name="Jhingalala"
        #  virtual_network_name="landboundary"
         location="eastus"
         vm_size="Standard_D2as_v4"
        username="qausername"
        password="qapassword"
         network_interface_name="Dev_nic"


    }
}

# m2={
#         virtual_machine_name="QA"
#         resource_group_name="Jhingalala"
#         #  virtual_network_name="landboundary"
#          location="eastus"
#          vm_size="Standard_D2s_v4"
#         #  admin_username="Lelo"
#          network_interface_name="QA_nic"


#     }

#     m3={
#         virtual_machine_name="Prod"
#         resource_group_name="Jhingalala"
#         #  virtual_network_name="landboundary"
#          location="eastus"
#          vm_size="Standard_D2als_v7"
#         #  admin_username="Lelo"
#          network_interface_name="Prod_nic"


#     }

# }