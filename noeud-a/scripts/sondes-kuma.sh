#!/usr/bin/env bash
# Envoie à Uptime Kuma l'état de trois sondes locales (moniteurs de type Push).
set -u
cd "$(dirname "$0")/.."
set -a; source .env; set +a
source secrets/kuma-push.env
OWN_IP=$TS_IP_A        # côté B : OWN_IP=$TS_IP_B
KUMA=http://$OWN_IP:3001/api/push

push() { curl -fsS -m 10 -G "$KUMA/$1" --data-urlencode "status=$2" --data-urlencode "msg=$3" > /dev/null; }

# 1. Certificat du serveur : jours restants avant expiration
fin=$(openssl x509 -enddate -noout -in secrets/mail/mail.crt | cut -d= -f2)
jours=$(( ( $(date -d "$fin" +%s) - $(date +%s) ) / 86400 ))
if [ $jours -gt 14 ]; then push $TOKEN_CERT up "certificat valide encore $jours jours"; else push $TOKEN_CERT down "certificat expire dans $jours jours"; fi

# 2. File d'attente Postfix : nombre de messages en attente
n=$(docker compose exec -T mail sh -c 'find /var/spool/postfix/active /var/spool/postfix/deferred /var/spool/postfix/incoming -type f | wc -l' | tr -d '\r')
n=${n:-999}
if [ $n -le 20 ]; then push $TOKEN_FILE up "file Postfix : $n message(s)"; else push $TOKEN_FILE down "file Postfix : $n messages en attente"; fi

# 3. ClamAV : démon actif et signatures récentes
if docker compose exec -T mail test -S /var/run/clamav/clamd.ctl; then
  ts=$(docker compose exec -T mail sh -c 'stat -c %Y /var/lib/clamav/daily.c*d | head -1' | tr -d '\r')
  age=$(( ( $(date +%s) - ${ts:-0} ) / 86400 ))
  if [ $age -le 30 ]; then push $TOKEN_CLAMAV up "clamd actif, signatures de $age jours"; else push $TOKEN_CLAMAV down "signatures vieilles de $age jours : reconstruire l'image"; fi
else
  push $TOKEN_CLAMAV down 'clamd ne répond pas'
fi
