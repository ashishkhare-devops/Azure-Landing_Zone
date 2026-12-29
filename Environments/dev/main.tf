module "resource_group" {
  source = "../../Modules/Azurerm_Resource_group"
  rgs    = var.resource_group
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../Modules/Azurerm_virtual_network"
  vnets      = var.virtual_network
}

module "subnet" {
  depends_on = [module.resource_group, module.virtual_network]
  source     = "../../Modules/Azurerm_subnet"
  subnets    = var.subnet
}

# module "bastion" {
#   depends_on = [ module.resource_group,module.virtual_network,module.subnet,module.nics,module.public_ip ]
#   source     = "../../Modules/Azurerm_bastion"
#   bastion    = var.bastion
# }

module "public_ip" {
  depends_on = [module.resource_group, module.virtual_network, module.subnet]
  source     = "../../Modules/Azurerm_PIP"
  pip        = var.public_ip
}

module "nics" {
  depends_on = [module.resource_group, module.virtual_network, module.subnet, module.public_ip]
  source     = "../../Modules/Azurerm_NIC"
  nics       = var.nics
}

module "linux_virtual_machine" {
  depends_on = [module.resource_group, module.virtual_network, module.subnet, module.nics, module.public_ip]
  source     = "../../Modules/Azurerm_linux_virtual_machine"
  vms        = var.linux_virtual_machine

}

module "nsg" {
  depends_on = [module.resource_group, module.nics]
  source     = "../../Modules/Azurerm_NSG"
  nsg        = var.nsg

}