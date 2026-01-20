#!/bin/bash
# Netcat Listener Template
# Usage: ./netcat_listener_template.sh
#
# FILL IN THE FOLLOWING PLACEHOLDERS:

LPORT="{{LPORT}}"                   # Local port to listen on (e.g., 4444, 8080)
MODE="{{MODE}}"                     # Mode: listen, connect, or chat
OUTPUT_FILE="{{OUTPUT_FILE}}"       # File to save output (optional, leave blank for stdout)

# Mode 1: Simple listener (reverse shell catcher)
if [ "$MODE" == "listen" ]; then
    echo "[+] Starting netcat listener on port $LPORT"
    if [ -z "$OUTPUT_FILE" ]; then
        nc -lvnp $LPORT
    else
        nc -lvnp $LPORT | tee "$OUTPUT_FILE"
    fi
fi

# Mode 2: Connect to remote host
if [ "$MODE" == "connect" ]; then
    RHOST="{{RHOST}}"               # Remote host IP
    RPORT="{{RPORT}}"               # Remote host port
    echo "[+] Connecting to $RHOST:$RPORT"
    nc -nv $RHOST $RPORT
fi

# Mode 3: Chat server
if [ "$MODE" == "chat" ]; then
    echo "[+] Starting chat server on port $LPORT"
    nc -lvnp $LPORT
fi

# Common netcat options:
# -l        # Listen mode
# -v        # Verbose output
# -n        # No DNS lookup
# -p        # Specify port
# -e        # Execute command (e.g., -e /bin/bash for reverse shell)
# -u        # UDP mode instead of TCP
# -z        # Zero-I/O mode (scanning)
# -w 3      # Timeout (3 seconds)

# Example usage for reverse shell listener:
# LPORT="4444"
# MODE="listen"
# OUTPUT_FILE="/tmp/shell_output.txt"

# Example for port scanning:
# nc -zv {{TARGET_IP}} {{PORT_RANGE}}
# nc -zv 192.168.1.1 20-80
