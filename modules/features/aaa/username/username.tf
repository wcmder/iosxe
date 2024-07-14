terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_username" "username" {
  name              = var.name
  privilege         = var.privilege
  description       = var.description
  secret_encryption = var.secret_encryption
  secret            = var.secret
  #password_encryption = var.password_encryption
  #password            = var.password
}

output "id" {
  value = iosxe_username.username.id
}
