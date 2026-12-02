<#
.SYNOPSIS
  Kebera device privacy check: which companies do the devices on YOUR network contact?

.DESCRIPTION
  KEBERA IS NOT A HACKING TOOL. Use this only on a network you own or run, and tell
  the people who live there. See ACCEPTABLE_USE.md.

  This script reads ONE text file that you give it: a DNS log exported from your own
  router, a DNS filter (AdGuard Home, Pi-hole) or a DNS service (NextDNS).
  It matches the names your devices looked up against a short list
  (data\known-domains.csv) of advertising, analytics, TV viewing-data and
  device-maker services, and writes a plain-language report.

  It makes NO network connections, captures NO traffic and changes nothing.
  It cannot see what is inside the traffic, only which names were looked up.
  The report lists only services that are on the list, never your normal browsing.

  Supported log layouts (tested on made-up sample files in examples\privacy-sample):
    - AdGuard Home query log (querylog.json, one JSON object per line)
    - dnsmasq / Pi-hole log lines ("query[A] example.com from 192.168.1.5")
    - CSV with a header row that has a domain column and a client column
      (for example a NextDNS log download)

.PARAMETER LogFile
  The DNS log file. If you leave it out, the script asks for it.

.PARAMETER DeviceNames
  Optional friendly names, for example: "192.168.1.20=Living room TV,192.168.1.30=Camera"

.PARAMETER OutDir
  Save the report somewhere other than reports\privacy_<date>.

.PARAMETER NoOpen
  Do not open the report in your browser when finished.
#>
[CmdletBinding()]
param(
  [string]$LogFile,
  [string]$DeviceNames,
  [string]$OutDir,
  [switch]$NoOpen
)

$ErrorActionPreference = 'Stop'
$Version  = '0.2.0'
$RepoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$Culture  = [System.Globalization.CultureInfo]::InvariantCulture

function Say([string]$text, [string]$color = 'Gray') { Write-Host $text -ForegroundColor $color }
function Step([string]$text) { Write-Host ''; Write-Host "==> $text" -ForegroundColor Cyan }

Say "Kebera $Version - device privacy check (reads one file, works offline)" 'White'
Say 'Kebera is NOT a hacking tool. Use it only on your own network, and tell the people who live there.' 'Yellow'
Say 'This check makes no network connections and changes nothing. Your log stays on this computer.'

# ---------------------------------------------------------------- input
if (-not $LogFile) {
  Write-Host ''
  Write-Host 'Drag your DNS log file into this window (or type its path), then press Enter.'
  $LogFile = Read-Host 'Log file'
}
$LogFile = ($LogFile -replace '"', '').Trim()
if (-not $LogFile -or -not (Test-Path -LiteralPath $LogFile -PathType Leaf)) {
  Say 'Kebera could not find that file. Check the path, or see docs\devices-phoning-home.md for how to get a DNS log.' 'Red'
  exit 1
}

$knownPath = Join-Path $RepoRoot 'data\known-domains.csv'
if (-not (Test-Path -LiteralPath $knownPath)) {
  Say "Kebera's list of services is missing ($knownPath). Download Kebera again from github.com/kazibwefrancis/Kebera." 'Red'
  exit 1
}
$Known = @{}
foreach ($row in (Import-Csv -LiteralPath $knownPath)) { $Known[$row.domain.Trim().ToLower()] = $row }

$Names = @{}
if ($DeviceNames) {
  foreach ($pair in $DeviceNames.Split(',')) {
    $kv = $pair.Split('=', 2)
    if ($kv.Count -eq 2 -and $kv[0].Trim() -ne '') { $Names[$kv[0].Trim()] = $kv[1].Trim() }
  }
}

$KindLabel = @{
  'tv-viewing-data'  = 'TV viewing data'
  'advertising'      = 'Advertising'
  'analytics'        = 'Analytics or crash reporting'
  'vendor-telemetry' = "Maker's usage reporting"
  'device-cloud'     = "Maker's cloud service (usually needed)"
}

