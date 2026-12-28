terraform{
    required_providers{
        azurerm={
            source="hashicorp/azurerm"
            version="5.0"
        }
    }

    backend "azurerm"{
        storage_account_name="bhandaristg"
        container_name="bhandar"
        resource_group_name="Bhandar-Rg"
        key="prodtfstate"

    }
}

provider "azurerm"{
    features{

    }
}