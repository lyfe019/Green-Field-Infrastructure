# GreenField | Architecture in five views

I use these drawings to explain different aspects of the same Terraform configuration. The first establishes service boundaries. The next three show how network placement, ingress rules and identity shape a request. The final drawing shows which resources Terraform must create first.

| View | Read the diagram | Edit the source |
|---|---|---|
| 01 · Resource group, virtual network and service boundaries | [Infrastructure architecture](infrastructure-architecture.svg) | [Draw.io](source/infrastructure-architecture.drawio) |
| 02 · CIDRs, usable addresses and subnet associations | [Network topology](network-topology.svg) | [Draw.io](source/network-topology.drawio) |
| 03 · Inbound allows, priorities and denied examples | [Network security](network-security.svg) | [Draw.io](source/network-security.drawio) |
| 04 · Name resolution, HTTPS and identity | [Private storage access](private-storage-access.svg) | [Draw.io](source/private-storage-access.drawio) |
| 05 · Resource references and explicit dependencies | [Terraform dependencies](terraform-dependencies.svg) | [Draw.io](source/terraform-dependencies.drawio) |

Pages 2–6 of the [engineering case study](../handbook/GreenField-Azure-Infrastructure-Case-Study.pdf) pair each drawing with a design decision. [Source files](source/README.md)

Service icons come from the [Microsoft Azure Architecture Center](https://learn.microsoft.com/en-us/azure/architecture/icons/). Microsoft retains rights in its icons. The diagrams use them to identify Azure services.

![Infrastructure architecture](infrastructure-architecture.svg)

![Network topology](network-topology.svg)

![Inbound security policy](network-security.svg)

![Blob storage access](private-storage-access.svg)

![Terraform dependencies](terraform-dependencies.svg)
