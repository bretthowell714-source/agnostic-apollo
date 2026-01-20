#!/bin/bash
# Ping Sweep Template - Find active hosts on network
# Usage: ./ping_sweep_template.sh
#
# FILL IN THE FOLLOWING PLACEHOLDERS:

NETWORK="{{NETWORK}}"               # Network prefix (e.g., 192.168.1)
START_IP="{{START_IP}}"             # Starting host number (e.g., 1)
END_IP="{{END_IP}}"                 # Ending host number (e.g., 254)
OUTPUT_FILE="{{OUTPUT_FILE}}"       # Output file for active hosts

echo "[+] Starting ping sweep on $NETWORK.$START_IP - $NETWORK.$END_IP"

# Clear output file
> "$OUTPUT_FILE"

# Ping sweep
for ip in $(seq $START_IP $END_IP); do
    TARGET="$NETWORK.$ip"

    # Ping with 1 packet, 1 second timeout
    ping -c 1 -W 1 $TARGET > /dev/null 2>&1

    if [ $? -eq 0 ]; then
        echo "[+] Host is up: $TARGET"
        echo "$TARGET" >> "$OUTPUT_FILE"
    fi
done

echo "[+] Ping sweep complete!"
echo "[+] Active hosts saved to: $OUTPUT_FILE"
echo "[+] Total active hosts: $(wc -l < $OUTPUT_FILE)"

# Alternative: Use nmap for faster ping sweep
# nmap -sn $NETWORK.0/24 -oG - | grep "Up" | cut -d " " -f 2

# Alternative: Use fping for parallel pings (faster)
# fping -a -g $NETWORK.$START_IP $NETWORK.$END_IP 2>/dev/null > $OUTPUT_FILE

# Example usage:
# NETWORK="192.168.1"
# START_IP="1"
# END_IP="254"
# OUTPUT_FILE="/tmp/active_hosts.txt"
