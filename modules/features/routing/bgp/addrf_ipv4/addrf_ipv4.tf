terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_bgp_address_family_ipv4" "addrf_ipv4" {
  device                              = var.device
  asn                                 = var.asn
  af_name                             = var.af_name
  delete_mode                         = var.delete_mode
  ipv4_unicast_aggregate_addresses    = var.ipv4_unicast_aggregate_addresses
  ipv4_unicast_networks_mask          = var.ipv4_unicast_networks_mask
  ipv4_unicast_redistribute_connected = var.ipv4_unicast_redistribute_connected
  ipv4_unicast_redistribute_static    = var.ipv4_unicast_redistribute_static
}
