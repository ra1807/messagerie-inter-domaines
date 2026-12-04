#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
set -a; source .env; set +a
envsubst '${TS_IP_B}' < config/bind9/zones/db.organisation-b.test.tpl > config/bind9/zones/db.organisation-b.test
envsubst '${TS_IP_A} ${TS_IP_B}' < config/bind9/named.conf.local.tpl > config/bind9/named.conf.local
echo 'Configuration DNS générée.'
