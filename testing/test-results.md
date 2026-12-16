# Security Validation Results

| Test ID | Test | Expected | Result |
|---|---|---|---|
| SEC-001 | Bastion to Linux — SSH | Allow | Pass |
| SEC-002 | Bastion to Windows — RDP | Allow | Fail |
| SEC-003 | Linux to Windows — RDP | Deny | Pending |
| SEC-004 | Windows to Linux — SSH | Deny | Pending |
| SEC-005 | Network Watcher — Bastion traffic | Allow | Pass |
| SEC-006 | Network Watcher — Cross-subnet traffic | Deny | Fail |
| SEC-007 | Linux has no public IP | Verified | Pass |
| SEC-008 | Windows has no public IP | Verified | Pass |
