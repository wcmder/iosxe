terraform {
  required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_username" "example" {
  name                = var.name
  privilege           = var.privilege
  description         = var.description
  password_encryption = var.password_encryption
  password            = var.password
  secret_encryption   = var.secret_encryption
  secret              = var.secret
}
