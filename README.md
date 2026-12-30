# Introduction
This project uses Terraform to manage Cisco IOS XE router configuration as code.
It provides reusable modules for interfaces, routing, and system settings, along
with a lab deployment that applies those modules across multiple routers.

In `build/versa-lab1`, you declare the router inventory and per-device settings
in `terraform.tfvars`. Use `terraform plan` to preview changes and
`terraform apply` to configure hostnames, local users, interfaces, VRFs, and
optional static routes over NETCONF. By default, a successful apply saves the
running configuration to startup configuration on each router.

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

## Configuration save

By default, every normal `terraform apply` saves running configuration to startup
configuration on all inventory routers after the complete stack finishes.
`terraform_data.save_config` triggers the save action on each apply, so plans
always show a save-trigger replacement even if router settings are unchanged.
This also saves configuration restored by drift correction after a reboot.
The trigger's replacement does not delete router configuration.

To skip saving, add this to your ignored `terraform.tfvars`:

```hcl
save_config = false
```

Or disable it for one apply:

```sh
terraform apply -var='save_config=false'
```

Manual saving remains available, including when automatic saving is disabled:

```sh
terraform apply -invoke='action.iosxe_save_config.wr_mem["d1"]'
```

Replace `d1` with the router inventory key. Manual invocation only saves current
running configuration; apply desired changes first. Saving persists all running
configuration, including changes made outside Terraform. Apply failures can leave
partial running configuration; automatic saves wait for successful stack completion.

## Deployment layout

```text
.
├── build/
│   ├── sample1/          # Legacy Terraform root
│   ├── sample2/          # Legacy Terraform root
│   ├── versa-lab1/       # Terraform root for lab 1
│   └── versa-lab2/       # Terraform root for lab 2
├── stacks/
│   └── versa-lab1/       # Shared child module for both Versa labs
├── modules/
│   ├── context/          # Organization-specific configuration
│   │   ├── org/          # Context used by the legacy samples
│   │   └── org2/         # Reserved context for the Versa labs
│   └── features/         # Reusable IOS XE feature modules
└── scripts/              # Regression checks and module validation
```

Both `build/versa-lab1` and `build/versa-lab2` call `stacks/versa-lab1` as
`module.stack` from their respective `main.tf` files. Run `terraform init`,
`terraform plan`, and `terraform apply` from the build directory for the lab
you want to manage. Each root has its own Terraform state, configures the
IOS XE provider with its router inventory, and controls when the running
configuration is saved.

The root passes its global settings, router inventory, and local user
configuration to the stack. The stack uses those inputs to call individual
modules under `modules/features/` for system settings, interfaces, VRFs, and
routes. For example, to add an interface to one router, edit that router's
entry in the lab's `terraform.tfvars`. The shared stack passes the interface
settings to the corresponding feature module. A change to the shared stack
can affect both labs when each root is planned and applied. The legacy
sample roots call feature modules directly.

For a new lab checkout, copy the root's `terraform.tfvars.example` to
`terraform.tfvars` and replace the example user secret hash. Supply provider
credentials through `TF_VAR_iosxe_username` and `TF_VAR_iosxe_password`.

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
