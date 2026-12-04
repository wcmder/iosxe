output "info" {
  description = "Static organization settings consumed by deployment stacks."
  value = {
    global = var.global
    device = var.devices
  }
}
