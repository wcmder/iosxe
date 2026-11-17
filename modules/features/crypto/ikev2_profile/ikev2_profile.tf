terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_crypto_ikev2_profile" "ikev2_profile" {
  device                          = var.device
  for_each                        = var.profiles == null ? {} : var.profiles
  name                            = each.key
  delete_mode                     = each.value.delete_mode
  description                     = each.value.description
  authentication_local_pre_share  = each.value.auth_local_pre_share
  authentication_remote_pre_share = each.value.auth_remote_pre_share
  config_exchange_request         = each.value.config_exchange_request
  #ivrf                                 = each.value.ivrf
  keyring_local                        = each.value.keyring_local
  match_address_local_ip               = each.value.match_addr_local_ip
  match_fvrf                           = each.value.match_fvrf
  match_fvrf_any                       = each.value.match_fvrf_any
  match_identity_remote_ipv4_addresses = each.value.match_id_remote_ipv4_ips
  match_identity_remote_ipv6_prefixes  = each.value.match_id_remote_ipv6_ips
  match_identity_remote_keys           = each.value.match_id_remote_keys
  match_inbound_only                   = each.value.match_inbound_only
}
