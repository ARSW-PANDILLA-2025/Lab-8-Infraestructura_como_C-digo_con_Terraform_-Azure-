output "vm_ids" {
  value = [for m in azurerm_linux_virtual_machine.this : m.id]
}
