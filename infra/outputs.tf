output "lb_public_ip" {
  value = module.lb.lb_public_ip
  description = "IP pública del Load Balancer"
}

output "vm_names" {
  value = module.compute.vm_names
  description = "Nombres de las VMs desplegadas"
}

output "resource_group_name" {
  value = module.vnet.resource_group_name
}
