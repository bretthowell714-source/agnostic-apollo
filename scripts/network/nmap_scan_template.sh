#!/bin/bash
# Nmap Network Scanning Template
# Usage: ./nmap_scan_template.sh
#
# FILL IN THE FOLLOWING PLACEHOLDERS:

TARGET="{{TARGET_IP}}"              # Target IP or range (e.g., 192.168.1.1, 192.168.1.0/24, scanme.nmap.org)
PORT_RANGE="{{PORT_RANGE}}"         # Port range (e.g., 1-65535, 1-1000, 80,443,8080)
SCAN_TYPE="{{SCAN_TYPE}}"           # Scan type: -sS (SYN), -sT (TCP Connect), -sU (UDP), -sV (Version)
OUTPUT_FILE="{{OUTPUT_FILE}}"       # Output file path (e.g., /tmp/scan_results.txt)
TIMING="{{TIMING}}"                 # Timing template: 0-5 (0=paranoid, 5=insane, 4=aggressive recommended)

# Nmap scan command
nmap $SCAN_TYPE \
    -p $PORT_RANGE \
    -T$TIMING \
    -oN "$OUTPUT_FILE" \
    -oX "${OUTPUT_FILE}.xml" \
    -v \
    $TARGET

echo "[+] Scan complete! Results saved to: $OUTPUT_FILE"

# Optional flags you can add:
# -A                  # Enable OS detection, version detection, script scanning, and traceroute
# -sV                 # Probe open ports to determine service/version info
# -O                  # Enable OS detection
# -sC                 # Use default NSE scripts
# --script=<script>   # Run specific NSE script
# -Pn                 # Skip host discovery (treat all hosts as online)
# --top-ports 1000    # Scan top 1000 ports
# -f                  # Fragment packets (evade firewalls)
# -D RND:10           # Decoy scan with 10 random IPs

# Example usage:
# TARGET="192.168.1.0/24"
# PORT_RANGE="1-1000"
# SCAN_TYPE="-sS"
# OUTPUT_FILE="/tmp/network_scan.txt"
# TIMING="4"
