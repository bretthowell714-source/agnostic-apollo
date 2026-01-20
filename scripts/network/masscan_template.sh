#!/bin/bash
# Masscan Fast Port Scanning Template
# Usage: ./masscan_template.sh
# Note: Masscan requires root privileges
#
# FILL IN THE FOLLOWING PLACEHOLDERS:

TARGET="{{TARGET_IP}}"              # Target IP or range (e.g., 192.168.1.0/24, 10.0.0.0/8)
PORT_RANGE="{{PORT_RANGE}}"         # Port range (e.g., 1-65535, 80,443,8080)
RATE="{{RATE}}"                     # Packet rate (e.g., 1000, 10000) - be careful with high rates
OUTPUT_FILE="{{OUTPUT_FILE}}"       # Output file path (e.g., /tmp/masscan_results.txt)
INTERFACE="{{INTERFACE}}"           # Network interface (e.g., eth0, wlan0) - optional

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "[!] Masscan requires root privileges. Please run with sudo."
    exit 1
fi

# Masscan command
masscan $TARGET \
    -p$PORT_RANGE \
    --rate $RATE \
    -oL "$OUTPUT_FILE" \
    -oX "${OUTPUT_FILE}.xml" \
    -e $INTERFACE \
    --wait 0

echo "[+] Scan complete! Results saved to: $OUTPUT_FILE"

# Optional flags you can add:
# --banners           # Grab banners from services
# --exclude 192.168.1.1  # Exclude specific IP
# --source-ip <ip>    # Use specific source IP
# --source-port <port> # Use specific source port
# --router-ip <ip>    # Specify router IP
# --wait 10           # Seconds to wait after scan (default: 10)

# Example usage:
# TARGET="192.168.1.0/24"
# PORT_RANGE="1-65535"
# RATE="10000"
# OUTPUT_FILE="/tmp/masscan_full.txt"
# INTERFACE="eth0"
