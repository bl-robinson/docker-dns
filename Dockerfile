# Pinned to BIND 9.21.27 (dev line; contains all known CVE fixes as of 2026-12-15).
# ISC publishes no patch tags — bump this digest deliberately to pick up newer dev images.
FROM internetsystemsconsortium/bind9:9.21@sha256:0fb42b0e9fd017d396d77ad5a9302dcf1087601a4792681906e8e0897df127b2
# Ensure permissions are correct for BIND user (usually 'bind')
COPY config/named.conf /etc/bind/
COPY config/db.home.blrobinson.uk /etc/bind/
COPY config/db.blrobinson.uk /etc/bind/
COPY config/db.rev.0.0.10.in-addr.arpa /etc/bind/
COPY config/db.rev.2.0.10.in-addr.arpa /etc/bind/
COPY config/db.rev.3.0.10.in-addr.arpa /etc/bind/
COPY config/db.2a06_61c2_27ae.rev /etc/bind/

