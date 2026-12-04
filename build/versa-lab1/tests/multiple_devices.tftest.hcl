mock_provider "iosxe" {}

variables {
  global = {
    "vrf_ulay" : "TEST-ULAY",
    "vrf_prod" : "PROD"
  }
  devices = {
    "d1" : {
      "host" : "192.0.2.1",
      "hostname" : "test-router-1",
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
    condition     = toset(module.stack.device_names) == toset(["d1", "d2"])
    error_message = "The stack must receive both routers."
  }
  assert {
    condition     = toset(keys(module.org.info.device)) == toset(["d1", "d2"])
    error_message = "The organization context must retain both routers."
  }
}
