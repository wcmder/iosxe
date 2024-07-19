terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_prefix_list" "pflist" {
  for_each                = var.lists
  prefix_list_description = each.value.prefix_list_description
  prefixes                = each.value.prefixes
}
