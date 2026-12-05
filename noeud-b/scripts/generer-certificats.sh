#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
umask 077
mkdir -p secrets/ca secrets/mail certs

if [ ! -f secrets/ca/ca.key ]; then
  openssl genrsa -out secrets/ca/ca.key 4096
  openssl req -x509 -new -key secrets/ca/ca.key -sha256 -days 365 \
    -subj '/O=Laboratoire/CN=CA locale organisation-b.test' \
    -addext 'basicConstraints=critical,CA:TRUE' \
    -addext 'keyUsage=critical,keyCertSign,cRLSign' \
    -out certs/ca-b.crt
fi

openssl genrsa -out secrets/mail/mail.key 2048
openssl req -new -key secrets/mail/mail.key \
  -subj '/CN=mail.organisation-b.test' -out secrets/mail/mail.csr

cat > secrets/mail/san.ext <<'EXT'
subjectAltName=DNS:mail.organisation-b.test,DNS:ns1.organisation-b.test
basicConstraints=CA:FALSE
keyUsage=digitalSignature,keyEncipherment
extendedKeyUsage=serverAuth
EXT

openssl x509 -req -in secrets/mail/mail.csr -CA certs/ca-b.crt \
  -CAkey secrets/ca/ca.key -CAcreateserial -days 90 -sha256 \
  -extfile secrets/mail/san.ext -out secrets/mail/mail.crt

cat certs/ca-*.crt > secrets/mail/ca-bundle.crt
chmod 644 certs/*.crt secrets/mail/mail.crt secrets/mail/ca-bundle.crt
echo 'Certificats générés.'
