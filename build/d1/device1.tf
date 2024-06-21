# cli command for troubleshooting - monitor log profile restconf internal

module "wder" {
  source            = "../../modules/features/username"
  name              = "wder"
  secret            = "$14$FMQD$laPJm4.svoLOYU$GtHeW3P1PWjCdxlBY5fCFSHaF8vmMVWfMLcX3NyIpWU"
  privilege         = 15
  secret_encryption = "9"
}

module "vrf_10" {
  source = "../../modules/features/vrf"
  rd     = "1:1"
  name   = "vrf_10"
}

module "eth" {
  source = "../../modules/features/eth"
  eth = {
    eth2 : {
      type           = "GigabitEthernet"
      name           = "2"
      shutdown       = false
      description    = "TEST PORT"
      ipv4_addr      = "10.255.0.1"
      ipv4_addr_mask = "255.255.255.0"
      helper_addresses = [{
        address = "1.1.1.1"
        global  = true
      }]
    }
  }
}

module "cdp" {
  source = "../../modules/features/cdp"
}

module "service" {
  source = "../../modules/features/service"
}

output "test" {
  value = module.eth.name_id
}
