#!/bin/bash
# =============================================================
# configure-zabbix-network.sh
# Sets static IP on eth1 (internal network) of Zabbix Appliance
# so it can reach pfSense LAN interface (192.168.1.1)
# =============================================================

IFACE="eth1"
STATIC_IP="192.168.1.10"
NETMASK="255.255.255.0"
GATEWAY="192.168.1.1"

echo "[*] Configuring $IFACE with static IP $STATIC_IP"

# Detect distro
if [ -f /etc/debian_version ]; then
    # Debian/Ubuntu style (Zabbix Appliance is Debian-based)
    NETCFG="/etc/network/interfaces.d/eth1.cfg"
    cat > "$NETCFG" <<EOF
auto $IFACE
iface $IFACE inet static
    address $STATIC_IP
    netmask $NETMASK
    gateway $GATEWAY
EOF
    ifdown $IFACE 2>/dev/null; ifup $IFACE
else
    # Fallback: ip command
    ip addr flush dev $IFACE
    ip addr add "${STATIC_IP}/24" dev $IFACE
    ip link set $IFACE up
fi

echo "[+] Done. New IP config:"
ip addr show $IFACE
