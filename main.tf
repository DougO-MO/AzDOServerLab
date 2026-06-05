resource "azurerm_resource_group" "main" {
  name     = "rg-${var.application_name}-${var.environment_name}"
  location = var.primary_location
}

// App tier
resource "azurerm_public_ip" "apptier" {
  name                = "pip-${var.application_name}-${var.environment_name}-apptier"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  allocation_method   = "Static"
}

resource "azurerm_network_interface" "apptier" {
  name                = "nic-${var.application_name}-${var.environment_name}-apptier"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "public"
    subnet_id                     = azurerm_subnet.azdoserverlab.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.apptier.id
  }
}

resource "azurerm_network_interface_security_group_association" "apptier_nsg_rule" {
  network_interface_id      = azurerm_network_interface.apptier.id
  network_security_group_id = azurerm_network_security_group.main.id
}

resource "azurerm_windows_virtual_machine" "apptier" {
  name                = "${var.application_name}${var.environment_name}apptier"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  size                = "Standard_B4ms"
  admin_username      = "adminuser"
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.apptier.id,
  ]

  identity {
    type = "SystemAssigned"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}

/*resource "azurerm_role_assignment" "entra_id_user_login_apptier" {
  scope                = azurerm_windows_virtual_machine.apptier.id
  role_definition_name = "Virtual Machine Administrator Login"
  principal_id         = azuread_group.remote_access_users.object_id
}

resource "azurerm_virtual_machine_extension" "aad_login_apptier" {
  name                       = "AADLoginForWindows"
  virtual_machine_id         = azurerm_windows_virtual_machine.apptier.id
  publisher                  = "Microsoft.Azure.ActiveDirectory"
  type                       = "AADLoginForWindows"
  type_handler_version       = "2.2"
  auto_upgrade_minor_version = true
}*/


// Data tier
resource "azurerm_public_ip" "datatier" {
  name                = "pip-${var.application_name}-${var.environment_name}-datatier"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  allocation_method   = "Static"
}
resource "azurerm_network_interface" "datatier" {
  name                = "nic-${var.application_name}-${var.environment_name}-datatier"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "public"
    subnet_id                     = azurerm_subnet.azdoserverlab.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.datatier.id
  }
}

resource "azurerm_network_interface_security_group_association" "datatier_nsg_rule" {
  network_interface_id      = azurerm_network_interface.datatier.id
  network_security_group_id = azurerm_network_security_group.main.id
}

resource "azurerm_windows_virtual_machine" "datatier" {
  name                = "${var.application_name}${var.environment_name}datatier"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  size                = "Standard_B4ms"
  admin_username      = "adminuser"
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.datatier.id,
  ]

  identity {
    type = "SystemAssigned"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}

/*
resource "azurerm_role_assignment" "entra_id_user_login_datatier" {
  scope                = azurerm_windows_virtual_machine.datatier.id
  role_definition_name = "Virtual Machine Administrator Login"
  principal_id         = azuread_group.remote_access_users.object_id
}

resource "azurerm_virtual_machine_extension" "aad_login_datatier" {
  name                       = "AADLoginForWindows"
  virtual_machine_id         = azurerm_windows_virtual_machine.datatier.id
  publisher                  = "Microsoft.Azure.ActiveDirectory"
  type                       = "AADLoginForWindows"
  type_handler_version       = "2.2"
  auto_upgrade_minor_version = true
}*/

// Pipeline agent
resource "azurerm_public_ip" "agent" {
  name                = "pip-${var.application_name}-${var.environment_name}-agent"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  allocation_method   = "Static"
}
resource "azurerm_network_interface" "agent" {
  name                = "nic-${var.application_name}-${var.environment_name}-agent"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "public"
    subnet_id                     = azurerm_subnet.azdoserverlab.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.agent.id
  }
}

resource "azurerm_network_interface_security_group_association" "agent_nsg_rule" {
  network_interface_id      = azurerm_network_interface.agent.id
  network_security_group_id = azurerm_network_security_group.main.id
}

resource "azurerm_windows_virtual_machine" "agent" {
  name                = "${var.application_name}${var.environment_name}agent"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  size                = "Standard_B2s"
  admin_username      = "adminuser"
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.agent.id,
  ]

  identity {
    type = "SystemAssigned"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}

/*
resource "azurerm_role_assignment" "entra_id_user_login_agent" {
  scope                = azurerm_windows_virtual_machine.agent.id
  role_definition_name = "Virtual Machine Administrator Login"
  principal_id         = azuread_group.remote_access_users.object_id
}

resource "azurerm_virtual_machine_extension" "aad_login_agent" {
  name                       = "AADLoginForWindows"
  virtual_machine_id         = azurerm_windows_virtual_machine.agent.id
  publisher                  = "Microsoft.Azure.ActiveDirectory"
  type                       = "AADLoginForWindows"
  type_handler_version       = "2.2"
  auto_upgrade_minor_version = true
}
*/
