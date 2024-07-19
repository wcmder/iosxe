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
  for_each          = var.usernames
  name              = each.key
  privilege         = each.value.privilege
  description       = each.value.description
  secret_encryption = each.value.secret_encryption
  secret            = each.value.secret
  #password_encryption = each.value.password_encryption
  #password            = each.value.password
}
