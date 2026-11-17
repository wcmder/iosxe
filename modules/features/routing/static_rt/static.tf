terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_static_route" "static" {
  device    = var.device
  for_each  = var.static == null ? {} : var.static
  prefix    = each.value.prefix
  mask      = each.value.mask
  next_hops = each.value.next_hops
}
