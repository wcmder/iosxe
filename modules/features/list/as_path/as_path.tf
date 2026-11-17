terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_as_path_access_list" "as_path" {
  device   = var.device
  for_each = var.as_paths == null ? {} : var.as_paths
  name     = each.value.name
  entries  = each.value.entries
}
