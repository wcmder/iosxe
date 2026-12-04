# cli command for troubleshooting - monitor log profile restconf internal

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
  }
}

module "system" {
  source   = "../../modules/features/system/system"
  hostname = module.org.info.device.c8kv2.hostname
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
      vrf_forwarding = module.org.info.device.c8kv2.g2.vrf
      ipv4_addr      = module.org.info.device.c8kv2.g2.ip
      ipv4_addr_mask = module.org.info.device.c8kv2.g2.mask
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
      vrf_forwarding = module.org.info.device.c8kv2.lo2.vrf
      ipv4_addr      = module.org.info.device.c8kv2.lo2.ip
      ipv4_addr_mask = module.org.info.device.c8kv2.lo2.mask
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
      vrf_forwarding                  = module.org.info.device.c8kv2.tu2.vrf
      ipv4_addr                       = module.org.info.device.c8kv2.tu2.ip
      ipv4_addr_mask                  = module.org.info.device.c8kv2.tu2.mask
      tunnel_dest_ipv4                = module.org.info.device.c8kv1.g2.ip
      tunnel_src                      = "GigabitEthernet2"
      tunnel_protection_ipsec_profile = "ipsec_profile"
    }
  }
  depends_on = [
    module.vrf,
    module.ipsec_profile
  ]
}

resource "iosxe_cli" "tunnel_vrf" {
  cli        = <<-EOT
  interface Tunnel2
  tunnel vrf ULAY
  EOT
  depends_on = [module.tun]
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
      match_addr_local_ips = [module.org.info.device.c8kv2.g2.ip]
      match_fvrf           = module.org.info.device.c8kv2.g2.vrf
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
          name           = module.org.info.device.c8kv1.hostname
          ipv4_address   = module.org.info.device.c8kv1.g2.ip
          ipv4_mask      = module.org.info.device.c8kv1.g2.mask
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
      match_addr_local_ip   = module.org.info.device.c8kv2.g2.ip
      match_fvrf            = module.org.info.device.c8kv2.g2.vrf
      match_id_remote_ipv4_ips = [
        {
          address = module.org.info.device.c8kv1.g2.ip
          mask    = module.org.info.device.c8kv1.g2.mask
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
  asn        = module.org.info.device.c8kv2.asn
  depends_on = [module.vrf]
}

module "addrf_ipv4_vrf" {
  source = "../../modules/features/routing/bgp/addrf_ipv4_vrf"
  asn    = module.org.info.device.c8kv2.asn
  vrfs = [
    {
      name = module.org.info.global.vrf_ulay
    },
    {
      name                                = module.org.info.global.vrf_prod
      ipv4_unicast_redistribute_connected = true
    }
  ]
  depends_on = [module.bgp]
}

module "addrf_ipv4u_vrf_neig" {
  source = "../../modules/features/routing/bgp/addrf_ipv4u_vrf_neig"
  neig = {
    1 : {
      vrf                  = module.org.info.global.vrf_ulay
      asn                  = module.org.info.device.c8kv2.asn
      ip                   = module.org.info.device.c8kv1.g2.ip
      remote_as            = module.org.info.device.c8kv1.asn
      activate             = true
      soft_reconfiguration = "inbound"
    }
    2 : {
      vrf                  = module.org.info.global.vrf_prod
      asn                  = module.org.info.device.c8kv2.asn
      ip                   = module.org.info.device.c8kv1.tu2.ip
      remote_as            = module.org.info.device.c8kv1.asn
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
  server_vrfs = [
    {
      name = module.org.info.global.vrf_prod
      servers = [
        {
          ip_address = "10.2.1.1"
          key        = 1
        }
      ]
    }
  ]
}

resource "iosxe_save_config" "wr_mem" {
  save = false
}
