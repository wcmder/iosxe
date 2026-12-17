mock_provider "iosxe" {}

variables {
  global = {
    vrf = {
      ulay = { name = "TEST-ULAY", rd = "1:1" }
      prod = { name = "PROD", rd = "1:2" }
      vpls = { name = "VPLS", rd = "1:3" }
    }
  }
  devices = {
    "d1" : {
      "host" : "192.0.2.1",
      "hostname" : "test-router-1",
      static_routes     = null
      static_routes_vrf = null
      interfaces = {
        GigabitEthernet1 : {
          "des" : "Test interface 1",
          "ip" : "10.1.1.1",
          "mask" : "255.255.255.0"
        },
        GigabitEthernet2 : {
          "des" : "Test interface 2",
          "ip" : "10.1.2.1",
          "mask" : "255.255.255.0"
        },
        GigabitEthernet3 : {
          "des" : "Test interface 3",
          "ip" : "10.1.3.1",
          "mask" : "255.255.255.0"
        }
      }
    },
    "d2" : {
      "host" : "192.0.2.2",
      "hostname" : "test-router-2",
      static_routes = {
        default = {
          prefix   = "0.0.0.0"
          mask     = "0.0.0.0"
          next_hop = "192.0.2.254", distance = 5
        }
        remote = {
          prefix   = "198.51.100.0"
          mask     = "255.255.255.0"
          next_hop = "192.0.2.253"
          distance = 20
        }
      }
      static_routes_vrf = {
        underlay = {
          vrf = "TEST-ULAY"
          routes = [
            { prefix = "203.0.113.0", mask = "255.255.255.0", next_hop = "10.2.1.254" },
            { prefix = "0.0.0.0", mask = "0.0.0.0", next_hop = "10.2.3.254" }
          ]
        }
      }
      interfaces = {
        GigabitEthernet5 = {
          des  = "Router 2 extra link"
          ip   = "10.2.5.1"
          mask = "255.255.255.0"
          vrf  = "PROD"
        },
        GigabitEthernet1 : {
          "des" : "Router 2 link A",
          "ip" : "10.2.1.1",
          "mask" : "255.255.255.128"
        },
        GigabitEthernet2 : {
          "des" : "Router 2 link B",
          "ip" : "10.2.2.1",
          "mask" : "255.255.255.0"
        },
        GigabitEthernet3 : {
          "des" : "Router 2 link C",
          "ip" : "10.2.3.1",
          "mask" : "255.255.255.0"
        }
      }
    }
  }
  usernames = {
    wder = { privilege = 15, secret_encryption = "9", secret = "mock-secret" }
  }
  iosxe_username = "test"
  iosxe_password = "test"
}

run "plans_two_routers" {
  command = plan

  assert {
    condition     = toset(keys(terraform_data.save_config)) == toset(["d1", "d2"])
    error_message = "Automatic saving must be enabled for both routers by default."
  }
  assert {
    condition     = toset(module.stack.device_names) == toset(["d1", "d2"])
    error_message = "The stack must receive both routers."
  }
  assert {
    condition     = length(keys(module.org.info)) == 0
    error_message = "Organization info must remain empty; deployment settings come from tfvars."
  }
}

run "plans_without_saving" {
  command = plan
  variables {
    save_config = false
  }
  assert {
    condition     = length(terraform_data.save_config) == 0
    error_message = "Disabling save_config must remove all automatic save triggers."
  }
}
