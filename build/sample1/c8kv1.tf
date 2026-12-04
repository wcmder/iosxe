# troubleshooting command - monitor log profile restconf internal

module "org" {
  source = "../../modules/context/org/"
}

module "user" {
  source = "../../modules/features/aaa/usr"
  usernames = {
    wder : {
      secret            = "$14$FMQD$laPJm4.svoLOYU$GtHeW3P1PWjCdxlBY5fCFSHaF8vmMVWfMLcX3NyIpWU" # test123
      privilege         = 15
      secret_encryption = "9"
    }
    test : {
      secret            = "$14$hKfl$ldzuGM4aTguSKk$WD/kwFwUXiVINhw83cpJl40Ka2LLsI6YS/tVbK8pvVA"
      privilege         = 2
      secret_encryption = "9"
    }
  }
}

module "system" {
  source   = "../../modules/features/system/system"
  hostname = module.org.info.device.c8kv1.hostname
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
    2 : {
      name             = module.org.info.global.vrf_prod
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
      vrf_forwarding = module.org.info.device.c8kv1.g2.vrf
      ipv4_addr      = module.org.info.device.c8kv1.g2.ip
      ipv4_addr_mask = module.org.info.device.c8kv1.g2.mask
    }
    "GigabitEthernet3.10" : {
      shutdown                    = false
      description                 = "SUB IF TEST"
      encapsulation_dot1q_vlan_id = 10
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
      vrf_forwarding = module.org.info.device.c8kv1.lo2.vrf
      ipv4_addr      = module.org.info.device.c8kv1.lo2.ip
      ipv4_addr_mask = module.org.info.device.c8kv1.lo2.mask
    }
  }
  depends_on = [module.vrf]
}

module "tun" {
  source = "../../modules/features/interface/tun"
  tun = {
    2 : {
      shutdown                        = false
      description                     = "VRF2 TUNNEL"
      vrf_forwarding                  = module.org.info.device.c8kv1.tu2.vrf
      ipv4_addr                       = module.org.info.device.c8kv1.tu2.ip
      ipv4_addr_mask                  = module.org.info.device.c8kv1.tu2.mask
      tunnel_dest_ipv4                = module.org.info.device.c8kv2.g2.ip
      tunnel_src                      = "GigabitEthernet2"
      tunnel_protection_ipsec_profile = "ipsec_profile"
    }
  }
  depends_on = [
    module.vrf,
    module.ipsec_profile
  ]
}

# removing this DOES NOT affect the device config, use 'no x'
resource "iosxe_cli" "tunnel_vrf" {
  cli        = <<-EOT
  interface Tunnel2
  tunnel vrf ULAY
  EOT
  depends_on = [module.tun]
}

# removing this DOES NOT affect the device config, use 'no x'
resource "iosxe_cli" "logging_host" {
  cli        = <<-EOT
  logging host 1.1.1.2 vrf PROD
  EOT
  depends_on = [module.tun]
}

