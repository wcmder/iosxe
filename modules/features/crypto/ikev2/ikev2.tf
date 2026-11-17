terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_crypto_ikev2" "ikev2" {
  device             = var.device
  delete_mode        = var.delete_mode
  nat_keepalive      = var.nat_keepalive
  dpd                = var.dpd
  dpd_retry_interval = var.dpd_retry_interval
  dpd_query          = var.dpd_query
}

output "id" {
  value = iosxe_crypto_ikev2.ikev2.id
}
