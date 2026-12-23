# Evidence register

The [verification results](../docs/testing/verification-results.md) summarize what was actually checked. Local checks have no Azure dependency.

- [Offline Terraform test log](local/2026-12-23-offline.txt)
- [Configuration review](local/2026-12-23-configuration.txt)
- [Provider initialization and validation status](local/2026-12-23-provider.txt)
- [Deployment history](deployment/README.md)
- [Connectivity procedures](connectivity-tests/README.md)
- [Screenshot register](screenshots/README.md)

Keep raw Azure output private. Before publishing, remove subscription and tenant IDs, email addresses, sensitive IPs, tokens and identifiers. Do not commit state, credentials, SSH keys or saved plans.
