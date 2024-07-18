terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_access_list_extended" "acl_ext" {
  for_each = var.acls
  name     = each.value.name
  entries  = each.value.entries
}
