locals {
  service_instances = merge({}, [
    for name, interface in(var.eth == null ? {} : var.eth) : {
      for instance in(interface.service_instances == null ? [] : interface.service_instances) :
      "${name}:${instance.id}" => {
        interface = name
        instance  = instance
      }
    }
  ]...)
}

resource "iosxe_cli" "service_instance" {
  for_each = local.service_instances
  device   = var.device
  # Bypass the YANG-to-CLI translation that failed for these settings.
  raw = true
  cli = join("\n", compact([
    "interface ${each.value.interface}",
    " service instance ${each.value.instance.id} ethernet",
    each.value.instance.encapsulation_dot1q_vlan_id == null ? "" : "  encapsulation dot1q ${each.value.instance.encapsulation_dot1q_vlan_id}",
    each.value.instance.encapsulation_untagged == true ? "  encapsulation untagged" : "",
    each.value.instance.rewrite_pop_tags == null ? "" : "  rewrite ingress tag pop ${each.value.instance.rewrite_pop_tags} symmetric",
    each.value.instance.bridge_domain_id == null ? "" : "  bridge-domain ${each.value.instance.bridge_domain_id}",
    " exit",
    "exit",
  ]))

  depends_on = [iosxe_interface_ethernet.eth]

  lifecycle {
    # Reapply CLI after the parent interface changes, even if CLI text is unchanged.
    replace_triggered_by = [iosxe_interface_ethernet.eth]
  }
}
