# GreenField architecture drawings

Each figure is a standalone vector drawing with searchable text, an accessible title and a description. The figures describe the Terraform configuration as of 23 December 2026. They do not represent an Azure deployment capture.

| View | Read the diagram | Edit the source |
|---|---|---|
| 01 · Resource group, virtual network and service boundaries | [Infrastructure architecture](infrastructure-architecture.svg) | [Draw.io](source/infrastructure-architecture.drawio) |
| 02 · CIDRs, usable addresses and subnet associations | [Network topology](network-topology.svg) | [Draw.io](source/network-topology.drawio) |
| 03 · Inbound allows, priorities and denied examples | [Network security](network-security.svg) | [Draw.io](source/network-security.drawio) |
| 04 · Name resolution, HTTPS and identity | [Private storage access](private-storage-access.svg) | [Draw.io](source/private-storage-access.drawio) |
| 05 · Resource references and explicit dependencies | [Terraform dependencies](terraform-dependencies.svg) | [Draw.io](source/terraform-dependencies.drawio) |

For a printable set, see pages 20–24 of the [practical handbook](../handbook/GreenField-Terraform-Handbook.pdf). See the [source notes](source/README.md) for editing guidance.

Service icons come from the [Microsoft Azure Architecture Center](https://learn.microsoft.com/en-us/azure/architecture/icons/). Microsoft retains rights in its icons. The diagrams use them to identify Azure services.

![Infrastructure architecture](infrastructure-architecture.svg)

![Network topology](network-topology.svg)

![Inbound security policy](network-security.svg)

![Blob storage access](private-storage-access.svg)

![Terraform dependencies](terraform-dependencies.svg)
