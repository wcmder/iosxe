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
  for_each          = nonsensitive(var.usernames == null ? toset([]) : toset(keys(var.usernames)))
  name              = each.key
  privilege         = var.usernames[each.key].privilege
  description       = var.usernames[each.key].description
  secret_encryption = var.usernames[each.key].secret_encryption
  secret            = var.usernames[each.key].secret
  #password_encryption = var.usernames[each.key].password_encryption
  #password            = var.usernames[each.key].password
}
