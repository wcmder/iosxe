terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_crypto_ikev2_policy" "ikev2_policy" {
  for_each               = var.policies
  name                   = each.key
  match_address_local_ip = each.value.match_addr_local_ips
  match_fvrf             = each.value.match_fvrf
  match_fvrf_any         = each.value.match_fvrf_any
  match_inbound_only     = each.value.match_inbound_only
  proposals              = each.value.proposals
}
