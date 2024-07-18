terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_community_list_standard" "comm_std" {
  for_each       = var.lists
  name           = each.value.name
  deny_entries   = each.value.deny_entries
  permit_entries = each.value.permit_entries
}
