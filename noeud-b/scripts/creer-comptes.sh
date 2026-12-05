#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
umask 077
mkdir -p secrets
: > config/dovecot/users
: > secrets/comptes.txt
for u in carole dave; do
  mdp="$(openssl rand -base64 12)"
  hash="$(openssl passwd -6 "$mdp")"
  echo "${u}@organisation-b.test:{SHA512-CRYPT}${hash}::::::" >> config/dovecot/users
  echo "${u}@organisation-b.test ${mdp}" >> secrets/comptes.txt
done
echo 'Comptes créés. Mots de passe dans secrets/comptes.txt (non versionné).'
