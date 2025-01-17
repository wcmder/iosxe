# provider blocks

provider "iosxe" {
  username = "admin"
  password = "C1sco12345"
  #url      = "https://10.10.20.48"
  #url = "https://devnetsandboxiosxe.cisco.com"
  url = "https://192.168.1.167"
}


terraform {
  required_version = ">=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = "=0.5.6"
    }
  }
}
