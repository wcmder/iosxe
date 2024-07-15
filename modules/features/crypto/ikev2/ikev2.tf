terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_crypto_ikev2" "ikev2" {
  delete_mode        = var.delete_mode
  nat_keepalive      = var.nat_keepalive
  dpd                = var.dpd
  dpd_retry_interval = var.dpd_retry_interval
  dpd_query          = var.dpd_query
}

output "id" {
  value = iosxe_crypto_ikev2.ikev2.id
}
