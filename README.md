# Introduction
TODO: Give a short introduction of your project. Let this section explain the objectives or the motivation behind this project.

# Getting Started
TODO: Guide users through getting your code up and running on their own system. In this section you can talk about:
1.	Installation process
2.	Software dependencies
3.	Latest releases
4.	API references

## Router prerequisites

The provider installed for `build/versa-lab1` (CiscoDevNet/iosxe 1.2.0) uses
NETCONF over SSH on TCP port 830. **HTTP/HTTPS and RESTCONF are not required
for this lab provider connection.** Enable NETCONF on the router using console
or an existing SSH session:

```text
configure terminal
 netconf-yang
end
copy running-config startup-config
```

SSH must be configured on the router, and its management address must be reachable
from the Terraform host on TCP port 830. Use an account with the necessary
privileges (privilege 15 for this lab); if AAA is enabled, ensure it permits the
account's NETCONF access.

For a single device, set the provider host to an IP address or hostname, without
an HTTP/HTTPS scheme:

```hcl
provider "iosxe" {
  host = "172.16.1.115"
  # Supply the configured account credentials separately.
}
```

The current `versa-lab1` root instead builds the provider `devices` list from
`build/versa-lab1/terraform.tfvars`. Each entry has a management `host` and its own interface
settings. See [multiple-device setup](modules/features/README.md#multiple-devices)
for adding routers and the state-address migration.

### Older RESTCONF samples only

The following commands apply only to older samples that use the RESTCONF provider
configuration with `url`, not the current `versa-lab1` connection. Those require
RESTCONF and the HTTPS server on TCP port 443:

```text
configure terminal
 ip http authentication local
 ip http secure-server
 restconf
end
copy running-config startup-config
```

Enabling HTTPS alone does not enable NETCONF. Match the prerequisites to the
provider version and connection settings used by the Terraform root.

### Run the current lab

Run from the lab directory:

```sh
cd build/versa-lab1
cp terraform.tfvars.example terraform.tfvars  # First setup only; edit lab values.
export TF_VAR_iosxe_username="admin"
export TF_VAR_iosxe_password="your-router-password"
terraform init
terraform validate
terraform plan
```

See [feature modules and the 1.2.0 migration notes](modules/features/README.md)
for changed inputs, consolidated logging/SNMP resources, and offline validation.

# Build and Test

After initializing `build/versa-lab1`, run the mock-provider regression checks:

```sh
python3 scripts/test_versa_lab1.py
```

These check the actual planned resource arguments for two synthetic routers,
including device targets, hostnames, interfaces, and VRFs. No router connections
or configuration changes are made. For schema validation of every feature module:

```sh
python3 scripts/validate_features.py
```

# Contribute
TODO: Explain how other users and developers can contribute to make your code better.

If you want to learn more about creating good readme files then refer the following [guidelines](https://docs.microsoft.com/en-us/azure/devops/repos/git/create-a-readme?view=azure-devops). You can also seek inspiration from the below readme files:
- [ASP.NET Core](https://github.com/aspnet/Home)
- [Visual Studio Code](https://github.com/Microsoft/vscode)
- [Chakra Core](https://github.com/Microsoft/ChakraCore)

## Optional configuration save

Normal lab applies update running configuration. Save to startup configuration
only when ready by explicitly invoking the action from `build/versa-lab1`:

```sh
terraform apply -invoke='action.iosxe_save_config.wr_mem["d1"]'
```

Replace `d1` with the inventory key of the router to save. This invocation runs
only the save action, so apply desired configuration changes first. Skip the
invocation to leave startup configuration unchanged.

## Deployment layout

`build/versa-lab1` is the Terraform root and owns provider configuration, state,
and lab input values. Its ignored `terraform.tfvars` holds inventory, VRF names,
and user configuration; copy the checked-in example for a new checkout and
replace the example user secret hash. Supply provider credentials through
`TF_VAR_iosxe_username` and `TF_VAR_iosxe_password`.

`modules/context/org2` supplies static settings such as management and interface IP
addresses from typed inputs, without deriving configuration or applying defaults.
`stacks/versa-lab1` composes the feature modules and defaults omitted
interface VRFs to the organization's underlay VRF.
The optional save action stays in the root, preserving its invocation address.
The older sample roots use `modules/context/org` with their original context.

Existing per-device resources are mapped into `module.stack` by
`build/versa-lab1/stack-moves.tf`. Keep the existing state and device keys, run
`terraform init`, and inspect `terraform plan` before applying. The refactor
should only move addresses; stop if the plan proposes unexpected changes.
These moves cover the current per-device layout, not older singleton layouts.

Organization contexts live under `modules/context/<name>`. The original sample
context is `org`; `versa-lab1` uses `org2`. Add future contexts alongside them.

Each device has an `interfaces` map keyed by names such as `GigabitEthernet1`.
Only listed interfaces are managed, so routers can have different interface counts.
Each entry supplies `des`, `ip`, and `mask`, with optional `vrf` (the stack defaults
it to the underlay VRF). Existing interface names retain their resource addresses.
Removing a previously managed entry plans destruction of its Terraform resource;
review the resulting router configuration changes before applying.

### Optional static routes

Each device can omit `static_routes` and `static_routes_vrf`, set either to
`null` or `{}`, or supply multiple entries. Add these settings inside a device
in `terraform.tfvars`:

```hcl
static_routes = {
  default = {
    prefix = "0.0.0.0"
    mask = "0.0.0.0"
    next_hop = "192.0.2.254"
  }
  remote = {
    prefix = "198.51.100.0"
    mask = "255.255.255.0"
    next_hop = "192.0.2.253"
    distance = 10
  }
}

static_routes_vrf = {
  underlay = {
    vrf = "ULAY"
    routes = [
      {
        prefix = "0.0.0.0"
        mask = "0.0.0.0"
        next_hop = "10.254.253.254"
      }
    ]
  }
}
```

Replace example next hops with reachable addresses for that router. Global
routes use the default routing table; `static_routes_vrf` selects a VRF explicitly.
The stack creates the underlay VRF; other referenced VRFs must already exist.
Each route uses a single `next_hop` with optional `global`, `distance`, `name`,
`permanent`, and `tag` attributes. Group all routes for one VRF in one map entry.
Removing previously managed routes, including setting their map to null, plans
removal of their managed router configuration.
