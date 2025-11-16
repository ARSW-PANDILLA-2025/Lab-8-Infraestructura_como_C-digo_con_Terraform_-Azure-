prefix = "lab8"
location = "eastus"
vm_count = 2
admin_username = "student"
ssh_public_key = "~/.ssh/id_ed25519.pub"
allow_ssh_from_cidr = "190.27.121.124/32"

tags = {
  owner   = "PANDILLA"
  course  = "ARSW/Blueprints"
  env     = "dev"
  expires = "2025-12-31"
}
