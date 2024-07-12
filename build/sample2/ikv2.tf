# cli command for troubleshooting - monitor log profile restconf internal

module "wder" {
  source            = "../../modules/features/aaa/username"
  name              = "wder"
  secret            = "$14$FMQD$laPJm4.svoLOYU$GtHeW3P1PWjCdxlBY5fCFSHaF8vmMVWfMLcX3NyIpWU" # test123
  privilege         = 15
  secret_encryption = "9"
}

module "test" {
  source            = "../../modules/features/aaa/username"
  name              = "test"
  secret            = "$14$FMQD$laPJm4.svoLOYU$GtHeW3P1PWjCdxlBY5fCFSHaF8vmMVWfMLcX3NyIpWU" # test123
  privilege         = 15
  secret_encryption = "9"
}


module "cdp" {
  source = "../../modules/features/protocol/cdp"
}


module "service" {
  source = "../../modules/features/service"
}


module "vrf" {
  source = "../../modules/features/routing/vrf"
  vrf = {
    vrf_10 : {
      rd               = "1:1"
      addr_family_ipv4 = true
      addr_family_ipv6 = true
    }
  }
}

module "eth" {
  source = "../../modules/features/interface/eth"
  eth = {
    GigabitEthernet4 : {
      shutdown       = false
      description    = "TEST PORT"
      ipv4_addr      = "10.4.0.1"
      ipv4_addr_mask = "255.255.255.254"
      helper_addresses = [{
        address = "1.1.1.1"
        global  = true
      }]
    }
  }
}

module "lo" {
  source = "../../modules/features/interface/lo"
  lo = {
    100 : {
      shutdown       = false
      description    = "TEST PORT"
      ipv4_addr      = "1.1.1.1"
      ipv4_addr_mask = "255.255.255.255"
    }
  }
}


module "tun" {
  source = "../../modules/features/interface/tun"
  tun = {
    1 : {
      shutdown               = false
      description            = "TEST PORT"
      ipv4_addr              = "10.255.255.1"
      ipv4_addr_mask         = "255.255.255.254"
      tunnel_dest_ipv4       = "192.168.2.2"
      tunnel_src             = "GigabitEthernet4"
      tunnel_mode_ipsec_ipv4 = true
    }
  }
}


module "static_rt" {
  source = "../../modules/features/routing/static_rt"
  static = {
    1 : {
      prefix = "2.2.2.2"
      mask   = "255.255.255.255"
      next_hops = [
        {
          next_hop = "191.168.1.1"
          metric   = 100
          name     = "test"
        }
      ]
    }
  }
}

module "static_rt_vrf" {
  source = "../../modules/features/routing/static_rt_vrf"
  vrf = {
    vrf_10 : {
      routes = [
        {
          prefix = "3.3.3.3"
          mask   = "255.255.255.255"
          next_hops = [
            {
              next_hop = "191.168.1.1"
            }
          ]
        }
      ]
    }
  }
}



output "test" {
  value = module.tun.name_id
}
