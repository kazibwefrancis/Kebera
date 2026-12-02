# Changelog

## Unreleased

- **Device privacy check on Mac and Linux (beta):** `scripts/unix/kebera-privacy.sh`
  (analysis in `kebera-privacy.awk`, plain POSIX awk, nothing to install). Same rules
  and the same results as the Windows version on the sample logs: one file in, no
  network connections, only listed services in the report. Tested with GNU awk in
  strict POSIX mode; not yet on a real Mac.

- **Device privacy check (optional).** Shows which advertising, analytics, TV
  viewing-data and device-maker services each device on your own network contacts.
  `scripts/windows/kebera-privacy.ps1` (also `kebera.bat` option 4) reads one DNS log
  file you provide (AdGuard Home, Pi-hole/dnsmasq or a CSV such as a NextDNS download),
  makes no network connections, and writes a report that lists only services on
  `data/known-domains.csv`, never normal browsing. New guide
  `docs/devices-phoning-home.md`, made-up sample logs in `examples/privacy-sample/`,
  a section in the free chat guide, and website and README sections.
- Policy: the Acceptable Use Policy, Disclaimer, Privacy notice, agent rules and
  contributing rules now cover the privacy check. Monitoring people without their
  knowledge, and any traffic capture or interception, stay out of Kebera.

- Detailed Windows steps in the README and on the website: download, extract,
  the folder inside a folder, where `kebera.bat` sits, Windows security prompts,
  and where reports are saved.
- `kebera.bat` explains what to do when it's opened from inside the ZIP, and
  shows where the reports were saved when it finishes.
- Detailed Mac and Linux steps in the README and on the website: downloading and
  unzipping, opening Terminal, a one-line command with a copy button, helper tools
  for each Linux family, and where reports are saved.
- `kebera.sh` opens the report folder when it finishes (Finder on macOS, the file
  manager on Linux desktops). New `--no-open` option.

## 0.1.0 (2026-11-21)

First release.

- Windows check-up (`kebera.ps1`): connection, Wi-Fi and neighbourhood scan
  (with fresh scan), route, equipment identification (ZTE and Huawei status
  interfaces, page fingerprints for other makes), simultaneous multi-link
  stability test, DNS comparison, CGNAT detection, optional speed test,
  mobile-signal grading, plain-language verdict.
- Reports: HTML, Markdown, JSON and a ready-to-send provider message, with
  identifiers removed.
- Long logger (`kebera-log.ps1`) and analyser (`kebera-analyze-log.ps1`):
  outages, where each failure happened, hour-by-hour view.
- Double-click launcher (`kebera.bat`).
- macOS/Linux check-up (`kebera.sh`, beta).
- `AGENTS.md` playbook for AI coding agents.
- Guides: interpreting results, connection types, interference and jamming,
  ZTE/Huawei/fibre/other devices, working with providers, message templates.
