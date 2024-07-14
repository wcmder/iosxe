terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_static_route" "static" {
  for_each  = var.static
  prefix    = each.value.prefix
  mask      = each.value.mask
  next_hops = each.value.next_hops
}
