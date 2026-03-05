#!/bin/bash
# =============================================================
# snmp-test.sh
# Verifies SNMP v2c connectivity from Zabbix server to pfSense
# Usage: bash snmp-test.sh [pfsense-ip]
# =============================================================

PFSENSE_IP="${1:-192.168.1.1}"
COMMUNITY="public"

echo "========================================"
echo " SNMP v2c Test -> pfSense @ $PFSENSE_IP"
echo "========================================"

# Check if snmpwalk is installed
if ! command -v snmpwalk &>/dev/null; then
    echo "[!] snmpwalk not found. Installing net-snmp-utils..."
    apt-get install -y snmp snmp-mibs-downloader 2>/dev/null || \
    yum install -y net-snmp-utils 2>/dev/null
fi

echo ""
echo "[*] System info (SNMPv2-MIB::system):"
snmpwalk -v2c -c "$COMMUNITY" "$PFSENSE_IP" system

echo ""
echo "[*] Interface table:"
snmpwalk -v2c -c "$COMMUNITY" "$PFSENSE_IP" ifTable | head -40

echo ""
echo "[*] BEGEMOT-PF-MIB (pfSense firewall):"
snmpwalk -v2c -c "$COMMUNITY" "$PFSENSE_IP" .1.3.6.1.4.1.12325.1.200 2>/dev/null | head -30

echo ""
echo "[*] Full system dump -> pfsense-box.txt"
snmpwalk -v2c -c "$COMMUNITY" "$PFSENSE_IP" system > pfsense-box.txt
echo "[+] Saved to pfsense-box.txt"