# ---------------------------------------------------------------- helpers
$LookupCache = @{}
function Find-Known([string]$d) {
  if ($LookupCache.ContainsKey($d)) { return $LookupCache[$d] }
  $parts = $d.Split('.')
  $hit = $null
  for ($i = 0; $i -le $parts.Length - 2; $i++) {
    $cand = [string]::Join('.', $parts[$i..($parts.Length - 1)])
    if ($Known.ContainsKey($cand)) { $hit = $Known[$cand]; break }
  }
  $LookupCache[$d] = $hit
  return $hit
}

function ConvertTo-LogTime([string]$s) {
  if (-not $s) { return $null }
  $s = [regex]::Replace($s.Trim(), '\s+', ' ')
  $s = [regex]::Replace($s, '(\.\d{7})\d+', '$1')
  if ($s -match '^[A-Za-z]{3} \d{1,2} \d\d:\d\d:\d\d$') {
    $dt = [datetime]::MinValue
    $withYear = (Get-Date).Year.ToString() + ' ' + $s
    if ([datetime]::TryParseExact($withYear, 'yyyy MMM d HH:mm:ss', $Culture, [System.Globalization.DateTimeStyles]::None, [ref]$dt)) {
      if ($dt -gt (Get-Date).AddDays(1)) { $dt = $dt.AddYears(-1) }
      return $dt
    }
    return $null
  }
  $dt = [datetime]::MinValue
  if ([datetime]::TryParse($s, $Culture, [System.Globalization.DateTimeStyles]::RoundtripKind, [ref]$dt)) {
    if ($dt.Kind -eq [System.DateTimeKind]::Utc) { $dt = $dt.ToLocalTime() }
    return $dt
  }
  return $null
}

function Find-Col([string[]]$names, [string[]]$wanted) {
  for ($i = 0; $i -lt $names.Length; $i++) { if ($wanted -contains $names[$i]) { return $i } }
  return -1
}

function Get-Label([string]$id) {
  if ($Names.ContainsKey($id)) { return ($Names[$id] + ' (' + $id + ')') }
  if ($DisplayNames.ContainsKey($id) -and $DisplayNames[$id] -ne '' -and $DisplayNames[$id] -ne $id) { return ($DisplayNames[$id] + ' (' + $id + ')') }
  return $id
}

# ---------------------------------------------------------------- read the log
Step "Reading $(Split-Path -Leaf $LogFile)"
$clients      = @{}
$DisplayNames = @{}
$colDomain = -1; $colClient = -1; $colName = -1; $colTime = -1
$nonEmpty = 0; $parsed = 0
$first = $null; $last = $null

