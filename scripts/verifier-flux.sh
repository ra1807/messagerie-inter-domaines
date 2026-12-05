#!/usr/bin/env bash
set -a; source "$(dirname "$0")/../.env"; set +a
nc -zv -w 5 "$TS_IP_A" 25
nc -zv -w 5 "$TS_IP_A" 53
