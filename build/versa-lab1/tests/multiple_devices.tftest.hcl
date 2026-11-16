# Synthetic inventory; the mock provider never connects to these addresses.
mock_provider "iosxe" {}

override_module {
  target = module.org
  outputs = {
    info = {
      "global" : {
        "vrf_ulay" : "ULAY",
        "vrf_prod" : "PROD"
      },
      "device" : {
        "d1" : {
          "host" : "192.0.2.1",
          "hostname" : "test-router-1",
          "g1" : {
            "vrf" : "ULAY",
            "des" : "Test interface 1",
            "ip" : "10.1.1.1",
            "mask" : "255.255.255.0"
          },
          "g2" : {
            "vrf" : "ULAY",
            "des" : "Test interface 2",
            "ip" : "10.1.2.1",
            "mask" : "255.255.255.0"
          },
          "g3" : {
            "vrf" : "ULAY",
            "des" : "Test interface 3",
            "ip" : "10.1.3.1",
            "mask" : "255.255.255.0"
          }
        },
        "d2" : {
          "host" : "192.0.2.2",
          "hostname" : "test-router-2",
          "g1" : {
            "vrf" : "ULAY",
            "des" : "Test interface 1",
            "ip" : "10.2.1.1",
            "mask" : "255.255.255.0"
          },
          "g2" : {
            "vrf" : "ULAY",
            "des" : "Test interface 2",
            "ip" : "10.2.2.1",
            "mask" : "255.255.255.0"
          },
          "g3" : {
            "vrf" : "ULAY",
            "des" : "Test interface 3",
            "ip" : "10.2.3.1",
            "mask" : "255.255.255.0"
          }
        }
      }
    }
  }
}

run "plans_two_routers" {
  command = plan

  assert {
    condition     = toset(keys(module.eth)) == toset(["d1", "d2"])
    error_message = "Both routers must have an interface module instance."
  }
  assert {
    condition     = toset(keys(module.system)) == toset(["d1", "d2"])
    error_message = "Both routers must have a system module instance."
  }
}
