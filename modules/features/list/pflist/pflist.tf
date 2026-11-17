terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_prefix_list" "pflist" {
  device                  = var.device
  for_each                = var.lists == null ? {} : var.lists
  prefix_list_description = each.value.prefix_list_description
  prefixes                = each.value.prefixes
}
