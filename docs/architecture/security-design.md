# Security design
| Source | Destination | TCP port |
|---|---|---|
| Internet | Web | 80,443 |
| Web | App | 8080 |
| App | DB | 5432 |
| Trusted administrator /32 | Management | 22 |
| Management | Web/App/DB | 22 |
| Management VM | Blob endpoint | 443 |
Custom inbound deny rules override default VNet allow rules. NSGs are stateful. Outbound rules are not comprehensively restricted. Private endpoint network policy enforcement is not enabled in this lab; storage authorization remains required. The VM has a public IP for low-cost lab administration; production should consider Bastion/VPN. No password SSH. Never open SSH to all sources.
<!-- ![Security flows](../../diagrams/network-security.svg) -->
