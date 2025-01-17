terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_static_route_vrf" "static" {
  for_each = var.vrf
  vrf      = each.value.vrf
  routes   = each.value.routes
}
