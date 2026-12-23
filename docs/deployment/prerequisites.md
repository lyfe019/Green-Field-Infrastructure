# Deployment dependencies

The project targets East US 2 and uses two independently initialized Terraform roots. I pinned provider selections through lock files so reviewers can identify the exact version used during initialization.

| Dependency | Purpose |
|---|---|
| Terraform 1.9 or later | The recorded run used 1.9.8. Both roots lock AzureRM 4.81.0 |
| Bash, Git, OpenSSH and Azure CLI | Local checks, operator authentication, inventory and key-based access |
| Subscription permissions | Resource creation and role assignment at the intended scopes |
| Regional capacity | Standard_B1s by default, subject to subscription restrictions and quota |
| Administrator IPv4 /32 and matching SSH key | Trusted source and host authentication |
| Available storage account names | Separate names for business data and the optional state backend |

## Operator reference

```bash
terraform version
az version
git --version
ssh -V
az vm list-skus --location eastus2 --size Standard_B1s --all -o table
```

The VM configuration reads the public key from `$HOME/.ssh/greenfield_lab.pub`. The private key stays with the operator. For a new identity with no existing key pair, the key generation command is `ssh-keygen -t rsa -b 4096 -f $HOME/.ssh/greenfield_lab`.

[Authentication](azure-authentication.md) · [Cost exposure](../operations/cost-management.md)
