locals {
  global = {
    vrf_ulay = "ULAY"
    vrf_prod = "PROD"
  }
}


locals {
  devices = {
    "d1" = {
      host     = "172.16.1.115"
      hostname = "cisco-internet"
      g1 = {
        vrf  = local.global.vrf_ulay
        des  = "SITE A"
        ip   = "10.254.253.1"
        mask = "255.255.255.0"
      }
      g2 = {
        vrf  = local.global.vrf_ulay
        des  = "SITE B"
        ip   = "10.254.254.1"
        mask = "255.255.255.0"
      }
      g3 = {
        vrf  = local.global.vrf_ulay
        des  = "SITE C"
        ip   = "10.254.255.1"
        mask = "255.255.255.0"
      }
    }
  }
}

locals {
  config = {
    global = local.global
    device = local.devices
  }
}

output "info" {
  value = local.config
}
