variable "prefix" {}
variable "location" {}
variable "subnet_id" {}
variable "vm_count" { type = number }
variable "admin_username" {}
variable "ssh_public_key" {}
variable "cloud_init_file" {}
variable "allow_ssh_from" {}
variable "tags" { type = map(string) }
