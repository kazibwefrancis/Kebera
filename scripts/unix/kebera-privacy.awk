# Kebera device privacy check for macOS and Linux: the analysis part.
# Run it through kebera-privacy.sh, not directly.
#
# KEBERA IS NOT A HACKING TOOL. This program reads ONE DNS log file and the list
# data/known-domains.csv. It makes no network connections, runs no other programs,
# captures no traffic and changes nothing. It prints a summary and writes a report
# that lists only services on the list, never normal browsing.
#
# Plain POSIX awk (works with the awk that ships with macOS and Linux).
# Keep it that way: no gawk-only functions, no {n} repeats in regular expressions.
#
# Variables passed with -v: known (list file), devnames ("ip=Name,ip=Name"),
# mdfile (report to write), stamp, version, srcname, tzoff (minutes from UTC).

function trim(s) { gsub(/^[ \t\r]+|[ \t\r]+$/, "", s); return s }

function csvsplit(line, out,    n, i, c, cur, inq, len) {
  n = 0; cur = ""; inq = 0; len = length(line)
  for (i = 1; i <= len; i++) {
    c = substr(line, i, 1)
    if (c == "\"") { inq = !inq }
    else if (c == "," && !inq) { n++; out[n] = cur; cur = "" }
    else { cur = cur c }
  }
  n++; out[n] = cur
  return n
}

function hdrfind(n, h, list,    i) {
  for (i = 1; i <= n; i++) if (index("," list ",", "," h[i] ",") > 0) return i
  return 0
}

function jget(s, key,    pat, v) {
  pat = "\"" key "\" *: *\"[^\"]*\""
  if (match(s, pat)) {
    v = substr(s, RSTART, RLENGTH)
    sub(/^"[^"]*" *: *"/, "", v)
    sub(/"$/, "", v)
    return v
  }
  return ""
}

# Hour of day (0-23) in this computer's local time, or -1 if the time can't be read.
function hour_of(ts,    h, m, rest, s, sign, digits, off, hasoff, mins) {
  ts = trim(ts)
  if (!match(ts, /[0-9][0-9]:[0-9][0-9]/)) return -1
  h = substr(ts, RSTART, 2) + 0
  m = substr(ts, RSTART + 3, 2) + 0
  rest = substr(ts, RSTART + RLENGTH)
  hasoff = 0; off = 0
  if (rest ~ /Z$/) { hasoff = 1 }
  else if (match(rest, /[+-][0-9][0-9]:?[0-9][0-9]$/)) {
    s = substr(rest, RSTART)
    sign = (substr(s, 1, 1) == "-") ? -1 : 1
    digits = s; gsub(/[^0-9]/, "", digits)
    off = sign * (substr(digits, 1, 2) * 60 + substr(digits, 3, 2))
    hasoff = 1
  }
  if (hasoff) {
    mins = h * 60 + m - off + tzoff
    mins = ((mins % 1440) + 1440) % 1440
    return int(mins / 60)
  }
  return h
}

function findknown(d,    parts, n, i, j, cand, res) {
  if (d in cache) return cache[d]
  n = split(d, parts, ".")
  res = ""
  for (i = 1; i <= n - 1; i++) {
    cand = parts[i]
    for (j = i + 1; j <= n; j++) cand = cand "." parts[j]
    if (cand in kcat) { res = cand; break }
  }
  cache[d] = res
  return res
}

function label(id) {
  if (id in nmap) return nmap[id] " (" id ")"
  if ((id in dname) && dname[id] != id) return dname[id] " (" id ")"
  return id
}

function kind(c) {
  if (c == "tv-viewing-data") return "TV viewing data"
  if (c == "advertising") return "Advertising"
  if (c == "analytics") return "Analytics or crash reporting"
  if (c == "vendor-telemetry") return "Maker's usage reporting"
  if (c == "device-cloud") return "Maker's cloud service (usually needed)"
  return c
}

function cell(s) { gsub(/\|/, "/", s); return s }

BEGIN {
  failed = 0
  nk = 0
  while ((getline line < known) > 0) {
    gsub(/\r/, "", line)
    if (line == "" || line ~ /^domain,/) continue
    n = split(line, f, ",")
    d = tolower(trim(f[1]))
    if (d == "") continue
    kcat[d] = trim(f[2]); kvendor[d] = trim(f[3]); knote[d] = trim(f[4])
    nk++
  }
  close(known)
  if (nk == 0) {
    print "Kebera's list of services is missing or empty: " known > "/dev/stderr"
    failed = 2
    exit 2
  }
  nn = split(devnames, np, ",")
  for (i = 1; i <= nn; i++) {
    eq = index(np[i], "=")
    if (eq > 1) nmap[trim(substr(np[i], 1, eq - 1))] = trim(substr(np[i], eq + 1))
  }
  colDomain = 0; colClient = 0; colName = 0; colTime = 0
  nonempty = 0; parsed = 0; nclients = 0; first = ""; last = ""
}

