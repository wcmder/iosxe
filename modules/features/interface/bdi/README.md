# BDI interfaces

Creates BDI interfaces with the fields exposed by CiscoDevNet/iosxe 1.3.0.
Keys are numeric interface names, without the BDI prefix.

```hcl
module "bdi" {
  source = "../../modules/features/interface/bdi"
  device = "d3"
  bdi = {
    "20" = {
      ip_mtu         = 1500
      encapsulation_dot1q_vlan_id = 10
      vrf_forwarding = "PROD"
      ipv4_addr      = "192.0.2.1"
      ipv4_addr_mask = "255.255.255.0"
    }
  }
}
```

When using the `versa-lab1` stack, configure a device's `bdi` map with the same
`ip`, `mask`, and `vrf` names used by its Ethernet interfaces:

```hcl
bdi = {
  "20" = {
    ip   = "192.0.2.1"
    mask = "255.255.255.0"
    vrf  = "PROD"
  }
}
```

Omitting `vrf` in the stack defaults it to `global.vrf_ulay`. Omitting `bdi`
creates no BDI interfaces. Direct feature-module callers use the longer field
names shown in the first example.

The dedicated `iosxe_interface_bdi` resource manages MTU, MAC address, and
security zone. Supplemental `iosxe_yang` resources manage VRF forwarding and
the primary IPv4 address. Supply both IPv4 address and mask, or omit both.
The caller must create the referenced VRF first; the versa-lab1 stack already
orders BDI configuration after its VRF module.

VRF configuration precedes IP configuration. A change to a managed BDI VRF
reapplies the module's configured BDI IPv4 addresses because IOS XE can clear
addresses during VRF assignment. This can briefly interrupt BDI traffic.
Removing these inputs removes their managed VRF/IP configuration.

Description and shutdown are not exposed by this module. Bridge domains and
Ethernet service-instance membership are managed separately through
`iosxe_bridge_domain`.

The YANG paths require support from the target IOS XE image. Terraform schema
validation does not establish device compatibility; review the plan and verify
on the target router before relying on this configuration.

Optional `encapsulation_dot1q_vlan_id` is supported by the feature module and
versa-lab1 stack. It configures `encapsulation dot1Q` on the BDI through YANG.
For a tagged BDI, preserve matching tags through its Ethernet service instance;
leave `rewrite_pop_tags` unset instead of popping the tag before it reaches BDI.
