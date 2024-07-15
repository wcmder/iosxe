terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_crypto_ipsec_profile" "ipsec_profile" {
  for_each                                                          = var.profiles
  name                                                              = each.key
  set_transform_set                                                 = each.value.ipsec_ts_set
  set_isakmp_profile_ikev2_profile_ikev2_profile_case_ikev2_profile = each.value.ikev2_profile
}
