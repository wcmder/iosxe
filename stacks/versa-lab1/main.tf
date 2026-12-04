module "user" {
  for_each  = var.context.device
  device    = each.key
  source    = "../../modules/features/aaa/usr"
  usernames = var.usernames
}

module "system" {
  for_each = var.context.device
  device   = each.key
  source   = "../../modules/features/system/system"
  hostname = each.value.hostname
}

module "cdp" {
  for_each = var.context.device
  device   = each.key
  source   = "../../modules/features/system/cdp"
}

module "service" {
  for_each = var.context.device
  device   = each.key
  source   = "../../modules/features/system/service"
}

module "vrf" {
  for_each = var.context.device
  device   = each.key
  source   = "../../modules/features/routing/vrf"
  vrf = {
    1 : {
      name             = var.context.global.vrf_ulay
      rd               = "1:1"
      addr_family_ipv4 = true
      addr_family_ipv6 = true
    }
  }
}

module "eth" {
  for_each = var.context.device
  device   = each.key
  source   = "../../modules/features/interface/eth"
  eth = {
    for name, interface in each.value.interfaces : name => {
      shutdown       = false
      description    = interface.des
      vrf_forwarding = coalesce(interface.vrf, var.context.global.vrf_ulay)
      ipv4_addr      = interface.ip
      ipv4_addr_mask = interface.mask
    }
  }
  depends_on = [module.vrf]
}


