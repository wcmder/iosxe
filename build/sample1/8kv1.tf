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
      match_addr_local_ips = ["10.1.0.1"]
      match_fvrf           = "vrf_1"
      proposals = [
        {
          proposals = "ikev2_proposal"
        }
      ]
    }
  }
  depends_on = [module.ikev2_proposal]
}

# ikev2 keyrings - match remote id - ip, fqdn
module "ikev2_keyring" {
  source = "../../modules/features/crypto/ikev2_keyring"
  keyrings = {
    ikev2_keys : {
      peers = [
        {
          name                      = "8kv2"
          ipv4_address              = "10.1.0.2"
          ipv4_mask                 = "255.255.255.255"
          pre_shared_key            = "cisco123"
          pre_shared_key_encryption = "0"
        }
      ]
    }
  }
}

# ikev2 profile - set local id and match remote id - ip, fqdn
module "ikev2_profile" {
  source = "../../modules/features/crypto/ikev2_profile"
  profiles = {
    ikev2_profile : {
      delete_mode           = "all"
      auth_local_pre_share  = true
      auth_remote_pre_share = true
      keyring_local         = "ikev2_keys"
      match_addr_local_ip   = "10.1.0.1"
      match_fvrf            = "vrf_1"
      match_id_remote_ipv4_ips = [
        {
          address = "10.1.0.2"
          mask    = "255.255.255.255"
        }
      ]
    }
  }
  depends_on = [module.ikev2_keyring]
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
      shutdown                        = false
      description                     = "VRF2 TUNNEL"
      ipv4_addr                       = "10.2.0.1"
      ipv4_addr_mask                  = "255.255.255.252"
      tunnel_dest_ipv4                = "10.1.0.2"
      tunnel_src                      = "GigabitEthernet2"
      tunnel_protection_ipsec_profile = "ipsec_profile"
      vrf_forwarding                  = "vrf_2"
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
      name                                = "vrf_2"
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
