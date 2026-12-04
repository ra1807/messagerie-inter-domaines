zone "organisation-b.test" {
type primary;
file "/etc/bind/zones/db.organisation-b.test";
allow-transfer { ${TS_IP_A}; };
also-notify { ${TS_IP_A}; };
};
zone "organisation-a.test" {
type secondary;
primaries { ${TS_IP_A}; };
file "/var/cache/bind/db.organisation-a.test";
};
