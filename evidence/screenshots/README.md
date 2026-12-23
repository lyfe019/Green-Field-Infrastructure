# Azure portal evidence

The five [architecture diagrams](../../diagrams/README.md) describe design intent. The available project records contain no live Azure portal captures. I keep this distinction explicit because a diagram cannot establish which policies Azure currently enforces.

| Test | Evidence that would support the finding |
|---|---|
| T02 | Resource group name, region and tags alongside the matching state address |
| T03–T04 | Four subnet associations and the effective inbound rules for the selected interface |
| T06 | Approved private endpoint and DNS record matching its assigned address |
| T08 | Storage network setting paired with an authorized external test |
| T09 | Reviewed apply summary followed by a no-change plan |

Any published captures must exclude credentials, personal details, sensitive addresses, account identifiers and unrelated resources. [Available evidence](../README.md)
