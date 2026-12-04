# Preserve existing per-device resource instances when introducing the stack module.

moved {
  from = module.user
  to   = module.stack.module.user
}

moved {
  from = module.system
  to   = module.stack.module.system
}

moved {
  from = module.cdp
  to   = module.stack.module.cdp
}

moved {
  from = module.service
  to   = module.stack.module.service
}

moved {
  from = module.vrf
  to   = module.stack.module.vrf
}

moved {
  from = module.eth
  to   = module.stack.module.eth
}
