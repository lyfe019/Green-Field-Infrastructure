# Cost and capacity decisions

I kept the first implementation to one diagnostic VM. The web, application and database tiers reserve address space without adding idle workload servers. No measured bill or savings estimate is available.

| Cost driver | Design decision | Review trigger |
|---|---|---|
| VM runtime | Standard_B1s is the default size | Sustained CPU pressure, low credits or insufficient regional capacity |
| OS disk and public IP | Dedicated resources for the management VM | Long idle periods or transition to private administration |
| Private endpoint and DNS | One Blob endpoint and linked private zone | Additional services, network boundaries or material data transfer |
| Storage | Standard LRS with versioning and short deletion retention | Growing retained versions, recovery objectives or regional resilience needs |

I would establish a subscription budget before deployment and review actual charges by resource group. Alerts require an operator response. Deallocation reduces VM runtime charges while disks, addresses and network services can still incur costs.

## Operator reference

```bash
az vm deallocate -g rg-greenfield-prod -n vm-greenfield-mgmt
```

Restoring management access requires a separate start operation.

```bash
az vm start -g rg-greenfield-prod -n vm-greenfield-mgmt
```

[Retirement and data protection](../deployment/teardown-guide.md)