$reader = [System.IO.File]::OpenText((Resolve-Path -LiteralPath $LogFile).Path)
try {
  while ($null -ne ($line = $reader.ReadLine())) {
    $line = $line.Trim()
    if ($line.Length -eq 0) { continue }
    $nonEmpty++
    $domain = $null; $client = $null; $nameCol = $null; $ts = $null

    if ($line.StartsWith('{')) {
      $m = [regex]::Match($line, '"QH"\s*:\s*"([^"]+)"');  if ($m.Success) { $domain = $m.Groups[1].Value }
      $m = [regex]::Match($line, '"IP"\s*:\s*"([^"]+)"');  if ($m.Success) { $client = $m.Groups[1].Value }
      $m = [regex]::Match($line, '"T"\s*:\s*"([^"]+)"');   if ($m.Success) { $ts = $m.Groups[1].Value }
    }
    elseif ($line -match 'query\[[A-Za-z0-9]+\]\s+(\S+)\s+from\s+(\S+)') {
      $domain = $Matches[1]; $client = $Matches[2]
      if ($line -match '^([A-Za-z]{3}\s+\d{1,2}\s+\d\d:\d\d:\d\d)') { $ts = $Matches[1] }
    }
    elseif ($line.Contains(',')) {
      $cols = [regex]::Split($line, ',(?=(?:[^"]*"[^"]*")*[^"]*$)')
      if ($colDomain -lt 0) {
        $hdr = New-Object string[] $cols.Length
        for ($i = 0; $i -lt $cols.Length; $i++) { $hdr[$i] = $cols[$i].Trim().Trim('"').ToLower() }
        $cd = Find-Col $hdr @('domain', 'query', 'name', 'host', 'qname', 'hostname', 'question', 'request')
        $cc = Find-Col $hdr @('client_ip', 'client', 'clientip', 'ip', 'source', 'src', 'device_ip')
        $cn = Find-Col $hdr @('device_name', 'devicename', 'client_name', 'clientname')
        if ($cd -ge 0 -and ($cc -ge 0 -or $cn -ge 0)) {
          $colDomain = $cd; $colClient = $cc; $colName = $cn
          $colTime = Find-Col $hdr @('timestamp', 'time', 'date', 'datetime', 't')
          $nonEmpty--
        }
        continue
      }
      $need = [Math]::Max([Math]::Max($colDomain, $colClient), [Math]::Max($colName, $colTime))
      if ($cols.Length -le $need) { continue }
      $domain = $cols[$colDomain].Trim().Trim('"')
      if ($colClient -ge 0) { $client = $cols[$colClient].Trim().Trim('"') }
      if ($colName -ge 0)   { $nameCol = $cols[$colName].Trim().Trim('"') }
      if ($colTime -ge 0)   { $ts = $cols[$colTime].Trim().Trim('"') }
      if (-not $client -and $nameCol) { $client = $nameCol }
    }

    if (-not $domain -or -not $client) { continue }
    $d = $domain.ToLower().TrimEnd('.')
    if ($d.Length -eq 0 -or -not $d.Contains('.')) { continue }
    $parsed++
    if ($nameCol -and -not $DisplayNames.ContainsKey($client)) { $DisplayNames[$client] = $nameCol }

    if (-not $clients.ContainsKey($client)) { $clients[$client] = @{ total = 0; night = 0; timed = 0; hits = @{} } }
    $c = $clients[$client]
    $c.total++

    $night = $false
    $t = ConvertTo-LogTime $ts
    if ($t) {
      $c.timed++
      if ($t.Hour -lt 6) { $c.night++; $night = $true }
      if ($null -eq $first -or $t -lt $first) { $first = $t }
      if ($null -eq $last  -or $t -gt $last)  { $last = $t }
    }

    $k = Find-Known $d
    if ($k) {
      $key = $k.domain.Trim().ToLower()
      if (-not $c.hits.ContainsKey($key)) {
        $c.hits[$key] = @{ n = 0; night = 0; category = $k.category; vendor = $k.vendor; note = $k.note; domain = $key }
      }
      $c.hits[$key].n++
      if ($night) { $c.hits[$key].night++ }
    }
  }
}
finally { $reader.Close() }

if ($parsed -eq 0) {
  Say 'Kebera could not read any DNS lookups from that file.' 'Red'
  Say 'Supported: AdGuard Home querylog.json, dnsmasq / Pi-hole log lines, or a CSV with a header row'
  Say 'that has a domain column and a client column. See docs\devices-phoning-home.md.'
  exit 1
}
Say ("    {0} lookups from {1} devices" -f $parsed, $clients.Count)
$skipped = $nonEmpty - $parsed
if ($skipped -gt 0) { Say ("    {0} lines were skipped (headers or layouts Kebera does not recognise)" -f $skipped) }
$haveTimes = ($null -ne $first)
if ($haveTimes) { Say ("    covering {0} to {1}" -f $first.ToString('yyyy-MM-dd HH:mm'), $last.ToString('yyyy-MM-dd HH:mm')) }

