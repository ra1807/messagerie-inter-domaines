#!/usr/bin/env bash
# Affiche tailscale status en masquant les adresses e-mail des comptes
tailscale status | sed -E 's/[A-Za-z0-9._+-]+@/compte-masque/'
