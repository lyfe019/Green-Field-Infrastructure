# Screenshot evidence register

The supplied material contains no live portal screenshots. Use the following capture list for an authorized deployment. The SVGs document the design and cannot establish deployment.

| Test | Capture | What the reviewer should see |
|---|---|---|
| T02 | Resource Group overview | Group name, region and tags |
| T03 | VNet subnet list | All four CIDRs and associated NSGs |
| T04 | Network security rules | Sources, destinations, priorities and actions. Mask the administrator IP |
| T06 | Blob private endpoint and DNS | Approved connection and DNS record matching the endpoint |
| T08 | Storage networking | Disabled public network access |
| T09 | Terraform terminal | Apply summary and subsequent no-change plan summary |

Crop account identifiers, user details, IPs where sensitive, endpoints for unrelated systems and all credentials before sharing. Do not include a full terminal transcript or state file.
