# Practical handbook

[GreenField Terraform handbook · 24 pages](GreenField-Terraform-Handbook.pdf)

Chapters 1–10 build the lab incrementally. Pages 20–24 contain the five architecture drawings. The handbook uses a CLI-managed state store as one choice. The [bootstrap module](../bootstrap/remote-state/README.md) provides the Terraform-managed approach. Choose one.

When deploying the repository, follow the [deployment guide](../docs/deployment/deployment-guide.md). The files already contain the complete configuration. The repository keeps the two local maps together in locals.tf and makes the private storage setting configurable. Both paths start with storage public network access disabled.
