FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends postfix dovecot-core dovecot-imapd dovecot-lmtpd amavisd-new spamassassin spamc clamav-daemon clamav-freshclam file unzip supervisor netcat-openbsd ca-certificates && rm -rf /var/lib/apt/lists/*
RUN groupadd -g 5000 vmail && useradd -g vmail -u 5000 -d /var/vmail -s /usr/sbin/nologin vmail && mkdir -p /var/vmail && chown vmail:vmail /var/vmail
RUN usermod -aG amavis clamav
RUN freshclam
COPY supervisord.conf /etc/supervisor/conf.d/mail.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 25 587 993
CMD /entrypoint.sh
