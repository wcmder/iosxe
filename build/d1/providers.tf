# provider blocks

provider "iosxe" {
  username = "admin"
  password = "C1sco12345"
  url      = "https://devnetsandboxiosxe.cisco.com"
}


terraform {
  required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}
