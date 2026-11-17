terraform {
  required_version = ">= 1.17.2"
  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

# Provider 1.2.0 manages these entries through the parent resource.
# Pass this output to the logging or snmp_srv module; this module performs no writes.
output "hosts" {
  value = var.hosts == null ? null : [for key in sort(keys(var.hosts)) : var.hosts[key]]
}
