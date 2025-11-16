# Create NICs and attach NSG to NIC to restrict SSH based on allow_ssh_from
resource "azurerm_network_interface" "nic" {
  count               = var.vm_count
  name                = "${var.prefix}-nic-${count.index}"
  location            = var.location
  resource_group_name = "rg-${var.prefix}"

  ip_configuration {
    name                          = "internal"
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = var.subnet_id
  }

  tags = var.tags
}

resource "azurerm_network_security_group" "nsg_ssh" {
  name                = "${var.prefix}-nsg-ssh"
  location            = var.location
  resource_group_name = "rg-${var.prefix}"
  tags                = var.tags
}

resource "azurerm_network_security_rule" "allow_ssh" {
  name                        = "Allow-SSH-From-MyIP"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = var.allow_ssh_from
  destination_address_prefix  = "*"
  resource_group_name         = "rg-${var.prefix}"
  network_security_group_name = azurerm_network_security_group.nsg_ssh.name
}

# Associate NSG to NICs (one per NIC)
resource "azurerm_network_interface_security_group_association" "nic_nsg_assoc" {
  count                    = var.vm_count
  network_interface_id     = azurerm_network_interface.nic[count.index].id
  network_security_group_id= azurerm_network_security_group.nsg_ssh.id
}

resource "azurerm_linux_virtual_machine" "vm" {
  count               = var.vm_count
  name                = "${var.prefix}-vm-${count.index}"
  resource_group_name = "rg-${var.prefix}"
  location            = var.location
  size                = "Standard_B1s"
  admin_username      = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.nic[count.index].id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  custom_data = base64encode(var.cloud_init_file)

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  tags = var.tags

  # Wait for cloud-init to finish: optional provisioner (not recommended for production)
  provisioner "remote-exec" {
    inline = [
      "echo máquina creada: $(hostname)"
    ]
    connection {
      type        = "ssh"
      user        = var.admin_username
      host        = azurerm_network_interface.nic[count.index].private_ip_address
      private_key = file("~/.ssh/id_ed25519")
      timeout     = "2m"
    }
  }
}

output "vm_names" {
  value = azurerm_linux_virtual_machine.vm[*].name
}

# Export NIC ip configurations -> LB module expects list with private_ip_address
output "nic_ip_configs" {
  value = [
    for nic in azurerm_network_interface.nic : nic.ip_configuration[0]
  ]
}
