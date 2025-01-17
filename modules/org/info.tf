locals {
  global = {
    vrf_ulay = "ULAY"
    vrf_prod = "PROD"
  }
}

locals {
  devices = {
    c8kv1 = {
      hostname = "c8kv1.local"
      asn      = "65001"
      g2 = {
        vrf  = local.global.vrf_ulay
        ip   = "10.1.0.1"
        mask = "255.255.255.252"
        gw   = ""
      }
      tu2 = {
        vrf  = local.global.vrf_prod
        ip   = "10.2.0.1"
        mask = "255.255.255.252"
        gw   = ""
      }
      lo2 = {
        vrf  = local.global.vrf_prod
        ip   = "10.2.1.1"
        mask = "255.255.255.255"
        gw   = ""
      }
    }

    c8kv2 = {
      hostname = "c8kv2.local"
      asn      = "65002"
      g2 = {
        vrf  = local.global.vrf_ulay
        ip   = "10.1.0.2"
        mask = "255.255.255.252"
        gw   = ""
      }
      tu2 = {
        vrf  = local.global.vrf_prod
        ip   = "10.2.0.2"
        mask = "255.255.255.252"
        gw   = ""
      }
      lo2 = {
        vrf  = local.global.vrf_prod
        ip   = "10.2.2.1"
        mask = "255.255.255.255"
        gw   = ""
      }
    }
  }
}




# ACL definition
locals {
  acls = {
    std = {
      std_test = {
        name = "std_test"
        entries = [
          {
            sequence = 10
            remark   = "std acl"
          },
          {
            sequence   = 20
            permit_any = true
          },
          {
            sequence = 30
            deny_any = true
          },
        ]
      }
    }
    ext = {
      ext_test = {
        name = "ext_test"
        entries = [
          {
            sequence = 10
            remark   = "ext acl"
          },
          {
            sequence          = 20
            ace_rule_action   = "permit"
            ace_rule_protocol = "ip"
            source_any        = true
            destination_any   = true
          },
          {
            sequence          = 30
            ace_rule_action   = "deny"
            ace_rule_protocol = "ip"
            source_any        = true
            destination_any   = true
          },
        ]
      }
    }
  }
}

# Preifx List definition
locals {
  prefix_lists = {
    prefix_list_test = {
      prefixes = [
        {
          name   = "prefix_list_test"
          seq    = 10
          action = "permit"
          ip     = "10.2.0.0/16"
        },
      ]
    }
  }
}

# AS-PATH definition
locals {
  as_paths = {
    1 = {
      name = "1"
      entries = [
        {
          action = "permit"
          regex  = "^65000"
        }
      ]
    }
  }
}

# Community List definition
locals {
  comm_lists = {
    std = {
      std_comm_list_test = {
        name           = "std_comm_list_test"
        deny_entries   = ["65000:1"]
        permit_entries = ["65002:1"]
      }
    }
    exp = {
      exp_comm_list_test = {
        name = "exp_comm_list_test"
        entries = [
          {
            action = "permit"
            regex  = "^65002:1"
          }
        ]
      }
    }
  }
}

# Route Map definition
locals {
  rmaps = {
    rmap_test = {
      name = "rmap_test"
      entries = [
        {
          seq                           = 10
          operation                     = "permit"
          match_ip_address_prefix_lists = ["prefix_list_test"]
        }
      ]
    }
  }
}

# Logging
locals {
  logging = {
    1 = {
      vrf    = local.global.vrf_prod
      host   = "1.1.1.2"
      port   = 514
      src_if = "Loopback2"
    }
  }
}

locals {
  config = {
    device      = local.devices
    acl         = local.acls
    prefix_list = local.prefix_lists
    as_path     = local.as_paths
    comm_list   = local.comm_lists
    rmap        = local.rmaps
    logging     = local.logging
    global      = local.global
  }
}

output "info" {
  value = local.config
}
