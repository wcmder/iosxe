locals {
  info = {
    c8kv1 = {
      hostname = "c8kv1.local"
      asn      = "65001"
      g2 = {
        vrf  = "vrf_1"
        ip   = "10.1.0.1"
        mask = "255.255.255.252"
        gw   = ""
      }
      tu2 = {
        vrf  = "vrf_2"
        ip   = "10.2.0.1"
        mask = "255.255.255.252"
        gw   = ""
      }
      lo2 = {
        vrf  = "vrf_2"
        ip   = "10.2.1.1"
        mask = "255.255.255.255"
        gw   = ""
      }
    }

    c8kv2 = {
      hostname = "c8kv2.local"
      asn      = "65002"
      g2 = {
        vrf  = "vrf_1"
        ip   = "10.1.0.2"
        mask = "255.255.255.252"
        gw   = ""
      }
      tu2 = {
        vrf  = "vrf_2"
        ip   = "10.2.0.2"
        mask = "255.255.255.252"
        gw   = ""
      }
      lo2 = {
        vrf  = "vrf_2"
        ip   = "10.2.2.1"
        mask = "255.255.255.255"
        gw   = ""
      }
    }

    acl         = local.acls
    prefix_list = local.prefix_lists
    as_path     = local.as_paths
    comm_list   = local.comm_lists
    rmap        = local.rmaps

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

output "info" {
  value = local.info
}
