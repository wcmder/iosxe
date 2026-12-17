# Migrate existing VRFs to the keys used in global.vrf.

moved {
  from = module.stack.module.vrf["control"].iosxe_vrf.vrf["1"]
  to   = module.stack.module.vrf["control"].iosxe_vrf.vrf["ulay"]
}

moved {
  from = module.stack.module.vrf["control"].iosxe_vrf.vrf["2"]
  to   = module.stack.module.vrf["control"].iosxe_vrf.vrf["prod"]
}

moved {
  from = module.stack.module.vrf["internet"].iosxe_vrf.vrf["1"]
  to   = module.stack.module.vrf["internet"].iosxe_vrf.vrf["ulay"]
}

moved {
  from = module.stack.module.vrf["internet"].iosxe_vrf.vrf["2"]
  to   = module.stack.module.vrf["internet"].iosxe_vrf.vrf["prod"]
}

moved {
  from = module.stack.module.vrf["siteb"].iosxe_vrf.vrf["1"]
  to   = module.stack.module.vrf["siteb"].iosxe_vrf.vrf["ulay"]
}

moved {
  from = module.stack.module.vrf["siteb"].iosxe_vrf.vrf["2"]
  to   = module.stack.module.vrf["siteb"].iosxe_vrf.vrf["prod"]
}
