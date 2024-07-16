locals {
  org = {

    c8kv1 = {
      hostname = "c8kv1.local"
      asn      = "65001"
      g2 = {
        vrf  = "vrf_1"
        ip   = "10.1.0.1"
        mask = "255.255.255.252"
        gw   = ""
      }
      tu2 = {
        vrf  = "vrf_2"
        ip   = "10.2.0.1"
        mask = "255.255.255.252"
        gw   = ""
      }
      lo2 = {
        vrf  = "vrf_2"
        ip   = "10.2.1.1"
        mask = "255.255.255.255"
        gw   = ""
      }
    }

    c8kv2 = {
      hostname = "c8kv2.local"
      asn      = "65002"
      g2 = {
        vrf  = "vrf_1"
        ip   = "10.1.0.2"
        mask = "255.255.255.252"
        gw   = ""
      }
      tu2 = {
        vrf  = "vrf_2"
        ip   = "10.2.0.2"
        mask = "255.255.255.252"
        gw   = ""
      }
      lo2 = {
        vrf  = "vrf_2"
        ip   = "10.2.2.1"
        mask = "255.255.255.255"
        gw   = ""
      }
    }

  }
}


output "org" {
  value = local.org
}
