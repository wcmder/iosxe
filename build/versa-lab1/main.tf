module "org" {
  source = "../../modules/context/org2"
}

module "stack" {
  source = "../../stacks/versa-lab1"
  context = {
    global = var.global
    device = var.devices
  }
  usernames = var.usernames
}

# Save action remains available for manual invocation as well.
action "iosxe_save_config" "wr_mem" {
  for_each = var.devices

  config {
    device = each.key
  }
}

# Run after the complete stack, including when an apply restores router drift.
resource "terraform_data" "save_config" {
  for_each = var.save_config ? toset(keys(var.devices)) : toset([])

  triggers_replace = [timestamp()]
  depends_on       = [module.stack]

  lifecycle {
    action_trigger {
      events  = [after_create]
      actions = [action.iosxe_save_config.wr_mem[each.key]]
    }
  }
}
