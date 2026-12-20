#!/bin/bash
# disable annoying local dns stub
set -xeuo pipefail
sudo sed -i '/\(LLMNR\|MulticastDNS\|DNSStubListener\)=yes$/s/^#\(.*=\).*/\1no/' /etc/systemd/resolved.conf
exit 0
