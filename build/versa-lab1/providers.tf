# provider blocks

provider "iosxe" {
  username = "admin"
  password = "SDlab!2345@eve"
  #url      = "https://10.10.20.48"
  #url = "https://devnetsandboxiosxe.cisco.com"
  devices = [for name, router in module.org.info.device : { name = name, host = router.host }]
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
