resource_group = {
  rg1 = {
    resource_group_name     = "rg-nextops-dev-ci-001"
    resource_group_location = "Central India"
  }

  rg2 = {
    resource_group_name     = "DR-rg-nextops-dev-ci-001"
    resource_group_location = "south India"
  }
}

virtual_network = {
  vnet1 = {
    name                = "vnet-nextops-dev-ci-001"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-ci-001"
    address_space       = ["10.10.0.0/16"]
  }
}

subnet = {

  subnet1 = {
    name                 = "snet-nextops-fe-dev"
    resource_group_name  = "rg-nextops-dev-ci-001"
    virtual_network_name = "vnet-nextops-dev-ci-001"
    address_prefixes     = ["10.10.1.0/24"]
  }

  subnet2 = {
    name                 = "snet-nextops-be-dev"
    resource_group_name  = "rg-nextops-dev-ci-001"
    virtual_network_name = "vnet-nextops-dev-ci-001"
    address_prefixes     = ["10.10.2.0/24"]
  }

  subnet3 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "rg-nextops-dev-ci-001"
    virtual_network_name = "vnet-nextops-dev-ci-001"
    address_prefixes     = ["10.10.3.0/26"]

  }
}

# virtual_machine = {
#   vm1 = {
#     name                = "vm-nextops-fe-dev-01"
#     location            = "Central India"
#     resource_group_name = "rg-nextops-dev-ci-001"
#     size                = "Standard_D2s_v5"
#     admin_username      = "azureadmin"
#     nic_name            = "nic-nextops-fe-dev-01"
#   }
# }

bastion = {
  bastion1 = {
    name                 = "azure_bastion"
    location             = "Central India"
    resource_group_name  = "rg-nextops-dev-ci-001"
    virtual_network_name = "vnet-nextops-dev-ci-001"
    subnet_name          = "AzureBastionSubnet"
    pip_name             = "bastion_pip"
    #dns_name            = "bastion-host-usa"
    ip_configuration = {
      name = "bastion-ip-config"
      #subnet_id            = azurerm_subnet.subnet["snet3"].id
      #public_ip_address_id = azurerm_public_ip.pip["pip3"].id

    }
  }
}

public_ip = {

  pip1 = {
    name                = "bastion_pip"
    resource_group_name = "rg-nextops-dev-ci-001"
    location            = "Central India"
    allocation_method   = "Static"
    # sku                 = "Standard"
  }

  pip2 = {
    name                = "pip-fe-dev"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-ci-001"
    allocation_method   = "Static"
  }

  pip3 = {
    name                = "pip-be-dev"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-ci-001"
    allocation_method   = "Static"
  }
}

nics = {

  nic1 = {
    name                 = "dev-nextops-fe-nic"
    location             = "Central India"
    resource_group_name  = "rg-nextops-dev-ci-001"
    pip_name             = "pip-fe-dev"
    subnet_name          = "snet-nextops-fe-dev"
    virtual_network_name = "vnet-nextops-dev-ci-001"
  }

  nic2 = {
    name                 = "dev-nextops-be-nic"
    location             = "Central India"
    resource_group_name  = "rg-nextops-dev-ci-001"
    pip_name             = "pip-be-dev"
    subnet_name          = "snet-nextops-be-dev"
    virtual_network_name = "vnet-nextops-dev-ci-001"

  }
}

linux_virtual_machine = {
  vm1 = {
    name                   = "dev-nextops.fe-vm01"
    resource_group_name    = "rg-nextops-dev-ci-001"
    location               = "Central India"
    vm_size                = "Standard_D2s_v6"
    admin_username         = "adminuser"
    admin_password         = "P@ssw0rd1234!"
    network_interface_name = "dev-nextops-fe-nic"
  }

  vm2 = {
    name                   = "dev-nextops.be-vm01"
    resource_group_name    = "rg-nextops-dev-ci-001"
    location               = "Central India"
    vm_size                = "Standard_D2s_v6"
    admin_username         = "adminuser"
    admin_password         = "P@ssw0rd1234!"
    network_interface_name = "dev-nextops-be-nic"
  }
}

nsg = {
  nsg1 = {
    name                = "dev-nextops-fe-vm01-nsg"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-ci-001"

    security_rule = {
      name                       = "nsg-rule-fe-vm01-dev"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges     = ["22", "80"]
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }

    tags = {
      environment = "dev"
    }
  }
  nsg2 = {
    name                = "dev-nextops-be-vm01-nsg"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-ci-001"

    security_rule = {
      name                       = "nsg-rule-be-vm01-dev"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges     = ["22", "8000"]
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }

    tags = {
      environment = "dev"
    }
  }
}