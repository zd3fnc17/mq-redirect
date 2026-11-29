#!/bin/bash
# Check mq-list.txt the same way the nodes do, before pushing. Usage: ./check.sh [file]
# Exit 0 = nodes will accept it. Keep the awk program identical to list_valid() in remote-vps
# proxmox/scripts/mq-redirect.sh.
f=${1:-$(dirname "$0")/mq-list.txt}
awk '
  { sub(/#.*/, ""); gsub(/^[ \t]+|[ \t]+$/, "") }
  $0 == "" { next }
  /^\[[a-z0-9_-]+\]$/ { next }
  NF == 2 && $1 == "asn" && $2 ~ /^[0-9]+$/ { n++; next }
  NF == 2 && $1 == "cidr" && $2 ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+(\/[0-9]+)?$/ {
    k = split($2, a, "/"); split(a[1], o, ".")
    if (o[1] > 255 || o[2] > 255 || o[3] > 255 || o[4] > 255 || (k == 2 && (a[2] < 16 || a[2] > 32))) { bad = 1; exit }
    n++; next }
  NF == 2 && $1 == "host" && $2 ~ /^[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]+$/ { n++; next }
  { bad = 1; print "bad line " NR ": " $0 > "/dev/stderr"; exit }
  END { exit (bad || n < 1 || n > 300) }
' "$f" && echo "OK: nodes will accept $f" || { echo "REFUSED: nodes would keep their last good copy" >&2; exit 1; }
