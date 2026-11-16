# Preserve the existing single-router resource ownership while adding per-device instances.
# d1 must continue to refer to the same physical router.

moved {
  from = module.user
  to   = module.user["d1"]
}

moved {
  from = module.system
  to   = module.system["d1"]
}

moved {
  from = module.cdp
  to   = module.cdp["d1"]
}

moved {
  from = module.service
  to   = module.service["d1"]
}

moved {
  from = module.vrf
  to   = module.vrf["d1"]
}

moved {
  from = module.eth
  to   = module.eth["d1"]
}

# Forget the old save resource without executing a provider delete operation.
# The on-demand action has no resource state to migrate to.
removed {
  from = iosxe_save_config.wr_mem

  lifecycle {
    destroy = false
  }
}
