FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends bind9 bind9-utils bind9-dnsutils && rm -rf /var/lib/apt/lists/*
EXPOSE 53/tcp 53/udp
CMD named -g -u bind -c /etc/bind/named.conf
