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

Set the provider host to an IP address or hostname, without an HTTP/HTTPS scheme:

```hcl
provider "iosxe" {
  host = "172.16.1.115"
  # Supply the configured account credentials separately.
}
```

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
terraform init --upgrade
terraform validate
terraform plan
```

See [feature modules and the 1.2.0 migration notes](modules/features/README.md)
for changed inputs, consolidated logging/SNMP resources, and offline validation.

# Build and Test
TODO: Describe and show how to build your code and run the tests.

# Contribute
TODO: Explain how other users and developers can contribute to make your code better.

If you want to learn more about creating good readme files then refer the following [guidelines](https://docs.microsoft.com/en-us/azure/devops/repos/git/create-a-readme?view=azure-devops). You can also seek inspiration from the below readme files:
- [ASP.NET Core](https://github.com/aspnet/Home)
- [Visual Studio Code](https://github.com/Microsoft/vscode)
- [Chakra Core](https://github.com/Microsoft/ChakraCore)
