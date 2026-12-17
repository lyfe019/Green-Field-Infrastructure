# Troubleshooting
| Symptom | Action |
|---|---|
| Subscription missing | Export ARM_SUBSCRIPTION_ID after az login |
| Authorization failure | Check role assignment permissions and propagation |
| Storage name unavailable | Choose a unique name before apply |
| VM SKU unavailable | Check region restrictions and select a permitted size |
| SSH timeout | Check public IP, /32, NSG and VM state |
| Public DNS result | Check private zone group and VNet link |
| Blob 403 | Check identity RBAC, endpoint and network settings |
| Unexpected plan | Stop; inspect state and configuration |
| State lock | Confirm no active operation before considering unlock |

Do not bypass security controls to hide a failing test.
