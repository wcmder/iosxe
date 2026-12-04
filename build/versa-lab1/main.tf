module "org" {
  source  = "../../modules/context/org2"
  global  = var.global
  devices = var.devices
}

module "stack" {
  source    = "../../stacks/versa-lab1"
  context   = module.org.info
  usernames = var.usernames
}

# Save only when explicitly invoked; ordinary applies do not trigger this action.
action "iosxe_save_config" "wr_mem" {
  for_each = module.org.info.device

  config {
    device = each.key
  }
}
