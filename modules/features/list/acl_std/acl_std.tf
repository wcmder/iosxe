terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_access_list_standard" "acl_std" {
  device   = var.device
  for_each = var.acls == null ? {} : var.acls
  name     = each.value.name
  entries  = each.value.entries
}
