terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_crypto_ikev2_keyring" "ikev2_keyring" {
  device   = var.device
  for_each = var.keyrings == null ? {} : var.keyrings
  name     = each.key
  peers    = each.value.peers
}
