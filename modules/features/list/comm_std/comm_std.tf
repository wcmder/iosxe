terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_community_list_standard" "comm_std" {
  device         = var.device
  for_each       = var.lists == null ? {} : var.lists
  name           = each.value.name
  deny_entries   = each.value.deny_entries
  permit_entries = each.value.permit_entries
}