# ---------------------------------------------------------------- summarise
$devices = @()
foreach ($id in $clients.Keys) {
  $c = $clients[$id]
  $flagLookups = 0; $flagDomains = 0; $infoLookups = 0; $flagNight = 0
  foreach ($h in $c.hits.Values) {
    if ($h.category -eq 'device-cloud') { $infoLookups += $h.n }
    else { $flagLookups += $h.n; $flagDomains++; $flagNight += $h.night }
  }
  $devices += [pscustomobject]@{
    Id = $id; Label = (Get-Label $id); Total = $c.total; Night = $c.night; Timed = $c.timed
    Flagged = $flagLookups; FlaggedDomains = $flagDomains; FlaggedNight = $flagNight; Info = $infoLookups; Hits = $c.hits
  }
}
$devices = @($devices | Sort-Object -Property @{ Expression = 'Flagged'; Descending = $true }, @{ Expression = 'Total'; Descending = $true })
$flaggedDevices = @($devices | Where-Object { $_.Flagged -gt 0 })

if ($flaggedDevices.Count -gt 0) {
  $verdict = ("{0} of {1} devices looked up services on Kebera's list of advertising, analytics, TV viewing-data or device-maker reporting." -f $flaggedDevices.Count, $devices.Count)
  $verdictNote = 'This is common, and it is often covered by the device terms you accepted when you set it up. It is worth a look if you did not expect it. See the settings suggested below.'
} else {
  $verdict = ("None of the {0} devices looked up a service on Kebera's list." -f $devices.Count)
  $verdictNote = "That is a good sign, but it does not prove nothing is sent: the list is short, and a device that uses its own DNS server would not appear in this log."
}

$nightNotes = @()
foreach ($dv in $flaggedDevices) {
  if ($dv.FlaggedNight -gt 0) {
    $nightNotes += ('{0} looked up listed services {1} times between 00:00 and 05:59, when it may have been off or on standby.' -f $dv.Label, $dv.FlaggedNight)
  }
}

# ---------------------------------------------------------------- console summary
Step 'Result'
Say $verdict 'White'
foreach ($n in $nightNotes) { Say ('  ' + $n) 'Yellow' }
Write-Host ''
foreach ($dv in $devices) {
  $line = ("  {0,-36} {1,6} lookups, {2,5} to listed services" -f $dv.Label, $dv.Total, $dv.Flagged)
  if ($dv.Flagged -gt 0) { Say $line 'Yellow' } else { Say $line 'Gray' }
}

# ---------------------------------------------------------------- report text
$advice = @(
  "TVs: open the TV's settings and look for 'viewing information', 'automatic content recognition (ACR)', 'interest-based ads', 'personalised advertising' or 'smart services'. Switch off what you don't want. The names differ by brand.",
  'Put TVs, cameras and smart plugs on a guest Wi-Fi network. They still reach the internet, but they cannot see your laptops and phones.',
  'Cameras: if you do not need remote viewing, turn off cloud or remote access in the camera app. Change the camera''s own password from the default, check who the camera is shared with, and update its firmware.',
  'Phones: ad and analytics lookups from apps are normal. Use your phone''s privacy settings to limit ad tracking and remove the advertising ID.',
  'Blocking: a DNS filter (AdGuard Home, Pi-hole or NextDNS) can block these services for the whole network. Block one at a time, because some apps stop working when a service they expect is blocked.',
  'If a device contacts services you cannot explain, check the maker''s website, update its firmware, change its passwords, and if you are still unsure, factory-reset it and set it up again.'
)
$limits = @(
  'Kebera sees which names were looked up, not what was sent. Almost all traffic is encrypted, so the content cannot be read, and Kebera does not try.',
  'Devices that use their own DNS server (or encrypted DNS) do not appear in router or DNS-filter logs.',
  "The list of services is short and community-maintained. A service that is not on it may still collect data.",
  'A short log can miss things that happen rarely. Use a log that covers a day or more, including a night.',
  'A lookup to a listed service shows contact, not harm. Most of this is the normal business model of cheap smart TVs and free apps.'
)

function Clean-Cell([string]$s) { return ($s -replace '\|', '/') }
$stamp = Get-Date -Format 'yyyy-MM-dd HH:mm'
$range = ''
if ($haveTimes) { $range = ('{0} to {1}' -f $first.ToString('yyyy-MM-dd HH:mm'), $last.ToString('yyyy-MM-dd HH:mm')) }

