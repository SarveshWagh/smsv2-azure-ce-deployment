# Create network security group(NSG) on Azure
resource "azurerm_network_security_group" "sg" {
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-sg"
    location = var.az-location
    security_rule {
        name                       = "allow-all-inbound"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "*"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }
    security_rule {
        name                       = "allow-all-outbound"
        priority                   = 101
        direction                  = "Outbound"
        access                     = "Allow"
        protocol                   = "*"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }
}

# Create public IP address for the CE's SLO NIC 1 on Azure
resource "azurerm_public_ip" "public-ip-1" {
    resource_group_name = var.az-resource_group_name
    location = var.az-location
    name = "${var.prefix}-ce-node1-pip-1"
    ip_version = "IPv4"
    allocation_method = "Static"
    sku = "Standard"
}

# Create public IP address for the CE's SLO NIC 2 on Azure
resource "azurerm_public_ip" "public-ip-2" {
    resource_group_name = var.az-resource_group_name
    location = var.az-location
    name = "${var.prefix}-ce-node1-pip-2"
    ip_version = "IPv4"
    allocation_method = "Static"
    sku = "Standard"
}

# Create public IP address for the CE's SLO NIC 3 on Azure
resource "azurerm_public_ip" "public-ip-3" {
    resource_group_name = var.az-resource_group_name
    location = var.az-location
    name = "${var.prefix}-ce-node1-pip-3"
    ip_version = "IPv4"
    allocation_method = "Static"
    sku = "Standard"
}

# Create SLO network interface card 1 for the CE node on Azure (NIC)
resource "azurerm_network_interface" "slo-nic-1" {
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-ce-node1-slo"
    location = var.az-location
    ip_configuration {
      name = "internal"
      subnet_id = var.az-smsv2-site-slo-subnet-id
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id = azurerm_public_ip.public-ip-1.id
    }
    depends_on = [ azurerm_network_security_group.sg ]
}

# Create SLO network interface card 2 for the CE node on Azure (NIC)
resource "azurerm_network_interface" "slo-nic-2" {
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-ce-node2-slo"
    location = var.az-location
    ip_configuration {
      name = "internal"
      subnet_id = var.az-smsv2-site-slo-subnet-id
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id = azurerm_public_ip.public-ip-2.id
    }
    depends_on = [ azurerm_network_security_group.sg ]
}

# Create SLO network interface card 3 for the CE node on Azure (NIC)
resource "azurerm_network_interface" "slo-nic-3" {
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-ce-node3-slo"
    location = var.az-location
    ip_configuration {
      name = "internal"
      subnet_id = var.az-smsv2-site-slo-subnet-id
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id = azurerm_public_ip.public-ip-3.id
    }
    depends_on = [ azurerm_network_security_group.sg ]
}

# Create SLI network interface card 1 for the CE node on Azure (NIC)
resource "azurerm_network_interface" "sli-nic-1" {
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-ce-node1-sli"
    location = var.az-location
    ip_configuration {
      name = "internal"
      subnet_id = var.az-smsv2-site-sli-subnet-id
      private_ip_address_allocation = "Dynamic"
    }
    depends_on = [ azurerm_network_security_group.sg ]
}

# Create SLI network interface card 2 for the CE node on Azure (NIC)
resource "azurerm_network_interface" "sli-nic-2" {
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-ce-node2-sli"
    location = var.az-location
    ip_configuration {
      name = "internal"
      subnet_id = var.az-smsv2-site-sli-subnet-id
      private_ip_address_allocation = "Dynamic"
    }
    depends_on = [ azurerm_network_security_group.sg ]
}

# Create SLI network interface card 3 for the CE node on Azure (NIC)
resource "azurerm_network_interface" "sli-nic-3" {
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-ce-node3-sli"
    location = var.az-location
    ip_configuration {
      name = "internal"
      subnet_id = var.az-smsv2-site-sli-subnet-id
      private_ip_address_allocation = "Dynamic"
    }
    depends_on = [ azurerm_network_security_group.sg ]
}

# Attach NSG to slo-nic-1
resource "azurerm_network_interface_security_group_association" "slo-nic-1-nsg-association" {
    network_interface_id = azurerm_network_interface.slo-nic-1.id
    network_security_group_id = azurerm_network_security_group.sg.id
    depends_on = [ 
        azurerm_network_interface.slo-nic-1,
        azurerm_network_security_group.sg
     ]
}

# Attach NSG to slo-nic-2
resource "azurerm_network_interface_security_group_association" "slo-nic-2-nsg-association" {
    network_interface_id = azurerm_network_interface.slo-nic-2.id
    network_security_group_id = azurerm_network_security_group.sg.id
    depends_on = [ 
        azurerm_network_interface.slo-nic-2,
        azurerm_network_security_group.sg
     ]
}

# Attach NSG to slo-nic-3
resource "azurerm_network_interface_security_group_association" "slo-nic-3-nsg-association" {
    network_interface_id = azurerm_network_interface.slo-nic-3.id
    network_security_group_id = azurerm_network_security_group.sg.id
    depends_on = [ 
        azurerm_network_interface.slo-nic-3,
        azurerm_network_security_group.sg
     ]
}

# Attach NSG to sli-nic-1
resource "azurerm_network_interface_security_group_association" "sli-nic-1-nsg-association" {
    network_interface_id = azurerm_network_interface.sli-nic-1.id
    network_security_group_id = azurerm_network_security_group.sg.id
    depends_on = [ 
        azurerm_network_interface.sli-nic-1,
        azurerm_network_security_group.sg
     ]
}

