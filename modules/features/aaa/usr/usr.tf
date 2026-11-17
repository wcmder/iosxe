terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_username" "username" {
  device            = var.device
  for_each          = var.usernames == null ? {} : var.usernames
  name              = each.key
  privilege         = each.value.privilege
  description       = each.value.description
  secret_encryption = each.value.secret_encryption
  secret            = each.value.secret
  #password_encryption = each.value.password_encryption
  #password            = each.value.password
}
