<p align="center">
  <img src="docs/images/banner.svg" alt="Kebera: find out where your internet problem really is" width="100%">
</p>

<p align="center">
  <b>Kebera</b> (Luganda: <i>examine, inspect</i>) is a free, open-source check-up for your home internet.<br>
  It tells you <b>where</b> the problem really is (your device, your Wi-Fi, your router, your outdoor unit or fibre modem, or your internet provider) and gives you a report and a ready-to-send message for your provider.
</p>

<p align="center">
  <a href="LICENSE"><img alt="MIT licence" src="https://img.shields.io/badge/licence-MIT-green"></a>
  <img alt="Windows 10 and 11" src="https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6">
  <img alt="macOS and Linux beta" src="https://img.shields.io/badge/macOS%20%7C%20Linux-beta-lightgrey">
  <img alt="Works with free AI chats" src="https://img.shields.io/badge/works%20with-free%20AI%20chats-8A2BE2">
  <img alt="Read-only" src="https://img.shields.io/badge/read--only-no%20settings%20changed-blue">
</p>

<p align="center">
  🌐 <b>Website:</b> <a href="https://kebera-production.up.railway.app/">kebera-production.up.railway.app</a> &nbsp;·&nbsp;
  📞 <a href="docs/provider-contacts.md">Provider contacts (East Africa)</a>
</p>

> [!IMPORTANT]
> **Kebera is not a hacking tool.** Use it only on **your own** internet connection
> (or one you have permission to check). You may sign in to **your own** router,
> outdoor unit or provider pages to read their status. Using Kebera on anyone else's
> network or device is not allowed. **Misuse or perversion of Kebera is not tolerated.**
> Read the [acceptable use policy](ACCEPTABLE_USE.md).

---

## Contents

