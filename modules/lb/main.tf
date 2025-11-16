resource "azurerm_public_ip" "lb" {
  name                = "${var.prefix}-pip"
  location            = var.location
  resource_group_name = "rg-${var.prefix}"
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_lb" "lb" {
  name                = "${var.prefix}-lb"
  location            = var.location
  resource_group_name = "rg-${var.prefix}"
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "public"
    public_ip_address_id = azurerm_public_ip.lb.id
  }

  tags = var.tags
}

resource "azurerm_lb_backend_address_pool" "pool" {
  loadbalancer_id = azurerm_lb.lb.id
  name            = "backend"
}

resource "azurerm_lb_backend_address_pool_address" "pool_addresses" {
  count                   = length(var.backend_ip_configs)
  backend_address_pool_id = azurerm_lb_backend_address_pool.pool.id

  ip_address = var.backend_ip_configs[count.index].private_ip_address
}

resource "azurerm_lb_probe" "probe" {
  resource_group_name = "rg-${var.prefix}"
  loadbalancer_id     = azurerm_lb.lb.id
  name                = "healthprobe"
  protocol            = "Tcp"
  port                = 80
}

resource "azurerm_lb_rule" "rule" {
  resource_group_name            = "rg-${var.prefix}"
  loadbalancer_id                = azurerm_lb.lb.id
  name                           = "http"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "public"
  backend_address_pool_id        = azurerm_lb_backend_address_pool.pool.id
  probe_id                       = azurerm_lb_probe.probe.id
}

output "lb_public_ip" {
  value = azurerm_public_ip.lb.ip_address
}
