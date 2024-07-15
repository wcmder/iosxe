terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_crypto_ikev2_keyring" "ikev2_keyring" {
  for_each = var.keyrings
  name     = each.key
  peers    = each.value.peers
}