$md = New-Object System.Text.StringBuilder
function M([string]$t = '') { [void]$md.AppendLine($t) }
M '# Kebera device privacy check'
M ''
M ("Generated {0} by Kebera {1}. Source: {2} ({3} lookups from {4} devices{5})." -f $stamp, $Version, (Split-Path -Leaf $LogFile), $parsed, $devices.Count, $(if ($range) { ', ' + $range } else { '' }))
M ''
M '## Summary'
M ''
M ('**' + $verdict + '**')
M ''
M $verdictNote
if ($nightNotes.Count -gt 0) {
  M ''
  M '**Worth noticing**'
  M ''
  foreach ($n in $nightNotes) { M ('- ' + $n) }
}
M ''
M '## Devices'
M ''
M '| Device | Lookups | To listed services | At night (00:00-05:59) |'
M '|---|---|---|---|'
foreach ($dv in $devices) {
  $nightCell = 'not known'
  if ($dv.Timed -gt 0) { $nightCell = ('{0} lookups' -f $dv.Night); if ($dv.FlaggedNight -gt 0) { $nightCell += (', {0} to listed services' -f $dv.FlaggedNight) } }
  M ('| {0} | {1} | {2} | {3} |' -f (Clean-Cell $dv.Label), $dv.Total, $dv.Flagged, $nightCell)
}
M ''
M '## Details'
M ''
M 'Only services on Kebera''s list are shown. Your other lookups are counted but not listed.'
M ''
$detailCount = 0
foreach ($dv in $devices) {
  if ($dv.Hits.Count -eq 0) { continue }
  $detailCount++
  M ('### ' + (Clean-Cell $dv.Label))
  M ''
  M '| Service | What it is | Kind | Lookups |'
  M '|---|---|---|---|'
  $rows = @($dv.Hits.Values | Sort-Object -Property @{ Expression = { $_.n }; Descending = $true })
  foreach ($h in $rows) {
    M ('| {0} | {1}: {2} | {3} | {4} |' -f $h.domain, (Clean-Cell $h.vendor), (Clean-Cell $h.note), $KindLabel[$h.category], $h.n)
  }
  M ''
}
if ($detailCount -eq 0) { M 'No device looked up a listed service.'; M '' }
M '## What you can do'
M ''
foreach ($a in $advice) { M ('- ' + $a) }
M ''
M '## What this does not tell you'
M ''
foreach ($l in $limits) { M ('- ' + $l) }
M ''
M '---'
M 'Generated by Kebera (read-only, open source). This report lists only services on Kebera''s list, never your normal browsing. Check it before sharing, because device names can identify people.'
M ''
M 'Kebera is community-built. Network, telecom and fibre engineers, technicians and translators: help make it better at https://github.com/kazibwefrancis/Kebera'

