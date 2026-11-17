terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_route_map" "rmap" {
  device   = var.device
  for_each = var.rmaps == null ? {} : var.rmaps
  name     = each.value.name
  entries  = each.value.entries
}
