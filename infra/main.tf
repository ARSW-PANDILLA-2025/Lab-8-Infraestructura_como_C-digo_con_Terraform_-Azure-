locals {
  rg_name = "rg-${var.prefix}"
}

module "vnet" {
  source   = "../modules/vnet"
  prefix   = var.prefix
  location = var.location
  tags     = var.tags
}

module "compute" {
  source          = "../modules/compute"
  prefix          = var.prefix
  location        = var.location
  subnet_id       = module.vnet.subnet_web_id
  vm_count        = var.vm_count
  admin_username  = var.admin_username
  ssh_public_key  = file(var.ssh_public_key)
  cloud_init_file = file("${path.module}/cloud-init.yaml")
  allow_ssh_from  = var.allow_ssh_from_cidr
  tags            = var.tags
}

module "lb" {
  source             = "../modules/lb"
  prefix             = var.prefix
  location           = var.location
  backend_ip_configs = module.compute.nic_ip_configs
  tags               = var.tags
  resource_group     = module.vnet.resource_group_name
}
