# IOS XE feature modules — provider 1.2.0

All 41 feature modules require `CiscoDevNet/iosxe >= 1.2.0` and Terraform
`>= 1.17.2`, matching the runtime selected and validated for this lab. This migration was checked against the installed 1.2.0 provider schema;
it has not been applied to routers as part of this change.

Provider 1.2.0 uses NETCONF over SSH. Configure `host` without an `https://`
prefix, enable `netconf-yang`, and allow TCP 830. Older sample roots still use
legacy provider settings and constraints; they must be migrated before reuse.
See the [provider release](https://github.com/CiscoDevNet/terraform-provider-iosxe/releases/tag/v1.2.0)
and the workspace [router prerequisites](../../README.md#router-prerequisites).

## Input and resource changes

| Module | Change |
| --- | --- |
| Every feature | Provider >= 1.2.0 constraint; optional null maps create no resource instances. |
| `crypto/ipsec_profile` | Uses `set_ikev2_profile` instead of the removed long attribute name. |
| `routing/bgp/bgp_neig`, `routing/bgp/addrf_ipv4u_vrf_neig` | Existing `update_source_loopback` input now accepts a number and maps to `update_source_interface_loopback`. |
| BGP unicast neighbors | `soft_reconfiguration` is now passed through, including the VRF module; VRF `advertisement_interval` is also passed through. |
| `routing/static_rt_vrf` | Resource becomes `iosxe_static_routes_vrf`. |
| Both static-route modules | Use next-hop `distance` instead of `metric`. The former input was silently discarded by the new provider schema. |
| `list/rmap` | Use `descriptions = [{ description = "comment" }]` instead of `description = "comment"` within each entry. |
| `interface/tun` | Adds native `tunnel_vrf` and wires the existing `ipv6_address_autoconfig_default` input. |
| `interface/vlan` | Removes unused `encapsulation_dot1q_vlan_id`; the VLAN interface resource has no corresponding attribute. |
| `system/ntp/ntp` | Existing `trap_source_*` module inputs map to provider `source_*` attributes. Input names remain compatible. |
| Logging host builders | Port numbers are required within each declared transport-port entry. |
| SNMP users | Authentication password is required; the unused per-user `delete_mode` input is removed. |

## Logging and SNMP consolidation

The provider removed the individual logging-host and SNMP group/user resources.
The existing helper directories remain available as **input builders only**:
they perform no device operations. Pass their list outputs to one parent owner
per device. Do not replace each removed resource with another copy of the parent
resource: that would give multiple resources ownership of the same container.

Logging host helpers keep their `hosts` map inputs and expose a `hosts` list:

```hcl
module "logging_host" {
  source = "../../modules/features/system/logging/ipv4_host"
  hosts = {
    collector = {
      ipv4_host           = "192.0.2.10"
      transport_udp_ports = [{ port_number = 514 }]
    }
  }
}

module "logging" {
  source               = "../../modules/features/system/logging/logging"
  ipv4_hosts_transport = module.logging_host.hosts
  # ipv4_vrf_hosts_transport = module.logging_host_vrf.hosts
}
```

SNMP helpers keep `grps` and `usrs` map inputs and expose `groups` and `users`:

```hcl
module "snmp_srv" {
  source = "../../modules/features/system/snmp/snmp_srv"
  groups = module.snmp_grp.groups
  users  = module.snmp_usr.users
  # Keep contexts, views, and other SNMP settings in this same owner.
}
```

Alternatively, pass typed lists directly to the parent modules and omit the
builders. When builders are used, their outputs establish dependencies. Remove
any old helper dependency on the parent module to avoid a dependency cycle.

## Existing state and safe migration

This is a breaking migration from 0.5.x resource schemas. Back up state privately
and retain the old configuration and lockfile before upgrading. Existing sample
roots pinned to 0.5.6 cannot consume these updated modules without changing their
provider configuration and constraints.

The removed logging/SNMP resources and the renamed VRF static-route resource
require an explicit state migration. A normal apply may propose deletion of old
addresses and creation of their replacements. Do not apply that plan blindly.
Inventory the existing remote settings and state addresses, establish the single
parent owner's complete desired configuration, and check the new resource's
version-specific import contract before removing old ownership and importing
replacement resources. A `moved` block or `state mv` alone does not prove that
cross-type schemas and IDs are compatible. No state or router migration is
performed by these module edits.

Moving logging hosts or SNMP users/groups into a parent can broaden that
resource's deletion scope. Review parent deletion behavior, nested lists, and
unmanaged configuration before applying or destroying. Ensure that all hosts,
groups, and users you intend to manage are included under the single owner.

The native tunnel VRF field can replace the samples' `iosxe_cli` workaround.
Removing that CLI resource alone does not undo its previous router commands;
review the live tunnel configuration during migration.

## Offline validation

Initialize the current lab root with provider 1.2.0, then run from the workspace:

```sh
python3 scripts/validate_features.py
terraform -chdir=build/versa-lab1 validate
terraform fmt -check -recursive modules/features
git diff --check
```

The script validates temporary copies of each module against the initialized
root's provider cache and lockfile. It does not initialize providers, plan, apply,
read routers, or change state. Validation checks schema compatibility; actual
routing behavior, device YANG support, imports, and readback still need a reviewed
plan and live verification on the intended router.

## Multiple devices

Every resource-owning feature module now accepts `device`, the name from the
provider's `devices` list. It defaults to null for existing single-host callers.
The four input-builder modules do not take a device because they perform no writes.

The lab reads its inventory directly from `var.devices`, supplied by tfvars.
Each inventory entry in `build/versa-lab1/terraform.tfvars` needs a `host`, `hostname`, and
an `interfaces` map keyed by interface name. Its map key (currently `d1`) is the stable provider
device name and module instance key; the hostname may differ. Add another complete
entry such as `d2` with its actual management address and interface addresses.

```hcl
provider "iosxe" {
  devices = [for name, router in var.devices : {
    name = name
    host = router.host
  }]
  # Existing credentials apply to every device in this provider.
}

module "system" {
  # Inside stacks/versa-lab1:
  for_each = var.context.device
  source   = "../../modules/features/system/system"
  device   = each.key
  hostname = each.value.hostname
}
```

Interface, user, CDP, service, and VRF modules follow the same pattern. The lab
currently applies the same local-user and VRF settings to every inventory device.
The root automatically saves each device after the stack finishes, unless
`save_config = false`. The save action can also be invoked manually. All routers in one provider use the same credentials; use separate
provider configurations for routers requiring different credentials.

`build/versa-lab1/stack-moves.tf` maps the existing per-device feature modules
into `module.stack`. Keep inventory keys bound to the same physical routers and
inspect the plan before applying. Older singleton addresses and legacy save
resources require a separate migration; these blocks cover the current per-device
layout only. The root save action keeps its existing invocation address and runs automatically
after normal applies unless `save_config = false`.

A synthetic two-router plan can be checked without router connections:

```sh
terraform -chdir=build/versa-lab1 test
```

The Terraform test uses a mock provider and synthetic input variables, exercising
the stack directly from tfvars-shaped inputs, including stack-owned default interface VRFs.
For deeper checks of the actual child-resource arguments in that mock plan, run:

```sh
python3 scripts/test_versa_lab1.py
```

The ten checks cover the required resource instances, device selection for every
resource, hostnames, interface names/descriptions/IPs/masks/VRFs/shutdown flags,
VRF configuration, local-user name/privilege/encryption type, and the absence of
legacy automatic-save resources. Synthetic routers deliberately have different
addresses, descriptions, and one subnet mask to catch copied values. The tests
keep verbose plan data in memory and do not print credential values. They do not
verify live device behavior or execute the save action.

## Save only when requested

The current lab uses an `iosxe_save_config` action, with no automatic trigger.
Provider auto-commit remains at its default (`true`): normal applies update running
configuration. To persist a router's running configuration after reviewing and
applying changes, invoke its save action explicitly from `build/versa-lab1`:

```sh
terraform apply
terraform plan -invoke='action.iosxe_save_config.wr_mem["d1"]'
terraform apply -invoke='action.iosxe_save_config.wr_mem["d1"]'
```

The invoke operation runs only the selected action; it does not apply pending
configuration edits. Substitute another inventory key to save that router. Omit
the invocation when you do not want to save. The action saves the router's entire
running configuration, including changes made outside Terraform.

`iosxe_commit` is for candidate-to-running commits and can additionally save startup
configuration. It is unnecessary for this lab's automatic commit mode.
