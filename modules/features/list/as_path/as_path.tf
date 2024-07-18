terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_as_path_access_list" "as_path" {
  for_each = var.as_paths
  name     = each.value.name
  entries  = each.value.entries
}
