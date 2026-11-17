terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_static_routes_vrf" "static" {
  device   = var.device
  for_each = var.vrf == null ? {} : var.vrf
  vrf      = each.value.vrf
  routes   = each.value.routes
}
