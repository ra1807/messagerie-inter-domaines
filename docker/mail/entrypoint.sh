#!/bin/sh
set -eu
install -o root -g root -m 644 /config/postfix/main.cf /etc/postfix/main.cf
install -o root -g root -m 644 /config/postfix/vmailbox /etc/postfix/vmailbox
install -o root -g root -m 644 /config/postfix/reseaux_autorises.cidr /etc/postfix/reseaux_autorises.cidr
install -o root -g root -m 644 /config/dovecot/dovecot.conf /etc/dovecot/dovecot.conf
install -o root -g dovecot -m 640 /config/dovecot/users /etc/dovecot/users
sh /config/postfix/master-overrides.sh
chown -R vmail:vmail /var/vmail
exec /usr/bin/supervisord -n -c /etc/supervisor/supervisord.conf
