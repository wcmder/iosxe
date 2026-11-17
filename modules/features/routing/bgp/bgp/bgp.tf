terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_bgp" "bgp" {
  device               = var.device
  asn                  = var.asn
  default_ipv4_unicast = var.default_ipv4_unicast
  delete_mode          = var.delete_mode
  log_neighbor_changes = var.log_neighbor_changes
  router_id_loopback   = var.router_id_loopback
}
