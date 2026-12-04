# provider blocks

provider "iosxe" {
  username = var.iosxe_username
  password = var.iosxe_password
  devices  = [for name, router in module.org.info.device : { name = name, host = router.host }]
}


terraform {
  required_version = "=1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=1.2.0"
    }
  }
}
