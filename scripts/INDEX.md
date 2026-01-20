# Script Index - Quick Reference

## 📋 All Available Scripts

### Metasploit Resource Scripts (`.rc`)

| File | Purpose | Key Placeholders |
|------|---------|------------------|
| `metasploit/reverse_shell_template.rc` | Set up reverse shell handler | PAYLOAD, LHOST, LPORT |
| `metasploit/smb_exploit_template.rc` | EternalBlue MS17-010 exploit | RHOST, LHOST, LPORT, TARGET |
| `metasploit/port_scan_template.rc` | Port scanning via Metasploit | RHOSTS, PORTS, THREADS |
| `metasploit/ssh_bruteforce_template.rc` | SSH credential brute force | RHOSTS, USERNAME, PASSWORD, USER_FILE, PASS_FILE |
| `metasploit/web_shell_upload_template.rc` | Web shell upload exploit | RHOST, RPORT, TARGETURI, LHOST, LPORT |

**Usage:** `msfconsole -r <script.rc>`

---

### Network Scanning Scripts (`.sh`)

| File | Purpose | Key Placeholders |
|------|---------|------------------|
| `network/nmap_scan_template.sh` | Nmap port scanning | TARGET_IP, PORT_RANGE, SCAN_TYPE, OUTPUT_FILE, TIMING |
| `network/masscan_template.sh` | Fast port scanning | TARGET_IP, PORT_RANGE, RATE, OUTPUT_FILE, INTERFACE |
| `network/netcat_listener_template.sh` | Netcat listener/connector | LPORT, MODE, RHOST, RPORT, OUTPUT_FILE |
| `network/ping_sweep_template.sh` | Network host discovery | NETWORK, START_IP, END_IP, OUTPUT_FILE |

**Usage:** `./script.sh` (after filling placeholders)

---

### Exploitation Scripts

| File | Purpose | Key Placeholders |
|------|---------|------------------|
| `exploitation/sql_injection_template.py` | SQL injection testing | TARGET_URL, PARAMETER, METHOD, COOKIE |
| `exploitation/reverse_shell_template.sh` | Generate reverse shell commands | LHOST, LPORT, SHELL_TYPE |

**Usage:**
- Python: `python3 script.py`
- Shell: `./script.sh`

---

### Payload Generation

| File | Purpose | Key Placeholders |
|------|---------|------------------|
| `payloads/msfvenom_template.sh` | MSFVenom payload generator | LHOST, LPORT, PAYLOAD_TYPE, FORMAT, OUTPUT_FILE, ENCODER, ITERATIONS |
| `payloads/web_shell_template.php` | PHP web shell | PASSWORD |
| `payloads/powershell_reverse_shell_template.ps1` | PowerShell reverse shell | LHOST, LPORT |

**Usage:**
- Shell scripts: `./script.sh`
- PHP: Upload to target server
- PowerShell: `powershell -ExecutionPolicy Bypass -File script.ps1`

---

### Configuration Templates

| File | Purpose | Description |
|------|---------|-------------|
| `config-templates/target_config.conf` | Full configuration template | Complete configuration with all options |
| `config-templates/quick_config.sh` | Interactive config generator | Quick setup with prompts |

**Usage:**
- Template: `cp target_config.conf my_config.conf` then edit
- Quick setup: `./quick_config.sh`

---

## 🔍 Find Scripts by Use Case

### Initial Reconnaissance
1. `network/ping_sweep_template.sh` - Find live hosts
2. `network/nmap_scan_template.sh` - Port scanning
3. `network/masscan_template.sh` - Fast scanning

### Credential Attacks
1. `metasploit/ssh_bruteforce_template.rc` - SSH brute force

### Exploitation
1. `metasploit/smb_exploit_template.rc` - SMB vulnerabilities
2. `metasploit/web_shell_upload_template.rc` - Web shells
3. `exploitation/sql_injection_template.py` - SQL injection

### Payload Generation
1. `payloads/msfvenom_template.sh` - Binary payloads
2. `exploitation/reverse_shell_template.sh` - Shell commands
3. `payloads/web_shell_template.php` - Web shells
4. `payloads/powershell_reverse_shell_template.ps1` - Windows shells

### Post-Exploitation
1. `metasploit/reverse_shell_template.rc` - Catch shells
2. `network/netcat_listener_template.sh` - NC listener

---

## 🎯 Quick Command Reference

```bash
# Configuration
cd config-templates && ./quick_config.sh

# Network Scanning
./network/ping_sweep_template.sh        # Host discovery
./network/nmap_scan_template.sh         # Port scan
./network/masscan_template.sh           # Fast scan

# Start Listeners
./network/netcat_listener_template.sh   # Netcat
msfconsole -r metasploit/reverse_shell_template.rc  # Meterpreter

# Generate Payloads
./payloads/msfvenom_template.sh         # Binary payload
./exploitation/reverse_shell_template.sh # Shell command

# Exploitation
python3 exploitation/sql_injection_template.py     # SQLi test
msfconsole -r metasploit/smb_exploit_template.rc  # EternalBlue
```

---

## 📊 Placeholder Quick Reference

### Network Placeholders
- `{{TARGET_IP}}` - Single IP (e.g., 192.168.1.100)
- `{{TARGET_NETWORK}}` - CIDR range (e.g., 192.168.1.0/24)
- `{{RHOST}}` - Remote host IP
- `{{RHOSTS}}` - Remote hosts (single or range)
- `{{RPORT}}` - Remote port

### Local/Attacker Placeholders
- `{{LHOST}}` - Your IP address
- `{{LPORT}}` - Your listening port
- `{{LHOST_INTERFACE}}` - Your network interface (eth0, tun0)

### Credentials
- `{{USERNAME}}` - Single username
- `{{PASSWORD}}` - Single password
- `{{USER_FILE}}` - Path to username wordlist
- `{{PASS_FILE}}` - Path to password wordlist

### Payload Configuration
- `{{PAYLOAD}}` - Metasploit payload type
- `{{PAYLOAD_TYPE}}` - Payload category (windows, linux, php)
- `{{FORMAT}}` - Output format (exe, elf, raw)
- `{{ENCODER}}` - Encoder to use
- `{{ITERATIONS}}` - Encoding iterations

### Scanning Configuration
- `{{PORT_RANGE}}` - Ports to scan (1-65535, 80,443)
- `{{THREADS}}` - Number of threads
- `{{TIMING}}` - Nmap timing (0-5)
- `{{RATE}}` - Masscan packet rate

### Output
- `{{OUTPUT_FILE}}` - Output file path
- `{{OUTPUT_DIR}}` - Output directory

---

## 📁 Directory Structure

```
scripts/
├── metasploit/              # 5 Metasploit resource scripts
├── network/                 # 4 network scanning scripts
├── exploitation/            # 2 exploitation scripts
├── payloads/                # 3 payload generators
├── config-templates/        # 2 configuration tools
├── README.md               # Main documentation
├── EXAMPLES.md             # Practical examples
└── INDEX.md                # This file
```

---

## 🚀 Getting Started Checklist

- [ ] Read [scripts/README.md](README.md) for full documentation
- [ ] Run `config-templates/quick_config.sh` to generate config
- [ ] Review [scripts/EXAMPLES.md](EXAMPLES.md) for practical examples
- [ ] Copy a template and fill in placeholders
- [ ] Test in authorized environment
- [ ] Keep templates backed up for reuse

---

**Total Scripts:** 16 templates across 5 categories

**Last Updated:** 2026-01-20
