resource "azurerm_virtual_network" "main" {
  name                = "vnet-${var.application_name}-${var.environment_name}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = [var.base_address_space]
}

locals {
  azdoserverlab_address_space = cidrsubnet(var.base_address_space, 2, 0)
}

resource "azurerm_subnet" "azdoserverlab" {
  name                 = "AzDOServerLab"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [local.azdoserverlab_address_space]
}

// setup NSG
resource "azurerm_network_security_group" "main" {
  name                = "nsg-${var.application_name}-${var.environment_name}"
  location            = var.primary_location
  resource_group_name = azurerm_resource_group.main.name
}

// set up Allow RDP rule and assign to NSG
resource "azurerm_network_security_rule" "allow_rdp" {
  name                       = "Allow-RDP"
  priority                   = 100
  direction                  = "Inbound"
  access                     = "Allow"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = "3389"
  source_address_prefix      = "*"
  destination_address_prefix = "*"

  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.main.name
}
