terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_route_map" "rmap" {
  for_each = var.rmaps
  name     = each.value.name
  entries  = each.value.entries
}
