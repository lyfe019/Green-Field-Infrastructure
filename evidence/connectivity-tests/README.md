# Connectivity evidence | Acceptance criteria

The available test records cover Terraform expressions. The following checks require Azure access. I paired each security claim with a control that helps rule out an unrelated failure.

| Claim | Required observation | Misleading result to exclude |
|---|---|---|
| T05 · Restricted SSH | Key login succeeds from the trusted source and the untrusted network cannot establish TCP 22 | Reaching SSH and failing authentication |
| T06 · Private DNS | The VM receives the endpoint address from Terraform | Any private address without an exact match |
| T07 · Authorized read and write | A uniquely named Blob object returns identical bytes after download | A successful HTTPS handshake alone |
| T08 · Public access denied | Same authorized identity can read privately but fails from a public route with public access disabled | An identity without permission on either path |
| T11 · Database isolation | The same listening service accepts the application client and rejects the web client | A database listener that is unavailable to everyone |

[Detailed test plan](../../docs/testing/test-plan.md) · [Results](../../docs/testing/verification-results.md)
