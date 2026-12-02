#!/usr/bin/env bash
# Kebera device privacy check for macOS and Linux (beta): which companies do the
# devices on YOUR network contact?
#
# KEBERA IS NOT A HACKING TOOL. Use this only on a network you own or run, and tell
# the people who live there. See ACCEPTABLE_USE.md.
#
# Usage:  bash scripts/unix/kebera-privacy.sh [LOGFILE] [--names "ip=Name,ip=Name"] [--out DIR] [--no-open]
#
# Reads ONE DNS log file that you give it (AdGuard Home querylog.json, dnsmasq /
# Pi-hole log lines, or a CSV with a domain column and a client column, such as a
# NextDNS download) and compares the names in it with data/known-domains.csv.
# It makes NO network connections, captures NO traffic and changes nothing.
# The report lists only services on the list, never your normal browsing.
# See docs/devices-phoning-home.md. The analysis is in kebera-privacy.awk.

set -u
VERSION="0.2.0"
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
OS="$(uname -s)"

LOGFILE=""; NAMES=""; OUTDIR=""; OPEN=1
while [ $# -gt 0 ]; do
  case "$1" in
    --log)     LOGFILE="${2:-}"; shift ;;
    --names)   NAMES="${2:-}"; shift ;;
    --out)     OUTDIR="${2:-}"; shift ;;
    --no-open) OPEN=0 ;;
    -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
    -*)        echo "Unknown option: $1 (try --help)"; exit 1 ;;
    *)         LOGFILE="$1" ;;
  esac
  shift
done

printf '\033[1mKebera %s - device privacy check (reads one file, works offline, beta for macOS/Linux)\033[0m\n' "$VERSION"
printf '\033[33mKebera is NOT a hacking tool. Use it only on your own network, and tell the people who live there.\033[0m\n'
echo "This check makes no network connections and changes nothing. Your log stays on this computer."

# ---------------------------------------------------------------- input
if [ -z "$LOGFILE" ]; then
  echo
  echo "Drag your DNS log file into this window (or type its path), then press Enter."
  printf 'Log file: '
  IFS= read -r LOGFILE
fi
# Clean up what drag-and-drop adds: backslash-escaped spaces, quotes, trailing spaces.
LOGFILE="$(printf '%s' "$LOGFILE" | sed -e 's/\\\(.\)/\1/g' -e "s/^[[:space:]]*['\"]//" -e "s/['\"][[:space:]]*\$//" -e 's/[[:space:]]*$//')"
case "$LOGFILE" in "~/"*) LOGFILE="$HOME/${LOGFILE#\~/}" ;; esac

if [ -z "$LOGFILE" ] || [ ! -f "$LOGFILE" ]; then
  printf '\033[31mKebera could not find that file. Check the path, or see docs/devices-phoning-home.md for how to get a DNS log.\033[0m\n'
  exit 1
fi
KNOWN="$ROOT/data/known-domains.csv"
if [ ! -f "$KNOWN" ]; then
  printf '\033[31mKebera'"'"'s list of services is missing (%s). Download Kebera again from github.com/kazibwefrancis/Kebera.\033[0m\n' "$KNOWN"
  exit 1
fi

# Minutes between this computer's local time and UTC (for logs that use UTC times).
Z="$(date +%z 2>/dev/null)"; TZMIN=0
case "$Z" in
  [+-][0-9][0-9][0-9][0-9])
    S=1; [ "${Z%"${Z#?}"}" = "-" ] && S=-1
    HH="${Z:1:2}"; MM="${Z:3:2}"
    TZMIN=$(( S * ( 10#$HH * 60 + 10#$MM ) )) ;;
esac

[ -z "$OUTDIR" ] && OUTDIR="$ROOT/reports/privacy_$(date +%Y-%m-%d_%H%M)"
mkdir -p "$OUTDIR" || { echo "Could not create $OUTDIR"; exit 1; }
REPORT="$OUTDIR/privacy-report.md"

printf '\n\033[36m==> Reading %s\033[0m\n' "$(basename "$LOGFILE")"
awk -v known="$KNOWN" -v devnames="$NAMES" -v mdfile="$REPORT" \
    -v stamp="$(date '+%Y-%m-%d %H:%M')" -v version="$VERSION" \
    -v srcname="$(basename "$LOGFILE")" -v tzoff="$TZMIN" \
    -f "$HERE/kebera-privacy.awk" "$LOGFILE"
RC=$?
if [ "$RC" = 3 ]; then
  printf '\033[31mKebera could not read any DNS lookups from that file.\033[0m\n'
  echo "Supported: AdGuard Home querylog.json, dnsmasq / Pi-hole log lines, or a CSV with a header row"
  echo "that has a domain column and a client column. See docs/devices-phoning-home.md."
  rmdir "$OUTDIR" 2>/dev/null
  exit 1
elif [ "$RC" != 0 ]; then
  printf '\033[31mSomething went wrong (code %s).\033[0m\n' "$RC"
  exit 1
fi

printf '\n\033[36m==> Saved\033[0m\n'
echo "    $REPORT"
echo "    The report lists only services on the list, never your normal browsing. Check it before sharing."
echo "    Open it with any text editor (on a Mac: right-click > Open With > TextEdit)."

if [ "$OPEN" = 1 ]; then
  if [ "$OS" = "Darwin" ]; then
    open "$OUTDIR" 2>/dev/null
  elif command -v xdg-open >/dev/null 2>&1 && [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
    xdg-open "$OUTDIR" >/dev/null 2>&1 &
  fi
fi
