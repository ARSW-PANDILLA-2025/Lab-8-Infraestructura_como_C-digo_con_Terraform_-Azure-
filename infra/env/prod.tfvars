# Optional production variables - customize before use
resource_group_name = "rg-prod-example"
location            = "eastus2"
vnet_name           = "prod-vnet"
vnet_address_space  = ["10.20.0.0/16"]
vm_count            = 2
vm_name_prefix      = "prod-vm"
lb_name             = "prod-lb"
