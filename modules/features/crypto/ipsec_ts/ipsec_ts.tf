terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_crypto_ipsec_transform_set" "ipsec_ts" {
  device      = var.device
  for_each    = var.tsets == null ? {} : var.tsets
  name        = each.key
  esp         = each.value.esp
  esp_hmac    = each.value.esp_hmac
  mode_tunnel = each.value.mode_tunnel
}
