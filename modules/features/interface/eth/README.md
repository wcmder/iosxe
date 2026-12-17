# Ethernet interfaces

Each `eth` map key is a full interface name, such as `GigabitEthernet1`.
Service instances use the fields exposed by CiscoDevNet/iosxe 1.3.0:

```hcl
module "eth" {
  source = "../../modules/features/interface/eth"
  device = "d3"
  eth = {
    GigabitEthernet1 = {
      shutdown = false
      service_instances = [{
        id                     = 20
        ethernet               = true
        encapsulation_untagged = true
      }]
    }
  }
}
```

`ethernet` defaults to true. Omitting `service_instances` leaves the field unset.
Tagged service instances additionally accept `encapsulation_dot1q_vlan_id`,
`rewrite_pop_tags` (1 or 2, symmetric), and `bridge_domain_id`. A single
`iosxe_cli` resource per device configures these fields with `raw = true`. Commands run in
service-instance context: encapsulation first, optional rewrite next, then
bridge-domain membership. Raw CLI bypasses YANG translation and has no automatic
rollback.

The interface-level `encapsulation_dot1q_vlan_id` remains subinterface
encapsulation; service-instance encapsulation goes inside `service_instances`.

The versa-lab1 stack forwards service instances and leaves the physical
interface VRF unset when service instances are supplied, unless explicitly
configured. Assign the routed address and VRF to the corresponding BDI.

The Ethernet resource creates the base service instances;
the CLI resource runs afterward and reapplies when the parent resource changes.

CLI resources cannot read back configuration or detect drift. Omitting a setting
or removing its CLI resource does not undo previously executed commands; remove
unwanted settings explicitly on the router. Changing a configured value sends
the updated positive command. Verify the resulting running configuration after
applying.

All service instances are batched into one ordered CLI request per device to
avoid separate requests interleaving service-instance contexts. The former
per-instance CLI records are forgotten without deleting router configuration.