function Esc([string]$s) { return [System.Net.WebUtility]::HtmlEncode($s) }
$hb = New-Object System.Text.StringBuilder
function W([string]$t = '') { [void]$hb.AppendLine($t) }
W '<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
W '<title>Kebera device privacy check</title>'
W '<style>body{font:16px/1.55 system-ui,Segoe UI,Arial,sans-serif;max-width:860px;margin:0 auto;padding:24px 18px;color:#14161b;background:#fff}'
W 'h1{margin:0 0 4px}h2{margin-top:32px;border-bottom:3px solid #f5c400;padding-bottom:4px}h3{margin:24px 0 6px}'
W 'table{border-collapse:collapse;width:100%;margin:8px 0;font-size:15px}th,td{text-align:left;padding:7px 10px;border-bottom:1px solid #e3e3e3;vertical-align:top}th{background:#f6f6f6}'
W '.verdict{background:#fff8d6;border-left:5px solid #f5c400;padding:14px 16px;border-radius:6px}.small{color:#555;font-size:14px}'
W '.stripe{height:5px;background:linear-gradient(90deg,#000 33%,#f5c400 33% 66%,#d62828 66%)}</style></head><body>'
W '<div class="stripe"></div>'
W '<h1>Kebera device privacy check</h1>'
W ('<p class="small">Generated {0} by Kebera {1}. Source: {2} ({3} lookups from {4} devices{5}).</p>' -f (Esc $stamp), (Esc $Version), (Esc (Split-Path -Leaf $LogFile)), $parsed, $devices.Count, $(if ($range) { ', ' + (Esc $range) } else { '' }))
W '<h2>Summary</h2>'
W ('<div class="verdict"><b>{0}</b><br>{1}</div>' -f (Esc $verdict), (Esc $verdictNote))
if ($nightNotes.Count -gt 0) {
  W '<p><b>Worth noticing</b></p><ul>'
  foreach ($n in $nightNotes) { W ('<li>' + (Esc $n) + '</li>') }
  W '</ul>'
}
W '<h2>Devices</h2><table><tr><th>Device</th><th>Lookups</th><th>To listed services</th><th>At night (00:00-05:59)</th></tr>'
foreach ($dv in $devices) {
  $nightCell = 'not known'
  if ($dv.Timed -gt 0) { $nightCell = ('{0} lookups' -f $dv.Night); if ($dv.FlaggedNight -gt 0) { $nightCell += (', {0} to listed services' -f $dv.FlaggedNight) } }
  W ('<tr><td>{0}</td><td>{1}</td><td>{2}</td><td>{3}</td></tr>' -f (Esc $dv.Label), $dv.Total, $dv.Flagged, (Esc $nightCell))
}
W '</table>'
W '<h2>Details</h2><p class="small">Only services on Kebera''s list are shown. Your other lookups are counted but not listed.</p>'
if ($detailCount -eq 0) { W '<p>No device looked up a listed service.</p>' }
foreach ($dv in $devices) {
  if ($dv.Hits.Count -eq 0) { continue }
  W ('<h3>{0}</h3><table><tr><th>Service</th><th>What it is</th><th>Kind</th><th>Lookups</th></tr>' -f (Esc $dv.Label))
  $rows = @($dv.Hits.Values | Sort-Object -Property @{ Expression = { $_.n }; Descending = $true })
  foreach ($x in $rows) {
    W ('<tr><td>{0}</td><td>{1}: {2}</td><td>{3}</td><td>{4}</td></tr>' -f (Esc $x.domain), (Esc $x.vendor), (Esc $x.note), (Esc $KindLabel[$x.category]), $x.n)
  }
  W '</table>'
}
W '<h2>What you can do</h2><ul>'
foreach ($a in $advice) { W ('<li>' + (Esc $a) + '</li>') }
W '</ul><h2>What this does not tell you</h2><ul>'
foreach ($l in $limits) { W ('<li>' + (Esc $l) + '</li>') }
W '</ul><hr><p class="small">Generated by Kebera (read-only, open source). This report lists only services on Kebera''s list, never your normal browsing. Check it before sharing, because device names can identify people.</p>'
W '<p class="small">Kebera is community-built. Network, telecom and fibre engineers, technicians and translators: help make it better at <a href="https://github.com/kazibwefrancis/Kebera">github.com/kazibwefrancis/Kebera</a></p>'
W '</body></html>'

# ---------------------------------------------------------------- save
if (-not $OutDir) { $OutDir = Join-Path $RepoRoot ('reports\privacy_' + (Get-Date -Format 'yyyy-MM-dd_HHmm')) }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$mdPath   = Join-Path $OutDir 'privacy-report.md'
$htmlPath = Join-Path $OutDir 'privacy-report.html'
$md.ToString() | Out-File -Encoding utf8 $mdPath
$hb.ToString() | Out-File -Encoding utf8 $htmlPath

Step 'Saved'
Say "    $htmlPath"
Say "    $mdPath"
Say '    The report lists only services on the list, never your normal browsing. Check it before sharing.'
if (-not $NoOpen) { try { Start-Process $htmlPath } catch { } }
