# provider blocks

provider "iosxe" {
  username = "developer"
  password = "C1sco12345"
  url      = "https://10.10.20.48"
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
