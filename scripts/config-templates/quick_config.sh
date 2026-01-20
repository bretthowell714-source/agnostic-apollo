#!/bin/bash
# Quick Configuration Script
# This script helps you quickly set up your configuration
# Usage: ./quick_config.sh

echo "========================================="
echo "  Pentest Configuration Generator"
echo "========================================="
echo ""

# Target Configuration
read -p "Target IP Address: " TARGET_IP
read -p "Target Network (CIDR, e.g., 192.168.1.0/24): " TARGET_NETWORK

# Attacker Configuration
read -p "Your IP Address (LHOST): " LHOST
read -p "Listener Port (LPORT) [default: 4444]: " LPORT
LPORT=${LPORT:-4444}

read -p "Network Interface (e.g., eth0, tun0) [default: eth0]: " INTERFACE
INTERFACE=${INTERFACE:-eth0}

# Output Configuration
read -p "Output Directory [default: /tmp/pentest]: " OUTPUT_DIR
OUTPUT_DIR=${OUTPUT_DIR:-/tmp/pentest}

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Generate configuration file
CONFIG_FILE="$OUTPUT_DIR/config.conf"

cat > "$CONFIG_FILE" << EOF
# Auto-generated configuration
# Generated on: $(date)

# Target Configuration
export TARGET_IP="$TARGET_IP"
export TARGET_NETWORK="$TARGET_NETWORK"

# Attacker Configuration
export LHOST="$LHOST"
export LPORT_MAIN="$LPORT"
export LHOST_INTERFACE="$INTERFACE"

# Port Configuration
export TARGET_HTTP_PORT="80"
export TARGET_HTTPS_PORT="443"
export TARGET_SSH_PORT="22"
export TARGET_SMB_PORT="445"

# Scan Configuration
export SCAN_THREADS="50"
export SCAN_TIMING="4"
export PORT_RANGE="1-65535"

# Output Configuration
export OUTPUT_DIR="$OUTPUT_DIR"
export SCAN_OUTPUT="$OUTPUT_DIR/scan_results.txt"
export EXPLOIT_OUTPUT="$OUTPUT_DIR/exploit_output.txt"
export LOOT_DIR="$OUTPUT_DIR/loot"

# Wordlists
export USER_WORDLIST="/usr/share/wordlists/metasploit/common_users.txt"
export PASS_WORDLIST="/usr/share/wordlists/metasploit/common_passwords.txt"
EOF

echo ""
echo "[+] Configuration file created: $CONFIG_FILE"
echo ""
echo "Configuration Summary:"
echo "----------------------"
echo "Target IP:      $TARGET_IP"
echo "Target Network: $TARGET_NETWORK"
echo "Your IP (LHOST): $LHOST"
echo "Listener Port:  $LPORT"
echo "Interface:      $INTERFACE"
echo "Output Dir:     $OUTPUT_DIR"
echo ""
echo "To use this configuration, source it in your scripts:"
echo "  source $CONFIG_FILE"
echo ""
echo "Or export it in your current session:"
echo "  source $CONFIG_FILE"
