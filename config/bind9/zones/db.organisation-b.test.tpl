$TTL 300
@ IN SOA ns1.organisation-b.test. admin.organisation-b.test. (
    2026120401 ; numéro de série : à incrémenter à chaque modification
    3600 ; refresh
    900 ; retry
    604800 ; expire
    300 ) ; TTL négatif
    IN NS ns1.organisation-b.test.
    IN MX 10 mail.organisation-b.test.
ns1 IN A ${TS_IP_B}
mail IN A ${TS_IP_B}
