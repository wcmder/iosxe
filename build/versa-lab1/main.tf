module "org" {
  source = "../../modules/org2/"
}

module "user" {
  source = "../../modules/features/aaa/usr"
  usernames = {
    wder : {
      secret            = "$14$FMQD$laPJm4.svoLOYU$GtHeW3P1PWjCdxlBY5fCFSHaF8vmMVWfMLcX3NyIpWU" # test123
      privilege         = 15
      secret_encryption = "9"
    }
  }
}

module "system" {
  source   = "../../modules/features/system/system"
  hostname = module.org.info.device.d1.hostname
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
    1 : {
      name             = module.org.info.global.vrf_ulay
      rd               = "1:1"
      addr_family_ipv4 = true
      addr_family_ipv6 = true
    }
  }
}

module "eth" {
  source = "../../modules/features/interface/eth"
  eth = {
    GigabitEthernet1 : {
      shutdown       = false
      description    = module.org.info.device.d1.g1.des
      vrf_forwarding = module.org.info.device.d1.g1.vrf
      ipv4_addr      = module.org.info.device.d1.g1.ip
      ipv4_addr_mask = module.org.info.device.d1.g1.mask
    }
    GigabitEthernet2 : {
      shutdown       = false
      description    = module.org.info.device.d1.g2.des
      vrf_forwarding = module.org.info.device.d1.g2.vrf
      ipv4_addr      = module.org.info.device.d1.g2.ip
      ipv4_addr_mask = module.org.info.device.d1.g2.mask
    }
    GigabitEthernet3 : {
      shutdown       = false
      description    = module.org.info.device.d1.g3.des
      vrf_forwarding = module.org.info.device.d1.g3.vrf
      ipv4_addr      = module.org.info.device.d1.g3.ip
      ipv4_addr_mask = module.org.info.device.d1.g3.mask
    }

  }
  depends_on = [module.vrf]
}


resource "iosxe_save_config" "wr_mem" {
  save = true
}