{
  line = $0; gsub(/\r/, "", line); line = trim(line)
  if (line == "") next
  nonempty++
  domain = ""; client = ""; namecol = ""; ts = ""

  if (substr(line, 1, 1) == "{") {
    domain = jget(line, "QH"); client = jget(line, "IP"); ts = jget(line, "T")
  }
  else if (match(line, /query\[[A-Za-z0-9]+\] +[^ ]+ +from +[^ ]+/)) {
    seg = substr(line, RSTART, RLENGTH)
    n = split(seg, p, " ")
    domain = p[2]; client = p[n]
    if (match(line, /^[A-Za-z][A-Za-z][A-Za-z] +[0-9]+ +[0-9][0-9]:[0-9][0-9]:[0-9][0-9]/)) ts = substr(line, RSTART, RLENGTH)
  }
  else if (index(line, ",") > 0) {
    n = csvsplit(line, f)
    if (colDomain == 0) {
      for (i = 1; i <= n; i++) h[i] = tolower(trim(f[i]))
      cd = hdrfind(n, h, "domain,query,name,host,qname,hostname,question,request")
      cc = hdrfind(n, h, "client_ip,client,clientip,ip,source,src,device_ip")
      cn = hdrfind(n, h, "device_name,devicename,client_name,clientname")
      if (cd > 0 && (cc > 0 || cn > 0)) {
        colDomain = cd; colClient = cc; colName = cn
        colTime = hdrfind(n, h, "timestamp,time,date,datetime,t")
        nonempty--
      }
      next
    }
    need = colDomain
    if (colClient > need) need = colClient
    if (colName > need) need = colName
    if (colTime > need) need = colTime
    if (n < need) next
    domain = trim(f[colDomain])
    if (colClient > 0) client = trim(f[colClient])
    if (colName > 0) namecol = trim(f[colName])
    if (colTime > 0) ts = trim(f[colTime])
    if (client == "" && namecol != "") client = namecol
  }

  if (domain == "" || client == "") next
  d = tolower(domain); sub(/\.+$/, "", d)
  if (index(d, ".") == 0) next
  parsed++
  if (namecol != "" && !(client in dname)) dname[client] = namecol
  if (!(client in seen)) { seen[client] = 1; nclients++; clist[nclients] = client }
  total[client]++

  night = 0
  hr = hour_of(ts)
  if (hr >= 0) {
    timed[client]++
    if (hr < 6) { nightc[client]++; night = 1 }
    t16 = substr(trim(ts), 1, 16); gsub(/T/, " ", t16)
    if (trim(ts) ~ /^[0-9][0-9][0-9][0-9]-/) {
      if (first == "" || t16 < first) first = t16
      if (last == "" || t16 > last) last = t16
    } else {
      if (first == "") first = t16
      last = t16
    }
  }

  key = findknown(d)
  if (key != "") {
    hk = client SUBSEP key
    if (!(hk in hn)) { hn[hk] = 0; hnight[hk] = 0; hl[client] = hl[client] key " "; hcount[client]++ }
    hn[hk]++
    if (night) hnight[hk]++
  }
}