# Attach NSG to sli-nic-2
resource "azurerm_network_interface_security_group_association" "sli-nic-2-nsg-association" {
    network_interface_id = azurerm_network_interface.sli-nic-2.id
    network_security_group_id = azurerm_network_security_group.sg.id
    depends_on = [ 
        azurerm_network_interface.sli-nic-2,
        azurerm_network_security_group.sg
     ]
}

# Attach NSG to sli-nic-3
resource "azurerm_network_interface_security_group_association" "sli-nic-3-nsg-association" {
    network_interface_id = azurerm_network_interface.sli-nic-3.id
    network_security_group_id = azurerm_network_security_group.sg.id
    depends_on = [ 
        azurerm_network_interface.sli-nic-3,
        azurerm_network_security_group.sg
     ]
}

# Create admin_ssh_key [pub and private keys] on local to login into the CE node using cloud-user as the admin_username
resource "tls_private_key" "generated_ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Register public key on Azure
resource "azurerm_ssh_public_key" "az-smsv2-site-ssh-key" {
  name                = var.az-smsv2-site-ssh-key-name
  location            = var.az-location
  resource_group_name = var.az-resource_group_name
  public_key          = tls_private_key.generated_ssh_key.public_key_openssh
}

# Create CE node 1 on Azure
resource "azurerm_linux_virtual_machine" "node-1" {
    # Basics
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-node-1"
    location = var.az-location
    zone = var.az-name
    source_image_reference {
        publisher = var.publisher-name
        version = var.version-name
        offer = var.offer-name
        sku = var.sku-name
    }
    size = var.az-ce-node-size
    admin_username = "cloud-user"
    admin_ssh_key {
        username   = "cloud-user"
        public_key = azurerm_ssh_public_key.az-smsv2-site-ssh-key.public_key
    }

    # Disks
    os_disk {
      caching = "ReadWrite" #not on UI
      storage_account_type = var.storage_account_type
      disk_size_gb = var.disk_size_gb
    }

    # Networking
    network_interface_ids = [ azurerm_network_interface.slo-nic-1.id, azurerm_network_interface.sli-nic-1.id ]

    plan {
        name = var.sku-name
        publisher = var.publisher-name
        product = var.offer-name
    }
    # Advanced
    # When we launch the CE node, they should use the same site token which was generated on XC.
    custom_data = base64encode(<<-EOF
    #cloud-config
    write_files:
    - path: /etc/vpm/user_data
      content: |
        token: ${(volterra_token.token-1.id)}
      owner: root
      permissions: '0644'
  EOF
  )
  depends_on = [ volterra_token.token-1 ]
}

# Create CE node 2 on Azure
resource "azurerm_linux_virtual_machine" "node-2" {
    # Basics
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-node-2"
    location = var.az-location
    zone = var.az-name
    source_image_reference {
        publisher = var.publisher-name
        version = var.version-name
        offer = var.offer-name
        sku = var.sku-name
    }
    size = var.az-ce-node-size
    admin_username = "cloud-user"
    admin_ssh_key {
        username   = "cloud-user"
        public_key = azurerm_ssh_public_key.az-smsv2-site-ssh-key.public_key
    }

    # Disks
    os_disk {
      caching = "ReadWrite" #not on UI
      storage_account_type = var.storage_account_type
      disk_size_gb = var.disk_size_gb
    }

    # Networking
    network_interface_ids = [ azurerm_network_interface.slo-nic-2.id, azurerm_network_interface.sli-nic-2.id ]

    plan {
        name = var.sku-name
        publisher = var.publisher-name
        product = var.offer-name
    }
    # Advanced
    # When we launch the CE node, they should use the same site token which was generated on XC.
    custom_data = base64encode(<<-EOF
    #cloud-config
    write_files:
    - path: /etc/vpm/user_data
      content: |
        token: ${(volterra_token.token-2.id)}
      owner: root
      permissions: '0644'
  EOF
  )
  depends_on = [ volterra_token.token-2 ]
}

# Create CE node 3 on Azure
resource "azurerm_linux_virtual_machine" "node-3" {
    # Basics
    resource_group_name = var.az-resource_group_name
    name = "${var.prefix}-node-3"
    location = var.az-location
    zone = var.az-name
    source_image_reference {
        publisher = var.publisher-name
        version = var.version-name
        offer = var.offer-name
        sku = var.sku-name
    }
    size = var.az-ce-node-size
    admin_username = "cloud-user"
    admin_ssh_key {
        username   = "cloud-user"
        public_key = azurerm_ssh_public_key.az-smsv2-site-ssh-key.public_key
    }

    # Disks
    os_disk {
      caching = "ReadWrite" #not on UI
      storage_account_type = var.storage_account_type
      disk_size_gb = var.disk_size_gb
    }

    # Networking
    network_interface_ids = [ azurerm_network_interface.slo-nic-3.id, azurerm_network_interface.sli-nic-3.id ]

    plan {
        name = var.sku-name
        publisher = var.publisher-name
        product = var.offer-name
    }
    # Advanced
    # When we launch the CE node, they should use the same site token which was generated on XC.
    custom_data = base64encode(<<-EOF
    #cloud-config
    write_files:
    - path: /etc/vpm/user_data
      content: |
        token: ${(volterra_token.token-3.id)}
      owner: root
      permissions: '0644'
  EOF
  )
  depends_on = [ volterra_token.token-3 ]
}
