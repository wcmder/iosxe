terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_cdp" "cdp" {
  device          = var.device
  holdtime        = var.holdtime
  timer           = var.timer
  run             = var.run
  filter_tlv_list = var.filter_tlv_list
  tlv_lists       = var.tlv_lists
}

# just test
