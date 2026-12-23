# Architecture source files

I maintain a diagrams.net source alongside each published SVG. Each file contains a 1440 × 900 page with individual labels, shapes and connectors. The embedded Azure icons keep the diagrams portable.

| Editable source | What changes would affect this view? |
|---|---|
| [Infrastructure](infrastructure-architecture.drawio) | Resource ownership, administrative entry or service placement |
| [Topology](network-topology.drawio) | CIDR assignments, network interfaces or NSG associations |
| [Security](network-security.drawio) | Rule source, destination, protocol, port or priority |
| [Storage](private-storage-access.drawio) | DNS, private endpoint or role scope |
| [Dependencies](terraform-dependencies.drawio) | Resource references, collection sizes or explicit dependencies |

The [published diagrams](../README.md) use the same base names. Full-page SVG exports preserve the background and embedded icons. Titles and descriptions carry the meaning of each diagram into accessible views.
