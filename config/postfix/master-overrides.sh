#!/bin/sh
postconf -F '*/*/chroot = n'
postconf -M 'submission/inet = submission inet n - n - - smtpd'
postconf -P 'submission/inet/syslog_name = postfix/submission'
postconf -P 'submission/inet/smtpd_tls_security_level = encrypt'
postconf -P 'submission/inet/smtpd_tls_auth_only = yes'
postconf -P 'submission/inet/smtpd_sasl_auth_enable = yes'
postconf -P 'submission/inet/smtpd_client_restrictions = permit_sasl_authenticated,reject'
postconf -P 'submission/inet/smtpd_relay_restrictions = permit_sasl_authenticated,reject'
