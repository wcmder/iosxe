terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_bgp_address_family_ipv4_vrf" "addrf_ipv4_vrf" {
  asn         = var.asn
  af_name     = var.af_name
  delete_mode = var.delete_mode
  vrfs        = var.vrfs
}
