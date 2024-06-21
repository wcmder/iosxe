# cli command for troubleshooting - monitor log profile restconf internal

module "wder" {
  source            = "../../modules/features/username"
  name              = "wder"
  secret            = "$14$FMQD$laPJm4.svoLOYU$GtHeW3P1PWjCdxlBY5fCFSHaF8vmMVWfMLcX3NyIpWU" # test123
  privilege         = 15
  secret_encryption = "9"
}

module "vrf" {
  source = "../../modules/features/vrf"
  vrf = {
    vrf_10 : {
      rd               = "1:1"
      addr_family_ipv4 = true
      addr_family_ipv6 = true
    }
  }
}

module "eth" {
  source = "../../modules/features/eth"
  eth = {
    GigabitEthernet2 : {
      shutdown       = false
      description    = "TEST PORT"
      ipv4_addr      = "10.255.0.1"
      ipv4_addr_mask = "255.255.255.0"
      helper_addresses = [{
        address = "1.1.1.1"
        global  = true
      }]
    }
  }
}

module "cdp" {
  source = "../../modules/features/cdp"
}

module "service" {
  source = "../../modules/features/service"
}
