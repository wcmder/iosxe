locals {
  service_instance_interfaces = {
    for name, interface in(var.eth == null ? {} : var.eth) : name => interface
    if length(interface.service_instances == null ? [] : interface.service_instances) > 0
  }

  service_instance_cli = join("\n", flatten([
    for name, interface in local.service_instance_interfaces : concat(
      ["interface ${name}"],
      flatten([
        for instance in interface.service_instances : compact([
          " service instance ${instance.id} ethernet",
          instance.encapsulation_dot1q_vlan_id == null ? "" : "  encapsulation dot1q ${instance.encapsulation_dot1q_vlan_id}",
          instance.encapsulation_untagged == true ? "  encapsulation untagged" : "",
          instance.rewrite_pop_tags == null ? "" : "  rewrite ingress tag pop ${instance.rewrite_pop_tags} symmetric",
          instance.bridge_domain_id == null ? "" : "  bridge-domain ${instance.bridge_domain_id}",
          " exit",
        ])
      ]),
      ["exit"],
    )
  ]))
}

# One request per device keeps all service-instance context changes sequential.
resource "iosxe_cli" "service_instances" {
  count  = length(local.service_instance_interfaces) == 0 ? 0 : 1
  device = var.device
  raw    = true
  cli    = "${local.service_instance_cli}\n"

  depends_on = [iosxe_interface_ethernet.eth]

  lifecycle {
    replace_triggered_by = [iosxe_interface_ethernet.eth]
  }
}

# Retire per-instance CLI records without removing router configuration.
removed {
  from = iosxe_cli.service_instance
  lifecycle {
    destroy = false
  }
}
