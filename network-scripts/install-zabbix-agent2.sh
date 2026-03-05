#!/bin/bash
# =============================================================
# install-zabbix-agent2.sh
# Installs Zabbix Agent2 7.0 LTS on Ubuntu/Debian
# and configures it to report to Zabbix Server
# =============================================================

ZABBIX_SERVER_IP="192.168.1.10"   # Zabbix Appliance IP on intnet
ZABBIX_VERSION="7.0"
HOSTNAME=$(hostname)

echo "[*] Installing Zabbix Agent2 ${ZABBIX_VERSION} LTS..."

# Download and install Zabbix repo
wget -q https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest+ubuntu22.04_all.deb -O /tmp/zabbix-release.deb
dpkg -i /tmp/zabbix-release.deb
apt-get update -qq

# Install agent2 and net-snmp-utils
apt-get install -y zabbix-agent2 net-snmp snmp-mibs-downloader

# Configure Agent2
AGENT_CONF="/etc/zabbix/zabbix_agent2.conf"

sed -i "s/^Server=.*/Server=${ZABBIX_SERVER_IP}/" $AGENT_CONF
sed -i "s/^ServerActive=.*/ServerActive=${ZABBIX_SERVER_IP}/" $AGENT_CONF
sed -i "s/^Hostname=.*/Hostname=${HOSTNAME}/" $AGENT_CONF

# Enable and start
systemctl enable zabbix-agent2
systemctl restart zabbix-agent2

echo "[+] Zabbix Agent2 installed and running."
systemctl status zabbix-agent2 --no-pager
