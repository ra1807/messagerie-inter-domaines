#!/bin/sh
postconf -F '*/*/chroot = n'
postconf -M 'submission/inet = submission inet n - n - - smtpd'
postconf -P 'submission/inet/syslog_name = postfix/submission'
postconf -P 'submission/inet/smtpd_tls_security_level = encrypt'
postconf -P 'submission/inet/smtpd_tls_auth_only = yes'
postconf -P 'submission/inet/smtpd_sasl_auth_enable = yes'
postconf -P 'submission/inet/smtpd_client_restrictions = permit_sasl_authenticated,reject'
postconf -P 'submission/inet/smtpd_relay_restrictions = permit_sasl_authenticated,reject'

# Filtrage avant acceptation : le port 25 confie chaque message à Amavis
postconf -P 'smtp/inet/smtpd_proxy_filter = [127.0.0.1]:10024'
postconf -P 'smtp/inet/smtpd_proxy_timeout = 180s'

# Réinjection : Amavis rend le message sain à Postfix sur 127.0.0.1:10025
postconf -M '127.0.0.1:10025/inet = 127.0.0.1:10025 inet n - n - - smtpd'
postconf -P '127.0.0.1:10025/inet/smtpd_authorized_xforward_hosts = 127.0.0.0/8'
postconf -P '127.0.0.1:10025/inet/smtpd_proxy_filter ='
postconf -P '127.0.0.1:10025/inet/smtpd_client_restrictions ='
postconf -P '127.0.0.1:10025/inet/smtpd_relay_restrictions = permit_mynetworks,reject'
