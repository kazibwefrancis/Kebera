# Is a device sending data? The device privacy check

Smart TVs, cameras, smart plugs and phone apps often "phone home": they contact the
company that made them, advertisers or analytics services. Sometimes you agreed to it
when you set the device up, and sometimes you didn't know. This optional check shows
**which companies each device on your network contacts**, so you can decide what to
switch off.

> **Kebera is not a hacking tool, and this check keeps it that way.** It does not watch
> or capture your network traffic, and it does not try to read what devices send. It
> reads **one log file that you give it** and compares the names in it with a short list.
> It makes no network connections at all.

## What it can and can't tell you

| It **can** tell you | It **can't** tell you |
|---|---|
| Which devices on your network looked up an advertising, analytics, TV viewing-data or device-maker service | What was inside the traffic (almost all of it is encrypted) |
| How many times, and whether it happened at night when a TV is usually off | Whether the data was "unauthorised". Much of it is covered by the terms you accepted |
| Which devices are active at all (and which never show up in the log) | Anything from a device that uses its own DNS server or encrypted DNS |
| What to switch off, in plain steps | Whether a device has malware. Kebera is not antivirus |

The list of services is short (`data/known-domains.csv`) and community-maintained. A
service that isn't on it may still collect data. **Not on the list does not mean safe.**

## Before you start: three rules

1. **Your own network only.** Use it on a network you own or run. Don't use it on a
   neighbour's, a workplace's or anyone else's network. See the
   [Acceptable Use Policy](../ACCEPTABLE_USE.md).
2. **Tell the people who live there.** A DNS log shows which sites everyone's devices
   visit. Tell your household that you are checking, and why.
3. **Keep the log private.** Don't paste it into an AI chat or send it to anyone. Kebera's
   report is safe to share (it lists only the services on the list, never your normal
   browsing), but check it first. Delete the log when you're done.

## How it works

Every time a device wants to reach a website or service, it first looks up its address
by name. That lookup is called a **DNS lookup**. A DNS log is simply a list of those
lookups: *which device asked for which name, and when*. Kebera reads that list.

```text
 TV, camera, phone  ->  lookup "log-config.samsungacr.com"  ->  DNS log  ->  Kebera reads the log file
```

## Step 1: Look at what your router already shows (optional, 5 minutes)

Many routers have a page with a name like **Connected devices**, **Device list**,
**Traffic statistics** or **Data usage**. Sign in to your own router yourself, as you
would to check signal. It can show you:

- Which devices are on your network. **Is there one you don't recognise?**
- How much data each device used. A camera or TV that sent a lot of data overnight is
  worth a closer look.

What the page shows depends on your router. Some models don't show per-device usage.
If yours does, take a note of the names and numbers (leave out MAC addresses).

## Step 2: Get a DNS log

Your router's own DNS lookups are usually not kept. You need something that records
them. Pick **one** of these:

| Option | Effort | What you do |
|---|---|---|
| **A. A DNS service such as NextDNS** | Easiest | Make a free account, point your router's DNS (or one device's DNS) at it, and use the **Logs** page to download the log |
| **B. A DNS filter on a spare computer: AdGuard Home or Pi-hole** | Advanced | Install it, point your router's DNS at it, and use its query log |
| **C. Your router's own DNS or security log** | Depends on the model | If your router has one, export it |

