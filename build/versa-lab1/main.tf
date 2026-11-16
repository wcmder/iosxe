module "org" {
  source = "../../modules/org2/"
}

module "user" {
  for_each = module.org.info.device
  device   = each.key
  source   = "../../modules/features/aaa/usr"
  usernames = {
    wder : {
      secret            = "$14$FMQD$laPJm4.svoLOYU$GtHeW3P1PWjCdxlBY5fCFSHaF8vmMVWfMLcX3NyIpWU" # test123
      privilege         = 15
      secret_encryption = "9"
    }
  }
}

module "system" {
  for_each = module.org.info.device
  device   = each.key
  source   = "../../modules/features/system/system"
  hostname = each.value.hostname
}

module "cdp" {
  for_each = module.org.info.device
  device   = each.key
  source   = "../../modules/features/system/cdp"
}

module "service" {
  for_each = module.org.info.device
  device   = each.key
  source   = "../../modules/features/system/service"
}

module "vrf" {
  for_each = module.org.info.device
  device   = each.key
  source   = "../../modules/features/routing/vrf"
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
  for_each = module.org.info.device
  device   = each.key
  source   = "../../modules/features/interface/eth"
  eth = {
    GigabitEthernet1 : {
      shutdown       = false
      description    = each.value.g1.des
      vrf_forwarding = each.value.g1.vrf
      ipv4_addr      = each.value.g1.ip
      ipv4_addr_mask = each.value.g1.mask
    }
    GigabitEthernet2 : {
      shutdown       = false
      description    = each.value.g2.des
      vrf_forwarding = each.value.g2.vrf
      ipv4_addr      = each.value.g2.ip
      ipv4_addr_mask = each.value.g2.mask
    }
    GigabitEthernet3 : {
      shutdown       = false
      description    = each.value.g3.des
      vrf_forwarding = each.value.g3.vrf
      ipv4_addr      = each.value.g3.ip
      ipv4_addr_mask = each.value.g3.mask
    }

  }
  depends_on = [module.vrf]
}


# Save only when explicitly invoked; ordinary applies do not trigger this action.
action "iosxe_save_config" "wr_mem" {
  for_each = module.org.info.device

  config {
    device = each.key
  }
}
