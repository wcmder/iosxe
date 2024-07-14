# cli command for troubleshooting - monitor log profile restconf internal

module "wder" {
  source            = "../../modules/features/aaa/username"
  name              = "wder"
  secret            = "$14$FMQD$laPJm4.svoLOYU$GtHeW3P1PWjCdxlBY5fCFSHaF8vmMVWfMLcX3NyIpWU" # test123
  privilege         = 15
  secret_encryption = "9"
}

module "system" {
  source   = "../../modules/features/system/system"
  hostname = "8kv1"
}

module "cdp" {
  source = "../../modules/features/system/cdp"
}

module "service" {
  source = "../../modules/features/system/service"
}

module "vrf" {
  source = "../../modules/features/routing/vrf"
  vrf = {
    vrf_1 : {
      rd               = "1:1"
      addr_family_ipv4 = true
      addr_family_ipv6 = true
    }
    vrf_2 : {
      rd               = "2:1"
      addr_family_ipv4 = true
      addr_family_ipv6 = true
    }
  }
}

module "eth" {
  source = "../../modules/features/interface/eth"
  eth = {
    GigabitEthernet2 : {
      shutdown       = false
      description    = "VRF1 BGP NEIGHBOR"
      ipv4_addr      = "10.1.0.1"
      ipv4_addr_mask = "255.255.255.252"
      vrf_forwarding = "vrf_1"
    }
  }
  depends_on = [module.vrf]
}

module "lo" {
  source = "../../modules/features/interface/lo"
  lo = {
    2 : {
      shutdown       = false
      description    = "VRF2 LOOPBACK"
      ipv4_addr      = "10.2.1.1"
      ipv4_addr_mask = "255.255.255.255"
      vrf_forwarding = "vrf_2"
    }
  }
  depends_on = [module.vrf]
}

module "tun" {
  source = "../../modules/features/interface/tun"
  tun = {
    2 : {
      shutdown               = false
      description            = "VRF2 TUNNEL"
      ipv4_addr              = "10.2.0.1"
      ipv4_addr_mask         = "255.255.255.252"
      tunnel_dest_ipv4       = "10.1.0.2"
      tunnel_src             = "GigabitEthernet2"
      tunnel_mode_ipsec_ipv4 = false
      vrf_forwarding         = "vrf_2"
    }
  }
  depends_on = [module.vrf]
}

resource "iosxe_cli" "tunnel_vrf" {
  cli        = <<-EOT
  interface Tunnel2
  tunnel vrf vrf_1
  EOT
  depends_on = [module.tun]
}

module "static_rt_vrf" {
  source = "../../modules/features/routing/static_rt_vrf"
  vrf = {
    vrf_1 : {
      routes = [
        {
          prefix = "0.0.0.0"
          mask   = "0.0.0.0"
          next_hops = [
            {
              next_hop = "10.0.1.2"
            }
          ]
        }
      ]
    }
  }
  depends_on = [module.vrf]
}

module "bgp" {
  source     = "../../modules/features/protocol/bgp/bgp"
  asn        = "65001"
  depends_on = [module.vrf]
}

module "bgp_neig" {
  source = "../../modules/features/protocol/bgp/bgp_neig"
  neig = {
    1 : {
      asn       = "65001"
      ip        = "10.0.0.2"
      remote_as = "65002"
    }
  }
  depends_on = [module.bgp]
}

module "addrf_ipv4" {
  source = "../../modules/features/protocol/bgp/addrf_ipv4"
  asn    = "65001"
  ipv4_unicast_aggregate_addresses = [
    {
      ipv4_address = "10.0.0.0"
      ipv4_mask    = "255.255.0.0"
    }
  ]
  depends_on = [module.bgp_neig]
}

module "addrf_ipv4u_neig" {
  source = "../../modules/features/protocol/bgp/addrf_ipv4u_neig"
  neig = {
    1 : {
      asn                  = "65001"
      ip                   = "10.0.0.2"
      activate             = true
      soft_reconfiguration = "inbound"
    }
  }
  depends_on = [module.addrf_ipv4]
}

module "addrf_ipv4_vrf" {
  source = "../../modules/features/protocol/bgp/addrf_ipv4_vrf"
  asn    = "65001"
  vrfs = [
    {
      name = "vrf_1"
      ipv4_unicast_aggregate_addresses = [
        {
          ipv4_address = "10.1.0.0"
          ipv4_mask    = "255.255.0.0"
        }
      ]
    },
    {
      name = "vrf_2"
      ipv4_unicast_aggregate_addresses = [
        {
          ipv4_address = "10.2.0.0"
          ipv4_mask    = "255.255.0.0"
        }
      ]
    }
  ]
  depends_on = [module.bgp]
}

module "addrf_ipv4u_vrf_neig" {
  source = "../../modules/features/protocol/bgp/addrf_ipv4u_vrf_neig"
  neig = {
    vrf_1 : {
      asn                  = "65001"
      ip                   = "10.1.0.2"
      remote_as            = "65002"
      activate             = true
      soft_reconfiguration = "inbound"
    }
    vrf_2 : {
      asn                  = "65001"
      ip                   = "10.2.0.2"
      remote_as            = "65002"
      activate             = true
      soft_reconfiguration = "inbound"
    }
  }
  depends_on = [module.addrf_ipv4_vrf]
}


resource "iosxe_save_config" "wr_mem" {
  save = false
}
