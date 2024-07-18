terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_community_list_expanded" "comm_exp" {
  for_each = var.lists
  name     = each.value.name
  entries  = each.value.entries
}