**Option A in more detail.** Create a free account at nextdns.io, then follow its setup
page to use it on your router, or just on one device (for example, a TV's DNS setting).
Let it run for **at least a day, including a night**. In the **Logs** tab, download the
log as a file. Menus change, so if you can't find the download button, look for
"download logs" in the service's help.

> **A note on privacy.** A DNS service sees your lookups. That is a trade-off: you are
> trusting them with what the log contains. Read their privacy page, and delete the logs
> when you're done. Option B keeps everything on your own network.

**Changing DNS is a change to your own settings.** Kebera never does this for you. Write
down the old DNS settings first so you can undo it.

**Option B file locations.** AdGuard Home keeps `data/querylog.json` in its working
folder. Pi-hole keeps `/var/log/pihole/pihole.log` (older versions use
`/var/log/pihole.log`). Copy that file to your computer.

**Make the log cover devices that matter.** A device that isn't using your DNS won't
appear. Some TVs and phones use their own (for example `8.8.8.8` or encrypted DNS).
If a device you expect is missing from the report, that is why.

## Step 3: Run the check

**Try it first with the sample files** (they're made up). On Windows, double-click
`kebera.bat`, choose **4**, and drag `examples/privacy-sample/adguard-querylog.json` into
the window. On Mac or Linux, see "Mac and Linux" below.

**Windows, for your own log:**

1. Double-click `kebera.bat` (see the [Windows steps](../README.md#b-windows-double-click-no-ai-needed)).
2. Type **4** and press **Enter**.
3. **Drag your log file into the black window** and press **Enter**.

Or in PowerShell, in the Kebera folder:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\windows\kebera-privacy.ps1 -LogFile "C:\path\to\your-log.csv"
```

Give devices friendly names (optional):

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\windows\kebera-privacy.ps1 -LogFile .\dns-log.csv -DeviceNames "192.168.1.20=Living room TV,192.168.1.30=Garden camera"
```

Supported log layouts:

| Layout | Where it comes from |
|---|---|
| AdGuard Home `querylog.json` | AdGuard Home |
| dnsmasq / Pi-hole log lines (`query[A] example.com from 192.168.1.5`) | Pi-hole |
| CSV with a header row that has a domain column and a client column | A NextDNS log download, or any export with those columns |

These layouts were written from each tool's documentation and **tested on made-up
sample files** (`examples/privacy-sample/`), not on real logs from every version. If your
file isn't recognised, [open an issue](https://github.com/kazibwefrancis/Kebera/issues/new?template=bug-report.md)
and describe the layout (the column names, not your data).

**Mac and Linux (beta).** Open Terminal in the Kebera folder (see
[Mac or Linux steps](../README.md#d-mac-or-linux-beta)) and run:

```bash
bash scripts/unix/kebera-privacy.sh
```

It asks for the log file. **Drag the file from Finder (or your file manager) into the
Terminal window** and press **Return**. Or give the file straight away:

```bash
bash scripts/unix/kebera-privacy.sh ~/Downloads/dns-log.csv
bash scripts/unix/kebera-privacy.sh ~/Downloads/dns-log.csv --names "192.168.1.20=Living room TV,192.168.1.30=Garden camera"
```

Other options: `--out FOLDER` to save the report elsewhere, `--no-open` to not open the
report folder, `--help`. The report is saved as `privacy-report.md` (open it with
TextEdit on a Mac), in `reports/privacy_<date_time>/`. It needs nothing installed beyond
what macOS and Linux already have, and it has the same rules as the Windows version:
one file in, no network connections.

The Mac/Linux version was tested with GNU awk in strict POSIX mode and on the same
made-up sample files, giving the same results as the Windows version. It has **not**
been tested on a real Mac, so if something doesn't work there,
[tell us](https://github.com/kazibwefrancis/Kebera/issues/new?template=bug-report.md).

## Step 4: Read the report

The report opens in your browser and is saved in `reports/privacy_<date_time>/`
(`privacy-report.html` and `privacy-report.md`).

| Kind | What it means |
|---|---|
| **TV viewing data** | The TV reports what is on its screen (automatic content recognition, ACR) |
| **Advertising** | Ad networks, often used to personalise ads |
| **Analytics or crash reporting** | Apps reporting how they are used, or when they crash |
| **Maker's usage reporting** | The device maker collecting usage and diagnostics |
| **Maker's cloud service** | The service the device needs for remote viewing, apps and updates. Usually normal, and shown only so you know |

Look at:

- **Worth noticing.** A TV that contacted listed services between midnight and 6 am may
  be reporting while it is "off" (standby).
- **Cameras.** Contact with the camera maker's cloud is normal if you use remote
  viewing. Contact with advertising or analytics services is not something a camera needs.
- **Devices you don't recognise** in the table.

## Step 5: What you can do

Cheapest and safest first:

1. **Turn it off on the device.** On a TV, look in settings for *viewing information*,
   *automatic content recognition (ACR)*, *interest-based ads*, *personalised
   advertising* or *smart services*. Names differ by brand and model.
2. **Cameras: switch off what you don't use.** If you don't need remote viewing, turn off
   cloud or remote access in the camera's app. Change the camera's own password from
   the default, check who the camera is shared with, and update its firmware.
3. **Use a guest Wi-Fi network for smart devices.** TVs, cameras and plugs still get
   internet, but can't see your laptops and phones.
4. **Phones:** use the phone's privacy settings to limit ad tracking and delete the
   advertising ID.
5. **Block services for the whole network** with a DNS filter (AdGuard Home, Pi-hole,
   NextDNS). Block **one at a time**: some apps stop working when a service they expect
   is blocked, and you'll want to know which one caused it.
6. **Still unsure about a device?** Check the maker's privacy page, update the
   firmware and change its passwords. As a last resort, factory-reset it and set it up
   again, declining optional data sharing.

Then run the check again a day later to see what changed.

## What Kebera will not do

These stay out of Kebera on purpose (see the
[Acceptable Use Policy](../ACCEPTABLE_USE.md)):

- Capture, sniff or intercept network traffic, or redirect other devices' traffic through
  your computer.
- Check a network or device that isn't yours.
- Read the contents of what devices send.
- Collect or send your log anywhere. The check works offline.

Capturing traffic with other tools is a different activity with its own legal and privacy
rules, and it wouldn't show you much anyway, because nearly everything is encrypted.

## Help improve the list

The list of services (`data/known-domains.csv`) is short, and engineers who know what
different devices contact can make it much better. To suggest an addition, open an
issue with the **domain**, the **device or company**, a **category** and a **link to where
you found it** (a vendor page, a published study or a reputable article). Don't include
anything from your own log other than the domain.