END {
  if (failed) exit failed
  if (parsed == 0) exit 3

  skipped = nonempty - parsed
  printf "    %d lookups from %d devices\n", parsed, nclients
  if (skipped > 0) printf "    %d lines were skipped (headers or layouts Kebera does not recognise)\n", skipped
  if (first != "") printf "    covering %s to %s\n", first, last

  # per-device summary
  for (i = 1; i <= nclients; i++) {
    c = clist[i]; fl = 0; fd = 0; inf = 0; fn = 0
    n = split(hl[c], ks, " ")
    for (j = 1; j <= n; j++) {
      hk = c SUBSEP ks[j]
      if (kcat[ks[j]] == "device-cloud") inf += hn[hk]
      else { fl += hn[hk]; fd++; fn += hnight[hk] }
    }
    flagged[c] = fl; flagnight[c] = fn
    if (fl > 0) nflagged++
  }

  # order: most flagged lookups first, then most lookups
  for (i = 1; i <= nclients; i++) ord[i] = clist[i]
  for (i = 2; i <= nclients; i++) {
    v = ord[i]; j = i - 1
    while (j >= 1 && (flagged[ord[j]] < flagged[v] || (flagged[ord[j]] == flagged[v] && total[ord[j]] < total[v]))) { ord[j + 1] = ord[j]; j-- }
    ord[j + 1] = v
  }

  if (nflagged > 0) {
    verdict = nflagged " of " nclients " devices looked up services on Kebera's list of advertising, analytics, TV viewing-data or device-maker reporting."
    vnote = "This is common, and it is often covered by the device terms you accepted when you set it up. It is worth a look if you did not expect it. See the settings suggested below."
  } else {
    verdict = "None of the " nclients " devices looked up a service on Kebera's list."
    vnote = "That is a good sign, but it does not prove nothing is sent: the list is short, and a device that uses its own DNS server would not appear in this log."
  }
  nnotes = 0
  for (i = 1; i <= nclients; i++) {
    c = ord[i]
    if (flagnight[c] > 0) { nnotes++; notes[nnotes] = label(c) " looked up listed services " flagnight[c] " times between 00:00 and 05:59, when it may have been off or on standby." }
  }

  # console
  printf "\n\033[36m==> Result\033[0m\n%s\n", verdict
  for (i = 1; i <= nnotes; i++) printf "  \033[33m%s\033[0m\n", notes[i]
  printf "\n"
  for (i = 1; i <= nclients; i++) {
    c = ord[i]
    if (flagged[c] > 0) printf "\033[33m"
    printf "  %-36s %6d lookups, %5d to listed services\n", label(c), total[c], flagged[c]
    if (flagged[c] > 0) printf "\033[0m"
  }

  # report
  o = mdfile
  print "# Kebera device privacy check" > o
  print "" > o
  rng = ""; if (first != "") rng = ", " first " to " last
  print "Generated " stamp " by Kebera " version ". Source: " srcname " (" parsed " lookups from " nclients " devices" rng ")." > o
  print "" > o
  print "## Summary" > o
  print "" > o
  print "**" verdict "**" > o
  print "" > o
  print vnote > o
  if (nnotes > 0) {
    print "" > o
    print "**Worth noticing**" > o
    print "" > o
    for (i = 1; i <= nnotes; i++) print "- " notes[i] > o
  }
  print "" > o
  print "## Devices" > o
  print "" > o
  print "| Device | Lookups | To listed services | At night (00:00-05:59) |" > o
  print "|---|---|---|---|" > o
  for (i = 1; i <= nclients; i++) {
    c = ord[i]
    ncell = "not known"
    if (timed[c] > 0) {
      ncell = nightc[c] + 0 " lookups"
      if (flagnight[c] > 0) ncell = ncell ", " flagnight[c] " to listed services"
    }
    print "| " cell(label(c)) " | " total[c] " | " flagged[c] " | " ncell " |" > o
  }
  print "" > o
  print "## Details" > o
  print "" > o
  print "Only services on Kebera's list are shown. Your other lookups are counted but not listed." > o
  print "" > o
  ndetail = 0
  for (i = 1; i <= nclients; i++) {
    c = ord[i]
    if (hcount[c] == 0) continue
    ndetail++
    print "### " cell(label(c)) > o
    print "" > o
    print "| Service | What it is | Kind | Lookups |" > o
    print "|---|---|---|---|" > o
    n = split(hl[c], ks, " ")
    for (a = 2; a <= n; a++) {
      v = ks[a]; b = a - 1
      while (b >= 1 && hn[c SUBSEP ks[b]] < hn[c SUBSEP v]) { ks[b + 1] = ks[b]; b-- }
      ks[b + 1] = v
    }
    for (a = 1; a <= n; a++) {
      k = ks[a]
      print "| " k " | " cell(kvendor[k]) ": " cell(knote[k]) " | " kind(kcat[k]) " | " hn[c SUBSEP k] " |" > o
    }
    print "" > o
  }
  if (ndetail == 0) { print "No device looked up a listed service." > o; print "" > o }
  print "## What you can do" > o
  print "" > o
  print "- TVs: open the TV's settings and look for 'viewing information', 'automatic content recognition (ACR)', 'interest-based ads', 'personalised advertising' or 'smart services'. Switch off what you don't want. The names differ by brand." > o
  print "- Put TVs, cameras and smart plugs on a guest Wi-Fi network. They still reach the internet, but they cannot see your laptops and phones." > o
  print "- Cameras: if you do not need remote viewing, turn off cloud or remote access in the camera app. Change the camera's own password from the default, check who the camera is shared with, and update its firmware." > o
  print "- Phones: ad and analytics lookups from apps are normal. Use your phone's privacy settings to limit ad tracking and remove the advertising ID." > o
  print "- Blocking: a DNS filter (AdGuard Home, Pi-hole or NextDNS) can block these services for the whole network. Block one at a time, because some apps stop working when a service they expect is blocked." > o
  print "- If a device contacts services you cannot explain, check the maker's website, update its firmware, change its passwords, and if you are still unsure, factory-reset it and set it up again." > o
  print "" > o
  print "## What this does not tell you" > o
  print "" > o
  print "- Kebera sees which names were looked up, not what was sent. Almost all traffic is encrypted, so the content cannot be read, and Kebera does not try." > o
  print "- Devices that use their own DNS server (or encrypted DNS) do not appear in router or DNS-filter logs." > o
  print "- The list of services is short and community-maintained. A service that is not on it may still collect data." > o
  print "- A short log can miss things that happen rarely. Use a log that covers a day or more, including a night." > o
  print "- A lookup to a listed service shows contact, not harm. Most of this is the normal business model of cheap smart TVs and free apps." > o
  print "" > o
  print "---" > o
  print "Generated by Kebera (read-only, open source). This report lists only services on Kebera's list, never your normal browsing. Check it before sharing, because device names can identify people." > o
  print "" > o
  print "Kebera is community-built. Network, telecom and fibre engineers, technicians and translators: help make it better at https://github.com/kazibwefrancis/Kebera" > o
  close(o)
  exit 0
}
