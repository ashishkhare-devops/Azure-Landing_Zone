resource "azurerm_virtual_machine" "linux-vm" {
  for_each              = var.vms
  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  network_interface_ids = [data.azurerm_network_interface.nic[each.key].id]
  # network_interface_name = each.value.network_interface_name
  vm_size               = each.value.vm_size

  storage_os_disk {
    name              = "${each.value.name}-os-disk"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
    #storage_account_type = "Standard_LRS"
  }


os_profile_linux_config {
  disable_password_authentication = false
}

  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  os_profile {
    computer_name  = each.value.name
    admin_username = each.value.admin_username
    admin_password = each.value.admin_password
  }
}

data "azurerm_network_interface" "nic" {
  for_each            = var.vms
  name                = each.value.network_interface_name
  resource_group_name = each.value.resource_group_name
}