module "static_rt_vrf" {
  source = "../../modules/features/routing/static_rt_vrf"
  vrf = {
    1 : {
      vrf = module.org.info.global.vrf_ulay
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

module "acl_std" {
  source = "../../modules/features/list/acl_std"
  acls = {
    std_test : {
      name    = module.org.info.acl.std.std_test.name
      entries = module.org.info.acl.std.std_test.entries
    }
  }
}

module "acl_ext" {
  source = "../../modules/features/list/acl_ext"
  acls = {
    ext_test : {
      name    = module.org.info.acl.ext.ext_test.name
      entries = module.org.info.acl.ext.ext_test.entries
    }
  }
}

module "prefix_list" {
  source = "../../modules/features/list/pflist"
  lists = {
    prefix_list_test : {
      prefixes = module.org.info.prefix_list.prefix_list_test.prefixes
    }
  }
}

module "as_path" {
  source = "../../modules/features/list/as_path"
  as_paths = {
    aspath1 : {
      name    = module.org.info.as_path.1.name
      entries = module.org.info.as_path.1.entries
    }
  }
}

module "comm_list_std" {
  source = "../../modules/features/list/comm_std"
  lists = {
    std_comm_list_test : {
      name           = module.org.info.comm_list.std.std_comm_list_test.name
      deny_entries   = module.org.info.comm_list.std.std_comm_list_test.deny_entries
      permit_entries = module.org.info.comm_list.std.std_comm_list_test.permit_entries
    }
  }
}

module "comm_list_exp" {
  source = "../../modules/features/list/comm_exp"
  lists = {
    exp_comm_list_test : {
      name    = module.org.info.comm_list.exp.exp_comm_list_test.name
      entries = module.org.info.comm_list.exp.exp_comm_list_test.entries
    }
  }
}

module "rmap" {
  source = "../../modules/features/list/rmap"
  rmaps = {
    rmap_test : {
      name    = module.org.info.rmap.rmap_test.name
      entries = module.org.info.rmap.rmap_test.entries
    }
  }
}

# ikev2 timers
module "ikev2" {
  source = "../../modules/features/crypto/ikev2"
}

# ikev2 proposal
module "ikev2_proposal" {
  source = "../../modules/features/crypto/ikev2_proposal"
  proposals = {
    ikev2_proposal : {
      encryption_aes_gcm_256 = true
      group_twenty           = true
      prf_sha256             = true
    }
  }
}

# ikev2 policies - match local to a proposal
module "ikev2_policy" {
  source = "../../modules/features/crypto/ikev2_policy"
  policies = {
    ikev2_policy : {
      match_addr_local_ips = [module.org.info.device.c8kv1.g2.ip]
      match_fvrf           = module.org.info.device.c8kv1.g2.vrf
      proposals = [
        {
          proposals = "ikev2_proposal"
        }
      ]
    }
  }
  depends_on = [
    module.ikev2_proposal,
    module.vrf
  ]
}

# ikev2 keyrings - match remote id - ip, fqdn
module "ikev2_keyring" {
  source = "../../modules/features/crypto/ikev2_keyring"
  keyrings = {
    ikev2_keys : {
      peers = [
        {
          name           = module.org.info.device.c8kv2.hostname
          ipv4_address   = module.org.info.device.c8kv2.g2.ip
          ipv4_mask      = module.org.info.device.c8kv2.g2.mask
          pre_shared_key = "cisco123"
        }
      ]
    }
  }
}

# ikev2 profile - set local id and match remote id: ip, fqdn
module "ikev2_profile" {
  source = "../../modules/features/crypto/ikev2_profile"
  profiles = {
    ikev2_profile : {
      delete_mode           = "all"
      auth_local_pre_share  = true
      auth_remote_pre_share = true
      keyring_local         = "ikev2_keys"
      match_addr_local_ip   = module.org.info.device.c8kv1.g2.ip
      match_fvrf            = module.org.info.device.c8kv1.g2.vrf
      match_id_remote_ipv4_ips = [
        {
          address = module.org.info.device.c8kv2.g2.ip
          mask    = module.org.info.device.c8kv2.g2.mask
        }
      ]
    }
  }
  depends_on = [
    module.ikev2_keyring,
    module.vrf
  ]
}

# ipsec ts
module "ipsec_ts" {
  source = "../../modules/features/crypto/ipsec_ts"
  tsets = {
    ipsec_ts : {
      mode_tunnel = true
      esp         = "esp-aes"
      esp_hmac    = "esp-sha256-hmac"
    }
  }
}

# ipsec prfoile
module "ipsec_profile" {
  source = "../../modules/features/crypto/ipsec_profile"
  profiles = {
    ipsec_profile : {
      ipsec_ts_set  = ["ipsec_ts"]
      ikev2_profile = "ikev2_profile"
    }
  }
  depends_on = [
    module.ipsec_ts,
    module.ikev2_profile
  ]
}

module "bgp" {
  source     = "../../modules/features/routing/bgp/bgp"
  asn        = module.org.info.device.c8kv1.asn
  depends_on = [module.vrf]
}

module "bgp_neig" {
  source = "../../modules/features/routing/bgp/bgp_neig"
  neig = {
    neig1 : {
      asn       = module.org.info.device.c8kv1.asn
      ip        = "10.0.0.2"
      remote_as = module.org.info.device.c8kv2.asn
    }
  }
  depends_on = [module.bgp]
}

module "addrf_ipv4" {
  source = "../../modules/features/routing/bgp/addrf_ipv4"
  asn    = module.org.info.device.c8kv1.asn
  ipv4_unicast_aggregate_addresses = [ # TEST ONLY
    {
      ipv4_address = "10.0.0.0"
      ipv4_mask    = "255.255.0.0"
    }
  ]
  depends_on = [module.bgp_neig]
}

module "addrf_ipv4u_neig" {
  source = "../../modules/features/routing/bgp/addrf_ipv4u_neig"
  neig = {
    neig1 : {
      asn                  = module.org.info.device.c8kv1.asn
      ip                   = "10.0.0.2"
      activate             = true
      soft_reconfiguration = "inbound"
    }
  }
  depends_on = [module.addrf_ipv4]
}

module "addrf_ipv4_vrf" {
  source = "../../modules/features/routing/bgp/addrf_ipv4_vrf"
  asn    = module.org.info.device.c8kv1.asn
  vrfs = [
    {
      name                                = module.org.info.global.vrf_ulay
      ipv4_unicast_redistribute_connected = true
      ipv4_unicast_aggregate_addresses = [
        {
          ipv4_address = "10.1.0.0"
          ipv4_mask    = "255.255.0.0"
        }
      ]
    },
    {
      name                                = module.org.info.global.vrf_prod
      ipv4_unicast_redistribute_connected = true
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
  source = "../../modules/features/routing/bgp/addrf_ipv4u_vrf_neig"
  neig = {
    1 : {
      vrf                  = module.org.info.global.vrf_ulay
      asn                  = module.org.info.device.c8kv1.asn
      ip                   = module.org.info.device.c8kv2.g2.ip
      remote_as            = module.org.info.device.c8kv2.asn
      activate             = true
      soft_reconfiguration = "inbound"
    }
    2 : {
      vrf                  = module.org.info.global.vrf_prod
      asn                  = module.org.info.device.c8kv1.asn
      ip                   = module.org.info.device.c8kv2.tu2.ip
      remote_as            = module.org.info.device.c8kv2.asn
      activate             = true
      soft_reconfiguration = "inbound"
    }
  }
  depends_on = [module.addrf_ipv4_vrf]
}

module "ntp" {
  source               = "../../modules/features/system/ntp/ntp"
  authenticate         = true
  trap_source_loopback = 2
  authentication_keys = [
    {
      number          = 1
      md5             = "09584B1A0D"
      encryption_type = 7
    }
  ]
  master         = true
  master_stratum = 3
}


module "logging" {
  source            = "../../modules/features/system/logging/logging"
  buffered_severity = "debugging"
  origin_id_type    = "hostname"
  source_interfaces_vrf = [
    {
      interface_name = module.org.info.logging.1.src_if
      vrf            = module.org.info.logging.1.vrf
    }
  ]
  depends_on = [
    module.lo,
    module.vrf,
  ]
}

/*
# id not match between config and state, requires 'replace' everytime
module "logging_host_vrf" {
  source = "../../modules/features/system/logging/ipv4_host_vrf"
  hosts = {
    h1 : {
      ipv4_host = module.org.info.logging.1.host
      vrf       = module.org.info.logging.1.vrf
    }
  }
  depends_on = [module.vrf]
}
*/

module "snmp_srv" {
  source   = "../../modules/features/system/snmp/snmp_srv"
  contact  = "Wallace Der"
  location = "virtual"
  contexts = [
    {
      name = "mon"
    }
  ]
  views = [
    {
      name    = "interface"
      mib     = "interfaces"
      inc_exl = "included"
    }
  ]
}

module "snmp_grp" {
  source = "../../modules/features/system/snmp/snmp_grp"
  grps = {
    read_grp : {
      name = "read_grp"
      v3_security = [
        {
          security_level = "priv"
          context_node   = "mon"
          read_node      = "interface"
          notify_node    = "interface"
        }
      ]
    }
  }
}

/*
# id not match between config and state, requires 'replace' everytime
module "snmp_usr" {
  source = "../../modules/features/system/snmp/snmp_usr"
  usrs = {
    user1 : {
      username                   = "MON"
      grpname                    = "read_grp"
      v3_auth_algorithm          = "sha"
      v3_auth_password           = "what"
      v3_auth_priv_aes_algorithm = "128"
      v3_auth_priv_aes_password  = "what"
      v3_auth_access_acl_name    = "std_test"
    }
  }
  depends_on = [
    module.acl_std,
    module.snmp_grp,
  ]
}
*/

resource "iosxe_save_config" "wr_mem" {
  save = false
}

output "test" {
  value = module.eth.name_ip_mask
}
