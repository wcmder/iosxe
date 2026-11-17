terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_crypto_ikev2_policy" "ikev2_policy" {
  device                 = var.device
  for_each               = var.policies == null ? {} : var.policies
  name                   = each.key
  match_address_local_ip = each.value.match_addr_local_ips
  match_fvrf             = each.value.match_fvrf
  match_fvrf_any         = each.value.match_fvrf_any
  match_inbound_only     = each.value.match_inbound_only
  proposals              = each.value.proposals
}
