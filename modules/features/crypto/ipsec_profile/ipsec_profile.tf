terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_crypto_ipsec_profile" "ipsec_profile" {
  device            = var.device
  for_each          = var.profiles == null ? {} : var.profiles
  name              = each.key
  set_transform_set = each.value.ipsec_ts_set
  set_ikev2_profile = each.value.ikev2_profile
}