1. [What is Kebera?](#1-what-is-kebera)
2. [What problems does it help with?](#2-what-problems-does-it-help-with)
3. [How it works (in one picture)](#3-how-it-works-in-one-picture)
4. [Before you start](#4-before-you-start)
5. [Choose your way to use Kebera](#5-choose-your-way-to-use-kebera)
   - [A. Free AI chat (ChatGPT, Claude, Gemini, DeepSeek…)](#a-free-ai-chat-chatgpt-claude-gemini-deepseek)
   - [B. Windows: double-click, no AI needed](#b-windows-double-click-no-ai-needed)
   - [C. AI coding agent (does most of the work)](#c-ai-coding-agent-does-most-of-the-work)
   - [D. Mac or Linux (beta)](#d-mac-or-linux-beta)
   - [E. By hand, no AI and no download](#e-by-hand-no-ai-and-no-download)
6. [Catching problems that come and go (the long log)](#6-catching-problems-that-come-and-go-the-long-log)
7. [Understanding your report](#7-understanding-your-report)
8. [Looking inside your router and outdoor unit (safely)](#8-looking-inside-your-router-and-outdoor-unit-safely)
9. [What to do next](#9-what-to-do-next)
   - [Optional: is a device sending data? (the device privacy check)](#optional-is-a-device-sending-data)
10. [Privacy and safety](#10-privacy-and-safety)
11. [Troubleshooting](#11-troubleshooting)
12. [Frequently asked questions](#12-frequently-asked-questions)
13. [A real example](#13-a-real-example)
14. [What's in this repository](#14-whats-in-this-repository)
15. [🙌 Help wanted: a note from the maintainer](#-help-wanted-a-note-from-the-maintainer)
16. [Contributing, licence and disclaimer](#15-contributing-licence-and-disclaimer)

---

## 1. What is Kebera?

"Restart your router." "Switch it off and on again." "We'll call you back."

When your home internet is slow or keeps dropping, it's hard to prove **where** the
problem is, so the conversation with your provider goes in circles. Kebera fixes that.
It tests every part of your connection and tells you, in plain language, something like:

> **The main problem is on your internet provider's side.** Your devices, Wi-Fi and
> router stayed healthy while the connection beyond them dropped or lagged.

You also get:

- **The evidence**: simple tables with the numbers behind the verdict.
- **What you can fix yourself**, cheapest first, often free and quick.
- **A ready-to-send message** for your provider (WhatsApp or email), already filled in.

**What does it work with?** Any home internet:

- 5G or 4G home broadband with an **outdoor unit plus indoor router**
- An **indoor unit only**: a 4G/5G router with a SIM inside, no outdoor box
- **Pocket routers and MiFis**
- **Fibre** (it checks the fibre modem's light level)
- **Any Wi-Fi router** (TP-Link, Tenda, Huawei, Netgear and others)
- **Rooftop antennas** from local ISPs, and **Starlink**

It was built in Uganda (Airtel, MTN and others) but works anywhere. **No paid AI
needed.**

**Who is it for?**

| If you're… | Kebera helps you… |
|---|---|
| **Tech-savvy** | Break the problem down and diagnose it yourself: every link measured at once, signal quality, interference checks, long logs and equipment event logs. Then fix what's yours. |
| **Not tech-savvy** | Get a **clear report** your provider can't brush off, when all you hear is "restart your router", "switch it off and on" and "we'll call you back". Plus a ready message and step-by-step escalation. |

> 🧰 **Kebera doesn't replace a technician.** Some faults need hands on equipment: a
> damaged roof cable, a failing outdoor unit, a fibre fault or a problem at the tower.
> Kebera tells you **which part is failing**, so you know when to ask for a technician
> and exactly what to tell them.

**What does it cost?** Nothing. Kebera is free and open source. The optional speed
test uses about 30 MB of data.

---

## 2. What problems does it help with?

| You notice… | Kebera checks… |
|---|---|
| Internet "gives up" on all devices, then comes back | Whether the drop is in your home, at your outdoor unit/modem, or at the provider |
| It's connected but pages won't load or are very slow | Packet loss, delay spikes, DNS speed, real download/upload speed |
| Games lag, video calls freeze or robot-voice | Jitter (delay going up and down), lag spikes, where they happen |
| Only some rooms or devices are bad | Wi-Fi signal, 2.4 GHz vs 5 GHz, neighbours crowding your Wi-Fi channel |
| It's worse at certain times (evenings) | The long log records for hours and shows the worst hours |
| "Your signal is excellent," says the provider | Signal **quality** (SINR/RSRQ), not just strength, from your outdoor unit |
| Xbox or PlayStation shows "Strict NAT" | Whether your provider shares one public address between customers (CGNAT) |
| You suspect jamming or interference | Wi-Fi crowding, and the signal checks that separate a busy tower from real interference |
| The internet drops at the same time every day | The outdoor unit's logs (with your help): daily resets, power cuts, restarts |
| You wonder if a smart TV, camera or app is sending data | Which companies each device contacts, from a DNS log you provide (optional [device privacy check](#optional-is-a-device-sending-data)) |

---

## 3. How it works (in one picture)

<p align="center">
  <img src="docs/images/how-it-works.svg" alt="Kebera pings your router, the next device and two internet servers at the same moment. The first link that fails is where the problem is." width="100%">
</p>

Your internet is a chain: **your device → Wi-Fi → router → outdoor unit or fibre modem
→ provider → internet**. Kebera checks every link of the chain **at the same moment**,
twice a second. When something goes wrong, the **first link that fails** is where the
problem is:

| If this fails first… | The problem is… | Who fixes it |
|---|---|---|
| ① Your router | Your Wi-Fi or router, inside your home | **You**, often free and quick |
| ② Your outdoor unit / fibre modem | That unit, its cable or its power | You, or the provider if the unit is faulty |
| ③ The internet (Google **and** Cloudflare) | The provider's network (tower, fibre line, congestion) | **The provider** |

Kebera checks two internet servers and only counts a failure when **both** fail at
once, so one busy website can't fool it.

---

## 4. Before you start

### What you need

- **A laptop or computer** connected to your home internet (Windows works best), **or just a phone** (using option A).
- **About 5–20 minutes.**
- **Optional:** your router's password (usually on a sticker underneath it), if you want
  to look at its signal and logs. You type it yourself; nobody else needs it.

### Know your equipment (helps, but not required)

Look at your setup and find the one that matches:

| Your setup | What it looks like | Typical in Uganda |
|---|---|---|
| **Outdoor unit + indoor router** | A box on the wall or roof outside, with a cable to a router inside | Airtel/MTN 5G and 4G home broadband |
| **Indoor 4G/5G router** | One router with a SIM card inside it | Airtel/MTN 4G routers |
| **MiFi** | A small battery-powered pocket hotspot | Mobile data on the go |
| **Fibre** | A small box with a thin white or yellow fibre cable, often plus a Wi-Fi router | Fibre providers |
| **Wireless ISP** | An antenna or dish on the roof pointed at a tower | Local ISPs |
| **Starlink** | A satellite dish | Starlink |

More detail, with diagrams: [Which connection do you have?](docs/connection-types.md)

---

## 5. Choose your way to use Kebera

| You have… | Choose | How much work |
|---|---|---|
| A **free AI chat**: ChatGPT, Claude, Gemini, DeepSeek, Copilot, Grok, Meta AI (laptop **or phone**) | **[A. Free AI chat](#a-free-ai-chat-chatgpt-claude-gemini-deepseek)** | ⭐ Easiest for most people: the AI guides you |
| A **Windows laptop** and want an instant report | **[B. Double-click](#b-windows-double-click-no-ai-needed)** | ⭐ Easy, about 5 minutes |
| A **coding agent**: Claude Code, Codex CLI, Gemini CLI, Cursor, Copilot agent mode | **[C. AI coding agent](#c-ai-coding-agent-does-most-of-the-work)** | ⭐ Least effort: the agent runs everything |
| A **Mac or Linux** computer | **[D. Mac or Linux](#d-mac-or-linux-beta)** | Easy (beta) |
| No AI and can't download anything | **[E. By hand](#e-by-hand-no-ai-and-no-download)** | About 20 minutes of copy-paste |

You can combine them. For example, run **B** for the report, then paste the report
into a free AI chat (**A**) to talk it through.

---

### A. Free AI chat (ChatGPT, Claude, Gemini, DeepSeek)

**No download, no paid plan, works on a phone too.** The AI becomes "Kebera Guide"
and walks you through every step.

**Step 1: Copy the guide**

1. Open the file [`chat/KEBERA-CHAT-GUIDE.md`](chat/KEBERA-CHAT-GUIDE.md).
2. On GitHub, click the **copy** icon at the top right of the file (it looks like two
   overlapping squares). The whole guide is now copied.
   - On a phone: tap **Raw**, then press and hold → **Select all** → **Copy**.

**Step 2: Paste it into a free AI chat**

1. Open any free AI chat: [ChatGPT](https://chatgpt.com), [Claude](https://claude.ai),
   [Gemini](https://gemini.google.com), [DeepSeek](https://chat.deepseek.com),
   Microsoft Copilot, Grok or Meta AI.
2. Start a **new chat**, paste the guide as your first message, and send it.
   - If the chat says the message is too long, **upload the file** instead and type
     *"Follow this guide."*

**Step 3: Answer its questions and follow the steps**

The AI asks four quick questions (provider, equipment, the problem, laptop or phone),
then gives you **one small step at a time**. A typical exchange looks like this:

> **Kebera Guide:** Step 1: Press the Windows key, type *PowerShell*, press Enter.
> Copy this line, right-click in the window to paste it, press Enter, and paste the
> result back here:
> `Get-NetIPConfiguration | ? IPv4DefaultGateway | % { 'Router: ' + $_.IPv4DefaultGateway.NextHop }`
>
> **You:** Router: 192.168.8.1
>
> **Kebera Guide:** Great, your router is at 192.168.8.1. Next, let's test stability…

**Step 4: Get your results**

At the end you get three things:

1. **A quick answer**: a one-line verdict, a table of what was checked, and what you can fix yourself.
2. **A detailed report**: a full document (summary, setup, every test and result,
   findings with evidence, conclusion, actions, limitations) that you can save, print
   or attach to a complaint. Say *"Yes, write the detailed report"* when it asks.
3. **A WhatsApp-ready message** for your provider, plus step-by-step help to
   escalate if they don't fix it.

**Tips**

- Before pasting or screenshotting anything, **hide** SIM numbers, IMEI, serial numbers
  and MAC addresses. The guide reminds you.
- **Never** paste a password into the chat. If a router page needs one, you type it in
  your own browser.
- Free chats have message limits. If you run out, continue later in the same chat.

---

### B. Windows: double-click, no AI needed

You only need **one file**: `kebera.bat`. It sits in the main Kebera folder, and it
finds everything else by itself, so you never need to open the other folders.
The steps below take about 3 minutes the first time.

**Step 1: Download Kebera**

Do this on the Windows laptop you want to test, connected to your home internet.

1. Click this link: **[Download Kebera for Windows (ZIP, about 130 KB)](https://github.com/kazibwefrancis/Kebera/archive/refs/heads/main.zip)**.
   - Or, at the top of this GitHub page, click the green **<> Code** button, then **Download ZIP**.
2. Your browser saves a file called **`Kebera-main.zip`** in your **Downloads** folder.
   If the browser asks, choose **Keep** or **Save**.
3. Only download Kebera from `github.com/kazibwefrancis/Kebera` or the Kebera website,
   never from a copy someone sends you.

**Step 2: Open your Downloads folder**

1. Press the **Windows key + E** together. This opens **File Explorer** (the yellow folder icon).
2. Click **Downloads** in the list on the left.
   - Shortcut: in your browser's download list, click **Show in folder** next to `Kebera-main.zip`.

**Step 3: Extract (unzip) the ZIP file**

1. **Right-click** `Kebera-main.zip` and choose **Extract All…**
   - Windows 11: if you don't see it, click **Show more options** first.
2. In the window that opens, click **Extract**. Leave the folder it suggests as it is.
3. A new folder called **`Kebera-main`** appears in Downloads, and usually opens by itself.

> ⚠️ **Don't skip this step.** Windows lets you open a ZIP file like a folder, and you
> will even see `kebera.bat` inside it, but Kebera **won't work from inside the ZIP**.
> If you double-click it there, it tells you to extract first.

**Step 4: Open the Kebera folder (it's a folder inside a folder)**

The download contains a folder with the same name inside it, so you open **two**
folders called `Kebera-main`:

1. Double-click the **`Kebera-main`** folder.
2. Inside it, double-click the **`Kebera-main`** folder again.
3. You're in the right place when the address bar at the top shows
   **Downloads › Kebera-main › Kebera-main** and you can see folders called
   `chat`, `docs` and `scripts`.

(If you downloaded Kebera more than once, the folder may be called `Kebera-main (1)`.
That's fine.)

**Step 5: Find `kebera.bat`**

File Explorer lists the **folders first**, then the **files** below them. Scroll down
past the folders. `kebera.bat` is in the files, between `DISCLAIMER` and `LICENSE`:

```text
Downloads › Kebera-main › Kebera-main
  📁 .github
  📁 chat
  📁 deploy
  📁 docs
  📁 examples
  📁 scripts                ← no need to open this; kebera.bat uses it for you
  📁 site
  📁 templates
  📄 ...
  📄 DISCLAIMER.md
  ⚙️ kebera.bat              ← THIS ONE   Type: Windows Batch File
  📄 LICENSE
  📄 ...
  📄 README.md
```

- Its icon looks like a small window with gears.
- If Windows hides file endings, it shows as just **`kebera`**. Check the **Type**
  column says **Windows Batch File** (in **View → Details**).
- Can't see it? Type `kebera.bat` in the **search box** at the top right of the folder.

**Step 6: Double-click `kebera.bat` and allow it to run**

Windows shows a warning for any file downloaded from the internet. You may see one of these:

| You see | Click |
|---|---|
| *"Open File – Security Warning: The publisher could not be verified"* | **Run** |
| *"Windows protected your PC"* (blue window) | **More info**, then **Run anyway** |
| Nothing | Nothing to do, carry on |

Only allow it for Kebera downloaded from the official page. Kebera is plain text: you can
right-click `kebera.bat` → **Edit** (or open any `.ps1` file in Notepad) to read exactly
what it does.

**Step 7: Choose a check**

1. A black window opens. Type a number and press **Enter**:

   | Choose | What it does | Time | Data used |
   |---|---|---|---|
   | **1** | Standard check (recommended) | about 5 min | about 35 MB (speed test) |
   | **2** | Quick check | about 2 min | about 12 MB |
   | **3** | Long log, to catch problems that come and go ([section 6](#6-catching-problems-that-come-and-go-the-long-log)) | 3 hours | under 5 MB |
   | **4** | Device privacy check, to see which companies your devices contact ([how it works](#optional-is-a-device-sending-data)). Needs a DNS log file | 1 minute | none |

   Not sure? Choose **1**. If you're on limited mobile data, choose **2**.

2. Keep the window open, and keep the laptop on and connected to your **home internet**
   (not a phone hotspot) until it finishes. You'll see progress like this:

   ```text
   Kebera 0.1.0 - home internet check-up (read-only)
   Kebera is NOT a hacking tool. Use it only on your own connection.

   ==> Checking how this computer is connected
       Wi-Fi via Wi-Fi, router at 192.168.18.1
       Wi-Fi 'MyHome_5G', 5 GHz, channel 149, signal 87%
   ==> Scanning nearby Wi-Fi networks
       5 access points visible
   ==> Identifying your equipment (reading the pages they already show; no login)
       192.168.18.1: ZTE, MF296A, Indoor router (CPE)
       10.238.205.56: ZTE
   ==> Measuring stability at the same moment on every link (120 rounds, about 1 min)
       router     loss     0%  avg    1.8 ms  worst      6 ms  jitter   1.2 ms
       upstream   loss     0%  avg    2.5 ms  worst     10 ms  jitter   1.6 ms
       google     loss     0%  avg   43.6 ms  worst     56 ms  jitter   5.8 ms
       cloudflare loss     0%  avg   44.2 ms  worst     58 ms  jitter   6.4 ms
   ...
   ==================================================================
    VERDICT: No major problem showed up during this test.
   ==================================================================
   ```

**Step 8: Read your report**

1. When it finishes, the report **opens in your browser** automatically.
2. The black window shows where everything was saved. Press any key to close it.
3. To find the files later, open File Explorer and go to
   **Downloads › Kebera-main › Kebera-main › reports**. Each check-up gets its own
   folder, named with the date and time (for example `2026-11-21_1430`). Open it to see:

| File | What it's for |
|---|---|
| `report.html` | The full report. Double-click to open it in your browser. |
| `report.md` | The same report as text, easy to copy into a chat or email |
| `message-to-provider.txt` | A complaint message with your results already filled in. Add your account number and send. |
| `report.json` | All the data, for AI agents and tools |

The long log (choice **3**) saves a file called `kebera-log_<date>-report.md` straight
in the `reports` folder instead.

See [section 7](#7-understanding-your-report) for how to read it.

**Running it again later**

Open **Downloads › Kebera-main › Kebera-main** and double-click `kebera.bat`. You only
download and extract once.

> 💡 **Tip:** to find it more easily, move the inner `Kebera-main` folder to your
> **Desktop** or **Documents** (drag it there). Or right-click `kebera.bat` →
> **Show more options** → **Send to** → **Desktop (create shortcut)**.

**Advanced: run from PowerShell**

Open PowerShell in the Kebera folder: in File Explorer, go to
**Downloads › Kebera-main › Kebera-main**, click the address bar at the top, type
`powershell` and press **Enter**. A blue window opens, already in the right folder. Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\windows\kebera.ps1
```

| Option | What it does |
|---|---|
| `-Quick` | Shorter test (about 2 minutes) |
| `-NoSpeedTest` | Skip the speed test (saves data) |
| `-NoInternetServices` | Skip the speed test and the public-address check |
| `-PingRounds 300` | Longer stability test (each round is 0.5 seconds) |
| `-NoOpen` | Don't open the report automatically |
| `-OutDir C:\somewhere` | Save the report somewhere else |

Example: `powershell -ExecutionPolicy Bypass -File .\scripts\windows\kebera.ps1 -Quick -NoSpeedTest`

---

### C. AI coding agent (does most of the work)

If you have a coding agent such as **Claude Code**, **OpenAI Codex CLI**, **Gemini CLI**,
**Cursor** or **VS Code with Copilot agent mode**, it can run everything for you and
explain the results.

**Step 1:** Download and extract Kebera (see [B, steps 1–4](#b-windows-double-click-no-ai-needed)).
The folder to use is the **inner** one: **Downloads › Kebera-main › Kebera-main** (the one
that contains `AGENTS.md`).

**Step 2:** Open that Kebera folder in your agent:

| Agent | How |
|---|---|
| Claude Code | Open a terminal in the Kebera folder and run `claude`, or open the folder in the Claude desktop app |
| Codex CLI | Open a terminal in the folder and run `codex` |
| Gemini CLI | Open a terminal in the folder and run `gemini` |
| Cursor / VS Code | **File → Open Folder…** → choose the Kebera folder, then open the agent chat |

**Step 3:** Type: **"Diagnose my internet."**

The agent reads [`AGENTS.md`](AGENTS.md) (Claude also reads [`CLAUDE.md`](CLAUDE.md)) and will:

1. Ask you a few questions about your provider, equipment and the problem.
2. Run the Kebera check-up and read the results.
3. If it can use a browser, open your router and outdoor unit pages. **You sign in
   yourself**; the agent never handles your passwords. It then reads the signal,
   uptime, data usage and logs.
4. Explain everything in plain language and write your message to the provider.
5. Write a **detailed report** (`kebera-full-report.md` in your report folder) that
   combines the tests, the equipment readings and logs, findings with evidence, and
   recommended actions.
6. Offer to run the long log if the problem comes and goes.

The agent instructions include strict rules: **no hacking, no password handling, no
settings changed without your clear yes.**

---

### D. Mac or Linux (beta)

On a Mac or Linux computer, Kebera runs from the **Terminal** with one command. You
don't need to be technical: you copy one line, paste it and press Enter. It takes
about 3 minutes to set up the first time and 5 minutes to run.

> **Beta:** the Mac/Linux version does the main check-up (stability on every link,
> route, Wi-Fi, DNS, speed and equipment identification) and writes the same report
> and provider message. It doesn't have the 3-hour long log yet, and its HTML report
> is Windows-only for now. Please [report problems](../../issues/new?template=bug-report.md).

#### On a Mac

**Step 1: Download Kebera**

1. Click **[Download Kebera (ZIP, about 130 KB)](https://github.com/kazibwefrancis/Kebera/archive/refs/heads/main.zip)**
   (or the green **<> Code** button at the top of this page → **Download ZIP**).
2. **Safari** usually unzips it for you, leaving a **`Kebera-main`** folder in your
   **Downloads** folder. **Chrome, Firefox and others** leave `Kebera-main.zip` there:
   open **Finder**, click **Downloads** in the sidebar, and **double-click
   `Kebera-main.zip`**. A `Kebera-main` folder appears next to it.
3. On a Mac there is only **one** `Kebera-main` folder (no folder inside a folder).
   You don't need to open it.

**Step 2: Open Terminal**

Press **Cmd + Space**, type **Terminal**, and press **Return**. A window with a text
prompt opens. (It's also in **Finder → Applications → Utilities → Terminal**.)

**Step 3: Copy, paste and run this line**

```bash
cd ~/Downloads/Kebera-main && bash scripts/unix/kebera.sh
```

Copy the whole line (the copy button is at its right on GitHub), click in the Terminal
window, press **Cmd + V** to paste, then press **Return**.

- If macOS asks *"Terminal would like to access files in your Downloads folder"*,
  click **Allow**. Kebera only reads and writes inside its own folder.
- If you see **"No such file or directory"**, the folder is somewhere else or has
  another name (for example `Kebera-main 2` if you downloaded it twice). Type `cd `
  (with a space after it), **drag the `Kebera-main` folder from Finder into the Terminal
  window**, press **Return**, then run `bash scripts/unix/kebera.sh`.
- You **never** need `sudo` or your Mac password for Kebera. If anything asks for your
  password, stop.

**Step 4: Wait for it to finish**

Leave Terminal open. You'll see progress lines starting with `==>`, then a
**VERDICT** line in yellow. Stay on your home internet (not a phone hotspot).

**Step 5: Read your report**

When it finishes, **Finder opens the report folder** by itself
(**Downloads › Kebera-main › reports › *date_time***). Inside:

| File | What it's for | How to open |
|---|---|---|
| `report.md` | The full report | Right-click → **Open With → TextEdit** |
| `message-to-provider.txt` | Complaint message with your results filled in | Double-click (opens in TextEdit) |

Tip: copy everything in `report.md` and paste it into a free AI chat
([option A](#a-free-ai-chat-chatgpt-claude-gemini-deepseek)) to have it explained.

#### On Linux

**Step 1: Download and extract Kebera**

1. Click **[Download Kebera (ZIP, about 130 KB)](https://github.com/kazibwefrancis/Kebera/archive/refs/heads/main.zip)**.
   It's saved as `Kebera-main.zip` in your **Downloads** folder.
2. Open your file manager, go to **Downloads**, right-click `Kebera-main.zip` and
   choose **Extract Here**. You get a **`Kebera-main`** folder.
   - Or in a terminal: `cd ~/Downloads && unzip Kebera-main.zip`
   - If your extractor made a folder inside a folder (`Kebera-main/Kebera-main`), use
     the inner one: the right folder contains `README.md` and `scripts`.

**Step 2: Open a terminal and install the helper tools (once)**

Open a terminal (**Ctrl + Alt + T** on Ubuntu and Mint, or search for *Terminal* in your
apps). Kebera uses `ping`, `curl`, `traceroute` and `dig`. Most systems have the first
two; install the others with the line for your system (it asks for **your** computer
password, because it installs software):

| Your Linux | Command |
|---|---|
| Ubuntu, Debian, Mint, Pop!_OS | `sudo apt install traceroute dnsutils curl` |
| Fedora, RHEL, Rocky, Alma | `sudo dnf install traceroute bind-utils curl` |
| Arch, Manjaro | `sudo pacman -S traceroute bind curl` |
| openSUSE | `sudo zypper install traceroute bind-utils curl` |

This is the only step that uses `sudo`. Kebera itself never needs it. If you skip it,
Kebera still runs and just leaves out the route or DNS timing. Wi-Fi details come from
NetworkManager (`nmcli`), which most desktop Linux systems already have.

**Step 3: Run Kebera**

```bash
cd ~/Downloads/Kebera-main && bash scripts/unix/kebera.sh
```

Paste it in the terminal with **Ctrl + Shift + V** and press **Enter**.
If you see "No such file or directory", right-click inside the `Kebera-main` folder in
your file manager → **Open in Terminal**, then run `bash scripts/unix/kebera.sh`.

**Step 4: Read your report**

When it finishes, your file manager opens the report folder
(**Downloads › Kebera-main › reports › *date_time***). Open `report.md` and
`message-to-provider.txt` with your text editor.

#### Options (Mac and Linux)

Add these after `kebera.sh`, for example `bash scripts/unix/kebera.sh --quick`:

| Option | What it does |
|---|---|
| `--quick` | Shorter test (about 2 minutes) |
| `--no-speedtest` | Skip the speed test (saves about 35 MB of data) |
| `--no-internet-services` | Skip the speed test and the public-address check |
| `--no-open` | Don't open the report folder at the end |
| `--help` | Show the options |

**Device privacy check (optional):** `bash scripts/unix/kebera-privacy.sh` shows which
companies your devices contact, from a DNS log you provide. See
[Is a device sending data?](#optional-is-a-device-sending-data).

**Running it again later:** open Terminal and run the same line again
(`cd ~/Downloads/Kebera-main && bash scripts/unix/kebera.sh`). On a Mac, pressing the
**up arrow** in Terminal brings back the last command.

**Problems that come and go?** Until the long log comes to Mac/Linux, run the check
**several times at the times it's bad** (for example 8 pm and 10 pm) and keep each
report folder. Each one is saved separately with its date and time.

---

### E. By hand, no AI and no download

Follow **[Diagnose your internet step by step (no AI needed)](docs/step-by-step-without-ai.md)**.
It gives you each command to copy into PowerShell, and a table that tells you what the
result means. It includes:

- **The basic diagnosis** (Steps 1–7): every device or one? router address, next device,
  stability test, Wi-Fi, equipment pages
- **Going deeper** (optional): testing at the bad time, longer tests, the 3-hour log,
  repeated signal readings, the interference check, reading the equipment's logs, and
  ruling out a single device
- **Writing your detailed report** from a fill-in template, then contacting and
  escalating with your provider

---

## 6. Catching problems that come and go (the long log)

A 5-minute test can miss a problem that only happens sometimes, for example in the
evenings. The **long log** records your connection every 5 seconds for hours, then
tells you when and where things went wrong.

**How to run it**

- Double-click `kebera.bat` → choose **3** (3 hours), **or**
- In PowerShell, in the Kebera folder:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\windows\kebera-log.ps1 -Hours 3
```

Change `-Hours 3` to any number, e.g. `-Hours 6` to cover a whole evening.

**While it runs**

- Keep the laptop **plugged in** and **awake**: *Settings → System → Power → When
  plugged in, put my device to sleep after → Never* (change it back afterwards).
- Use the internet normally. Problems often show up when it's busy.
- If something goes wrong (a game lags, a call drops), **note the time**.
- Press **Ctrl+C** to stop early. Everything recorded so far is kept.

**When it finishes** it analyses itself and saves `kebera-log_<date>-report.md` in the
`reports` folder, with:

- A verdict: where most problems happened
- Each link: losses, average, worst
- **Outages**: times when the internet was completely down for 15 seconds or more
- **Hour by hour**: which hours were worst (useful proof of evening congestion)

To analyse a log again later:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\windows\kebera-analyze-log.ps1 -LogFile .\reports\kebera-log_2026-11-21_1044.csv
```

---

## 7. Understanding your report

<p align="center">
  <img src="docs/images/report-preview.svg" alt="Example Kebera report with a verdict, findings and a stability table" width="80%">
</p>

### The verdict (top of the report)

| Verdict | What it means | What to do |
|---|---|---|
| **No major problem showed up** | Everything was healthy during the test | If problems come and go, run the [long log](#6-catching-problems-that-come-and-go-the-long-log) at a bad time |
| **The main problem is inside your home** | Your Wi-Fi or router is the weak point | Follow the "What to do" tips; most are free |
| **At your outdoor unit / modem or its cable** | Home network fine, but the link to that unit is unreliable or its signal is poor | Check the cable and power adapter, look for water damage, restart the unit; contact the provider if it continues |
| **On your internet provider's side** | Your equipment was fine while the connection beyond it failed | Send `message-to-provider.txt` |
| **Both inside your home and beyond it** | More than one problem | Fix the home items first, run Kebera again, then contact the provider |

### The labels on each finding

| Label | Meaning |
|---|---|
| 🔴 **PROBLEM** | Clearly affecting your internet: fix this |
| 🟠 **WATCH** | Not great; may be part of the problem |
| 🔵 **NOTE** | Good to know, usually nothing to fix |
| 🟢 **OK** | Healthy |

### Key numbers at a glance

| Number | Good | Bad | In simple words |
|---|---|---|---|
| **Lost** (packet loss) | 0% | 2% or more | Messages that never arrived |
| **Average** (delay) to internet | under 80 ms | over 150 ms | How long a message takes to go and come back |
| **Worst** | under 150 ms | over 300 ms | The slowest moment: lag spikes |
| **Jitter** | under 10 ms | over 30–40 ms | How much the delay jumps around. Calls and games hate it. |
| **Wi-Fi signal** | 70%+ | under 40% | How well your device hears the router |
| **RSRP** (outdoor unit/4G router) | −90 or better | below −100 | Mobile signal **strength** |
| **SINR** | 13 or more | below 5 | Mobile signal **quality**: noise and congestion |
| **Download speed** | matches your plan | under 5 Mbps | How fast things download |

Full explanations: [Interpreting the results](docs/interpreting-results.md).

> 💡 **"Strong signal but poor quality"** (good RSRP, low SINR) usually means a **busy
> tower** or interference, which is the provider's problem, even if they say "your
> signal is excellent". See [Interference and jamming](docs/interference-and-jamming.md).

---

## 8. Looking inside your router and outdoor unit (safely)

Your equipment has its own web pages with the most useful information: signal
quality, how long it has stayed connected, data used this month, and logs of drops
and restarts.

**How to open them**

1. Find the address: it's in your Kebera report under **"Your setup"** (e.g.
   `192.168.8.1` for the router, and a second address for an outdoor unit).
2. Type it into your browser's address bar, e.g. `http://192.168.8.1`.
   - A **certificate warning** is normal for home equipment.
3. **Sign in yourself.** The password is usually on a sticker under the device, unless
   it was changed. Never give it to anyone else, including AI chats.

**What to look at** (menu names vary by make)

| Page | What you'll find |
|---|---|
| **Device information / Network information / Signal** | RSRP, RSRQ, SINR, RSSI for 4G and 5G; band; cell ID |
| **Home / Status** | Connection time: if it keeps resetting, the connection is dropping |
| **Data usage / Statistics** | Data used this month: useful when asking about fair-usage limits |
| **Logs** (e.g. ZTE: *System Settings → Key Log Information*) | A week of drops, restarts and signal history |
| **Fibre modem: Optical / PON info** | Light level (Rx power): below −27 dBm means a fibre problem |

> ⚠️ **Look, don't touch.** Don't press **Restart**, **Reset**, or change the APN,
> network mode or firmware unless you know exactly why. Reset can wipe your settings.

Guides for specific equipment: [ZTE](docs/devices/zte.md) ·
[Huawei](docs/devices/huawei.md) · [Fibre modems](docs/devices/fibre-onts.md) ·
[Other routers and antennas](docs/devices/other-routers.md)

---

## 9. What to do next

### Things you can fix yourself (free or cheap)

| Problem found | Fix |
|---|---|
| Weak Wi-Fi signal | Move closer to the router, put the router higher and more central, or use a cable |
| Device on 2.4 GHz near the router | Connect to your router's **5 GHz** network (often named with `_5G`) |
| Neighbours crowding your Wi-Fi | Use 5 GHz; set 2.4 GHz to channel 1, 6 or 11 (whichever Kebera suggests) |
| Slow DNS | Set DNS to `1.1.1.1` and `8.8.8.8` on the device or router |
| Weak mobile signal (indoor router) | Move the router to a window, as high as possible, away from metal |
| Restarts during power cuts | A small **UPS** for the router and outdoor unit keeps you online for hours |
| Game console far from router | Use a network cable |

### Your detailed report

For a complete document to keep and attach to complaints, use the
[detailed report template](templates/diagnosis-report.md). It has 8 sections: summary,
the problem, setup, tests and results, findings with evidence, conclusion, actions,
and limitations.

- **Free AI chat:** the guide writes it for you at the end.
- **Coding agent:** it saves `kebera-full-report.md` in your report folder.
- **By hand:** copy the template and fill in your results.

### Contacting your provider

1. Open `message-to-provider.txt` from your report folder.
2. Add your **account or line number**, name and area.
3. Send it by WhatsApp, email or the provider's app. Most Ugandan providers answer on WhatsApp.
   Customer care numbers for Uganda, Kenya, Tanzania and Rwanda: [provider contacts](docs/provider-contacts.md).
4. **Always ask for a reference number**, and note the date and the agent's name.

More templates: [WhatsApp](templates/message-whatsapp.md) · [Email](templates/message-email.md).
How to answer "restart your router" and other common replies:
[Working with your provider](docs/providers.md).

### Not resolved?

Escalate **step by step with your provider**: follow up in the same chat, ask for
the technical team, then a supervisor, visit a service centre, and finally send a
formal written complaint with your detailed report. Each step is explained, with
ready wording, in [How to escalate](templates/escalation.md).

---

## Optional: is a device sending data?

Smart TVs, cameras, smart plugs and phone apps often "phone home": they contact the
company that made them, advertisers or analytics services. The **device privacy check**
shows **which companies each device on your network contacts**, so you can switch off
what you don't want.

**How it works**

1. You get a **DNS log** from your own network: a list of which device looked up which
   name, and when. It comes from a free [NextDNS](https://nextdns.io) account, from
   AdGuard Home or Pi-hole on a spare computer, or from your router if it keeps one.
   Leave it recording for a day, including a night.
2. **Windows:** double-click `kebera.bat`, type **4**, and drag the log file into the window.
   **Mac or Linux (beta):** in Terminal, in the Kebera folder, run
   `bash scripts/unix/kebera-privacy.sh` and drag the log file into the Terminal window.
3. Kebera compares the names with a short list of advertising, analytics, TV
   viewing-data and device-maker services, and writes a plain-language report: which
   devices contacted which services, how often, and what you can switch off.

```text
Living room TV (192.168.1.20)   9 lookups,   7 to listed services
  192.168.1.20 looked up listed services 7 times between 00:00 and 05:59,
  when it may have been off or on standby.
```

**What it can and can't tell you**

- It shows that a device *contacted* a service. It **can't** see what was sent (nearly
  all traffic is encrypted), it can't see devices that use their own DNS, and a service
  that isn't on its list may still collect data. Much of this is covered by the terms
  you accepted when you set the device up, so Kebera says "contacted", not "spying".
- **It doesn't watch your network.** Kebera reads one file you give it and makes no
  network connections. It does not sniff, capture or intercept traffic, and it never will.
- **Your own network only, and tell the people who live there.** A DNS log shows what
  everyone looks at. Using this to monitor a partner, housemate, employee or neighbour
  without their knowledge is not allowed ([ACCEPTABLE_USE.md](ACCEPTABLE_USE.md)).
- The report lists **only the listed services**, never your normal browsing. Keep the
  log itself private and don't paste it into an AI chat.

Full guide, with how to get a log and what to switch off:
**[docs/devices-phoning-home.md](docs/devices-phoning-home.md)**. You can try it first
on the made-up files in [`examples/privacy-sample/`](examples/privacy-sample).

---

## 10. Privacy and safety

**Safe by design**

- **Read-only.** Kebera never changes settings, never logs in, never guesses passwords,
  never installs anything.
- **Your equipment only.** It finds your own router and the device behind it
  automatically, and has **no option to aim it at anything else**. A built-in safety
  check stops the script if any target isn't your own local equipment or one of two
  fixed public test servers.
- **Visible safeguards, not hidden ones.** The rules are written in plain view in every
  script. Download Kebera **only** from `github.com/kazibwefrancis/Kebera`; copies
  elsewhere may have been changed.

**Private**

- Everything runs and stays on your computer. There's no Kebera server or account.
- Reports **leave out** neighbours' Wi-Fi names, MAC addresses, SIM/IMEI numbers,
  passwords and your full public IP address.
- Outside services contacted: Google and Cloudflare (pings and name lookups),
  `api.ipify.org` (public-address check) and `speed.cloudflare.com` (speed test).
  The last two can be turned off.
- The optional device privacy check contacts **nothing**. It reads one DNS log you
  choose, and its report lists only services on its list, never your browsing.

Full details: [PRIVACY.md](PRIVACY.md) · [ACCEPTABLE_USE.md](ACCEPTABLE_USE.md) ·
[DISCLAIMER.md](DISCLAIMER.md)

---

## 11. Troubleshooting

| Problem | Solution |
|---|---|
| I can't find `kebera.bat` | Make sure you extracted the ZIP (section B, step 3) and opened **both** `Kebera-main` folders (step 4). It's in the files list, between `DISCLAIMER` and `LICENSE`, and may show as just `kebera`. |
| *"Kebera can't find its files"* | You opened `kebera.bat` from inside the ZIP. Close the window, extract the ZIP (section B, step 3) and run it from the extracted folder. |
| *"Windows protected your PC"* | Click **More info → Run anyway** (only for Kebera from the official page). |
| *"The publisher could not be verified"* | Click **Run** (only for Kebera from the official page). |
| *"Running scripts is disabled on this system"* | Use `kebera.bat`, or the full command with `-ExecutionPolicy Bypass`. It applies only to that run and doesn't change your settings. |
| The window opens and closes immediately | Run the PowerShell command from section B ("Advanced") to see the error, and [report a bug](../../issues/new?template=bug-report.md). |
| Mac/Linux: *"No such file or directory"* | The folder isn't at `~/Downloads/Kebera-main`. Type `cd ` and drag the Kebera folder into the Terminal window, press Enter, then run `bash scripts/unix/kebera.sh` (section D). |
| Mac/Linux: *"Permission denied"* | Start the command with `bash` as shown (`bash scripts/unix/kebera.sh`). Don't use `sudo`. |
| Mac: Wi-Fi name shows as *redacted* or is missing | Newer macOS hides the Wi-Fi name from Terminal unless it has Location access. The rest of the check-up still works. |
| Linux: *"traceroute not installed"* or no DNS timing | Install the helper tools for your system (section D, Linux step 2), then run it again. |
| My antivirus moved `kebera.bat` away | Antivirus tools sometimes flag scripts they don't know. Restore it only if you downloaded it from the official page. |
| *"No active network connection was found"* | Connect to your Wi-Fi or plug in the cable, then try again. |
| *"0 access points visible"* / no Wi-Fi list | Windows 11: *Settings → Privacy & security → Location* → turn **Location services** on (Windows needs it for Wi-Fi scanning). |
| My router wasn't identified | Check the label under it for the make and model. The report still works; please [send a device report](../../issues/new?template=device-report.md). |
| Speed test shows nothing | The speed test server may be blocked or your data finished. Run with `-NoSpeedTest`. |
| Antivirus warns about the script | Kebera is plain, readable text. You can open any `.ps1` file in Notepad and read it. Allow it only if you downloaded it from the official page. |
| Windows isn't in English | Wi-Fi details are read from English Windows output, so some may be missing. Pings, route, DNS and speed still work. Translations welcome. |
| The laptop went to sleep during the long log | Set sleep to **Never** while plugged in (section 6). The log keeps what it recorded; start it again. |
| Router page says "login" and the AI agent stopped | That's on purpose. Sign in yourself, then tell the agent you're done. |

---

## 12. Frequently asked questions

**Do I need a paid AI?**
No. Use the [free chat guide](chat/KEBERA-CHAT-GUIDE.md) with any free AI chat, double-click
`kebera.bat`, or follow the [no-AI guide](docs/step-by-step-without-ai.md). A paid coding
agent just does more of the steps for you.

**Can I use only my phone?**
Yes, partly. Use option A: the chat guide has a phone-only path covering router pages,
signal readings, a speed test, and comparing Wi-Fi with mobile data.

**Will it change anything on my router?**
No. Kebera is read-only. If you later decide to change something, such as your Wi-Fi
channel, you do it yourself, knowing how to undo it.

**How much data does it use?**
About 35 MB for the standard check, 12 MB for quick, under 1 MB with `-NoSpeedTest`.
The long log uses only a few MB over 3 hours.

**Is it legal?**
Yes, on **your own** connection. Kebera does what your computer and browser already do
(pings, opening your router's page). Using it on other people's networks is not allowed;
see [ACCEPTABLE_USE.md](ACCEPTABLE_USE.md).

**Does it work with Airtel, MTN, Lyca, fibre, Starlink…?**
Yes. Kebera tests the connection itself, so it works with any provider. It recognises
ZTE and Huawei equipment (common with Airtel and MTN) most completely, and others by
their web page.

**Can Kebera prove my provider is at fault?**
It gives you **strong evidence** of where the problem is during the test. It isn't a
certified measurement or legal proof, but it turns "my internet is bad" into specific
facts that are hard to dismiss.

**My result says "no major problem" but my internet is still bad. Why?**
The problem probably comes and goes. Run the [long log](#6-catching-problems-that-come-and-go-the-long-log)
for a few hours including an evening, or run Kebera again at a bad moment.

**Can Kebera tell if my smart TV or camera is spying on me?**
Partly. The [device privacy check](#optional-is-a-device-sending-data) shows which
companies your devices contact, from a DNS log you provide, and what to switch off. It
can't see what is sent, can't see devices that use their own DNS, and doesn't find
malware. It never captures or intercepts traffic, and it's for your own network only.

**Can I share my report?**
Yes. Reports leave out private identifiers. Read it once before sharing anyway.

**What does "Kebera" mean?**
*Examine* or *inspect* in Luganda.

---

## 13. A real example

The case that started Kebera, in Kampala, November 2026:

> *"My Xbox, my laptop, my phone: sometimes the internet just gives up. It started
> with the router."*

| Check | Result |
|---|---|
| Xbox, laptop, phone, indoor router | ✅ Healthy |
| Outdoor 5G unit and its cable | ✅ Healthy: 0 lost out of 350 stress tests |
| 5G signal | ✅ Strong and clean |
| 4G "anchor" signal (5G depends on it) | ❌ Strong but noisy: quality 6 dB on average all week, down to −5 dB |
| Interference check | ✅ No jamming: a busy tower |
| Outdoor unit logs | Connection reset about every 24 hours; restarts matched power cuts |
| Wi-Fi | ⚠️ Crowded 2.4 GHz channel. Moving to 5 GHz cut the laptop's delay to the router from up to 58 ms to about 2 ms. |

**Verdict:** the equipment was fine. The lag came from the provider's busy 4G cell,
the short daily drops from a 24-hour session reset, and the longer outages from power
cuts. [Read the full case study](examples/case-study-kampala-5g.md).

---

## 14. What's in this repository

```text
kebera/
├── kebera.bat                  ← Double-click this on Windows
├── chat/
│   └── KEBERA-CHAT-GUIDE.md    ← Paste into any free AI chat
├── scripts/
│   ├── windows/
│   │   ├── kebera.ps1              ← Main check-up
│   │   ├── kebera-log.ps1          ← Long log
│   │   ├── kebera-analyze-log.ps1  ← Analyses a long log
│   │   └── kebera-privacy.ps1      ← Device privacy check (reads one DNS log)
│   └── unix/
│       ├── kebera.sh               ← Mac and Linux check-up (beta)
│       ├── kebera-privacy.sh       ← Mac and Linux device privacy check (beta)
│       └── kebera-privacy.awk      ← ...its analysis (plain awk, nothing to install)
├── docs/
│   ├── step-by-step-without-ai.md  ← Manual guide
│   ├── interpreting-results.md     ← What every number means
│   ├── connection-types.md         ← Which setup do you have?
│   ├── interference-and-jamming.md
│   ├── providers.md                ← Working with your provider
│   ├── devices-phoning-home.md     ← Is a device sending data? (privacy check)
│   └── devices/                    ← ZTE, Huawei, fibre, other equipment
├── data/
│   └── known-domains.csv           ← The list of services the privacy check knows
├── templates/                  ← Detailed report, WhatsApp, email and escalation guide
├── deploy/ · railway.json      ← Hosting the website on Railway
├── site/                       ← The project website
│   ├── index.html
│   └── providers.json          ← East African customer care contacts
├── examples/                   ← Anonymised case studies, and made-up privacy-check logs
├── AGENTS.md                   ← Instructions for AI coding agents
├── CLAUDE.md                   ← Strict rules for Claude
├── ACCEPTABLE_USE.md           ← Not a hacking tool: the rules, and the laws
├── PRIVACY.md · DISCLAIMER.md · SECURITY.md
├── CONTRIBUTING.md · CODE_OF_CONDUCT.md · CHANGELOG.md
└── LICENSE                     ← MIT
```

Your own results go into `reports/`, which stays on your computer and is never uploaded.

---

## 🙌 Help wanted: a note from the maintainer

> I built Kebera as a systems engineer, out of my own frustration with "restart your
> router" and "we'll call you back". I've done all I can on my own: the scripts, the
> AI guides, the reports and the website.
>
> To make it truly reliable for everyone in East Africa and beyond, Kebera needs people
> who know things I don't. If you're a **network engineer**, a **telecom or RF engineer**,
> an **ISP or field technician**, a **fibre specialist**, or anyone with expertise that
> could make this better, your help would make a real difference. Kebera should also
> speak the languages people actually speak, so **translators** are needed just as much.
>
> *Kazibwe Francis, maintainer*

| Expertise | How you can help |
|---|---|
| **Network engineers** | Review the diagnosis rules and thresholds; improve how failures are located |
| **Telecom and RF engineers** | Sharpen the 4G/5G signal analysis and the interference and jamming detection |
| **ISP and field technicians** | Share real fault patterns, equipment quirks, and what providers need to see in a report |
| **Fibre specialists** | ONT readings, optical levels, fibre fault signatures |
| **Translators** | Luganda, Swahili, Runyankole, Acholi, Lusoga, Kinyarwanda, French and more |
| **Developers and testers** | macOS and Linux support, more routers and outdoor units, testing on real equipment |
| **Designers and writers** | Clearer reports, guides and diagrams for people who aren't technical |

👉 **[Offer your help](../../issues/new?template=offer-help.yml)**: tell us your expertise and how you'd like to contribute.

---

## 15. Contributing, licence and disclaimer

**Help make Kebera better.** Every router, outdoor unit and fibre modem that people report
makes the next diagnosis better. Especially welcome:

- **Device reports**: [open one here](../../issues/new?template=device-report.md), with identifiers removed
- **Translations**: Luganda, Swahili, Runyankole, Acholi, Lusoga and others
- **Testing on Mac and Linux**
- **Real cases**, anonymised

See [CONTRIBUTING.md](CONTRIBUTING.md). Only the maintainer merges changes into this
repository, and anything that weakens Kebera's safeguards will be rejected.

**Licence:** [MIT](LICENSE) © 2026 Kazibwe Francis. Anyone may use, copy, modify and share
Kebera. Use within the Kebera project is governed by the
[acceptable use policy](ACCEPTABLE_USE.md).

**Disclaimer:** Kebera is independent and **not affiliated with** Airtel, MTN, Lyca, Roke
Telkom, Starlink, ZTE, Huawei or any other company mentioned; names are used only to
identify equipment and services. Results describe the moment of the test and are provided
"as is", without warranty. See [DISCLAIMER.md](DISCLAIMER.md).

<p align="center"><b>Kebera</b>: examine your connection, know the facts, get it fixed.</p>
