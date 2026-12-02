## What does this change?

<!-- A short description. Link the issue it fixes, if any. -->

## How was it tested?

<!-- Which system (Windows 10/11, macOS, Linux), which equipment (router/outdoor unit/fibre modem), and what you ran. -->

## Safety and conduct checklist

- [ ] Kebera stays **read-only**: no logins, password handling, settings changes, exploits or traffic capture added
- [ ] No new way to point Kebera at targets other than the user's own equipment and the approved test services
- [ ] The device privacy check stays **offline and file-only**: no network calls, no traffic capture, and the report shows only listed services, never normal browsing
- [ ] New entries in `data/known-domains.csv` have a source, a category and a company
- [ ] No identifiers in code, docs, screenshots or test data (SIM/phone numbers, IMEI/IMSI, serial numbers, MAC addresses, passwords, full public IPs)
- [ ] User-facing text is plain language and neutral (measurements, not blame)
- [ ] PowerShell files stay ASCII-only and work on Windows PowerShell 5.1
- [ ] AI-generated parts (if any) were reviewed and tested by me
- [ ] I have read and agree to the [Code of Conduct](../CODE_OF_CONDUCT.md) and the [Acceptable Use Policy](../ACCEPTABLE_USE.md)

<!-- Only the maintainer merges pull requests. Changes that weaken Kebera's safeguards will be closed. -->
