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
    2 : {
      name             = var.context.global.vrf_prod
      rd               = "1:2"
      addr_family_ipv4 = true
      addr_family_ipv6 = true
    }
  }
}

module "bdi" {
  for_each = var.context.device
  device   = each.key
  source   = "../../modules/features/interface/bdi"
  bdi = {
    for name, interface in each.value.bdi : name => {
      delete_mode                 = interface.delete_mode
      ip_mtu                      = interface.ip_mtu
      encapsulation_dot1q_vlan_id = interface.encapsulation_dot1q_vlan_id
      ipv4_addr                   = interface.ip
      ipv4_addr_mask              = interface.mask
      vrf_forwarding              = coalesce(interface.vrf, var.context.global.vrf_ulay)
      zone_member_security        = interface.zone_member_security
    }
  }

  depends_on = [module.vrf]
}

module "eth" {
  for_each = var.context.device
  device   = each.key
  source   = "../../modules/features/interface/eth"
  eth = {
    for name, interface in each.value.interfaces : name => {
      shutdown                    = false
      description                 = interface.des
      vrf_forwarding              = interface.service_instances == null ? coalesce(interface.vrf, var.context.global.vrf_ulay) : interface.vrf
      ipv4_addr                   = interface.ip
      ipv4_addr_mask              = interface.mask
      encapsulation_dot1q_vlan_id = interface.encapsulation_dot1q_vlan_id
      service_instances           = interface.service_instances
    }
  }
  depends_on = [module.vrf]
}



# A null or omitted route map produces no route resources for that device.
module "static_routes" {
  source   = "../../modules/features/routing/static_rt"
  for_each = var.context.device
  device   = each.key
  static = each.value.static_routes == null ? null : {
    for name, route in each.value.static_routes : name => {
      prefix = route.prefix
      mask   = route.mask
      next_hops = [{
        next_hop  = route.next_hop
        global    = route.global
        distance  = route.distance
        name      = route.name
        permanent = route.permanent
        tag       = route.tag
      }]
    }
  }
}

module "static_routes_vrf" {
  source   = "../../modules/features/routing/static_rt_vrf"
  for_each = var.context.device
  device   = each.key
  vrf = each.value.static_routes_vrf == null ? null : {
    for name, group in each.value.static_routes_vrf : name => {
      vrf = group.vrf
      routes = [for route in group.routes : {
        prefix = route.prefix
        mask   = route.mask
        next_hops = [{
          next_hop  = route.next_hop
          global    = route.global
          distance  = route.distance
          name      = route.name
          permanent = route.permanent
          tag       = route.tag
        }]
      }]
    }
  }
  depends_on = [module.vrf]
}
