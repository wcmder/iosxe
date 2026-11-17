terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_crypto_ikev2_proposal" "ikev2_proposal" {
  device                 = var.device
  for_each               = var.proposals == null ? {} : var.proposals
  name                   = each.key
  encryption_aes_cbc_128 = each.value.encryption_aes_cbc_128
  encryption_aes_cbc_192 = each.value.encryption_aes_cbc_192
  encryption_aes_cbc_256 = each.value.encryption_aes_cbc_256
  encryption_aes_gcm_128 = each.value.encryption_aes_gcm_128
  encryption_aes_gcm_256 = each.value.encryption_aes_gcm_256
  group_fourteen         = each.value.group_fourteen
  group_fifteen          = each.value.group_fifteen
  group_sixteen          = each.value.group_sixteen
  group_nineteen         = each.value.group_nineteen
  group_twenty           = each.value.group_twenty
  group_twenty_one       = each.value.group_twenty_one
  group_twenty_four      = each.value.group_twenty_four
  integrity_sha256       = each.value.integrity_sha256
  integrity_sha384       = each.value.integrity_sha384
  integrity_sha512       = each.value.integrity_sha512
  prf_sha256             = each.value.prf_sha256
  prf_sha384             = each.value.prf_sha384
  prf_sha512             = each.value.prf_sha512
}
