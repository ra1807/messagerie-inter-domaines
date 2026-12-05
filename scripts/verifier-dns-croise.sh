#!/usr/bin/env bash
set -a; source "$(dirname "$0")/../.env"; set +a
for srv in "$TS_IP_B" "$TS_IP_A"; do
  echo "== serveur $srv"
  for d in organisation-a.test organisation-b.test; do
    dig @"$srv" "$d" NS +short
    dig @"$srv" "$d" MX +short
    dig @"$srv" "mail.$d" A +short
  done
done
