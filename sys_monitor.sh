#!/bash/bin
#!/bin/bash

# ==============================================================================
# SCRIPT NAME: sys_monitor.sh
# DESCRIPTION: Automated System Health Checker with Desktop Alerting
# AUTHOR: DJ Ebiswags (Oracle)
# ==============================================================================

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
NC='\033[0m'

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
DESKTOP_PATH="$HOME/Desktop"
ALERT_FILE="$DESKTOP_PATH/ALERT_NETWORK_DOWN.txt"

echo -e "${YELLOW}====================================================${NC}"
echo -e "${YELLOW}      ORACLE SYSTEMS AUTOMATED HEALTH CHECK       ${NC}"
echo -e "${YELLOW}====================================================${NC}"

# 1. AUTOMATED DISK CHECK
echo -e "\n[+] Checking Storage Volumes..."
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$DISK_USAGE" -gt 80 ]; then
    echo -e "${RED}[ALERT] Storage is critical! Usage at: ${DISK_USAGE}%${NC}"
else
    echo -e "${GREEN}[OK] Storage looks solid. Usage at: ${DISK_USAGE}%${NC}"
fi

# 2. NETWORK ROUTING & GATEWAY CHECK WITH DESKTOP ALERTING
ROUTER_IP="192.168.1.1"
echo -e "\n[+] Pinging Core Local Gateway ($ROUTER_IP)..."

if ping -c 1 "$ROUTER_IP" > /dev/null 2>&1; then
    echo -e "${GREEN}[OK] Connection to gateway $ROUTER_IP is stable.${NC}"
    # If it was down before but came back up, remove the alert file cleanly
    [ -f "$ALERT_FILE" ] && rm "$ALERT_FILE"
else
    echo -e "${RED}[ERROR] Local Gateway unreachable! Triggering Desktop Alert...${NC}"
    echo -e "==================================================" > "$ALERT_FILE"
    echo -e "          CRITICAL INFRASTRUCTURE ALERT           " >> "$ALERT_FILE"
    echo -e "==================================================" >> "$ALERT_FILE"
    echo -e "TIMESTAMP      : $TIMESTAMP" >> "$ALERT_FILE"
    echo -e "DEVICE STATUS  : LOCAL GATEWAY DOWN ($ROUTER_IP)" >> "$ALERT_FILE"
    echo -e "DIAGNOSTIC     : Packet dropped. Check hardware routing or LAN link." >> "$ALERT_FILE"
fi

# 3. EXTERNAL INTERNET LATENCY CHECK
echo -e "\n[+] Testing DNS & External Latency (Cloudflare)..."
PING_RES=$(ping -c 3 1.1.1.1 2>/dev/null | tail -1 | awk -F '/' '{print $5}' | awk '{print $1}')

if [ -n "$PING_RES" ]; then
    echo -e "${GREEN}[OK] External network alive. Avg Latency: ${PING_RES}ms${NC}"
else
    echo -e "${RED}[CRITICAL] Internet connection is down!${NC}"
    # Append external outage data if the gateway didn't already catch it
    if [ ! -f "$ALERT_FILE" ]; then
        echo -e "TIMESTAMP      : $TIMESTAMP" > "$ALERT_FILE"
        echo -e "DEVICE STATUS  : WAN LINK DOWN (1.1.1.1)" >> "$ALERT_FILE"
    fi
fi

echo -e "\n${YELLOW}====================================================${NC}"
echo -e "${YELLOW}               HEALTH CHECK COMPLETE                ${NC}"
echo -e "${YELLOW}====================================================${NC}"
