#!/usr/bin/env bash
# Usage : scripts/prouver.sh NOM-DE-LA-PREUVE commande arguments...
set -u
cd "$(dirname "$0")/.."
nom=$1; shift
{
  echo "# Date : $(date -Is)"
  echo "# Commande : $*"
  echo
  "$@" 2>&1
  rc=$?
  echo
  echo "# Code retour : $rc"
} | tee -a "preuves/${nom}.txt"
