terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_bgp_ipv4_unicast_neighbor" "neig" {
  device                      = var.device
  for_each                    = var.neig == null ? {} : var.neig
  asn                         = each.value.asn
  ip                          = each.value.ip
  default_originate           = each.value.default_originate
  default_originate_route_map = each.value.default_originate_route_map
  delete_mode                 = each.value.delete_mode
  activate                    = each.value.activate
  route_maps                  = each.value.route_maps
  route_reflector_client      = each.value.route_reflector_client
  send_community              = each.value.send_community
  soft_reconfiguration        = each.value.soft_reconfiguration
}
