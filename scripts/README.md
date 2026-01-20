# Reusable Pentest Scripts & Templates

This repository contains reusable penetration testing scripts and templates with fill-in-the-blank placeholders for easy customization. All scripts use consistent placeholder syntax `{{VARIABLE_NAME}}` for easy identification and replacement.

## 📁 Directory Structure

```
scripts/
├── metasploit/          # Metasploit resource scripts (.rc files)
├── network/             # Network scanning and enumeration scripts
├── exploitation/        # Exploitation scripts and tools
├── payloads/            # Payload generation templates
├── config-templates/    # Configuration file templates
└── README.md           # This file
```

## 🚀 Quick Start

### Method 1: Manual Placeholder Replacement

1. Copy a template script to your working directory
2. Open the script in a text editor
3. Find all `{{PLACEHOLDER}}` values
4. Replace them with your actual values
5. Save and run the script

### Method 2: Using Configuration Files

1. Generate a configuration file:
   ```bash
   cd scripts/config-templates
   ./quick_config.sh
   ```

2. Source the configuration in your scripts:
   ```bash
   source /tmp/pentest/config.conf
   ```

3. Modify scripts to use environment variables instead of placeholders

### Method 3: Batch Replace with sed

```bash
# Example: Replace all placeholders in a script
sed -i 's/{{LHOST}}/10.10.14.5/g' script.sh
sed -i 's/{{LPORT}}/4444/g' script.sh
sed -i 's/{{TARGET_IP}}/192.168.1.100/g' script.sh
```

## 📚 Script Categories

### Metasploit Resource Scripts

Located in: `metasploit/`

| Script | Description | Key Placeholders |
|--------|-------------|------------------|
| `reverse_shell_template.rc` | Set up a reverse shell handler | PAYLOAD, LHOST, LPORT |
| `smb_exploit_template.rc` | EternalBlue (MS17-010) exploitation | RHOST, LHOST, LPORT, TARGET |
| `port_scan_template.rc` | Port scanning with MSF | RHOSTS, PORTS, THREADS |
| `ssh_bruteforce_template.rc` | SSH credential brute forcing | RHOSTS, USERNAME, PASSWORD |
| `web_shell_upload_template.rc` | Web shell upload exploitation | RHOST, RPORT, TARGETURI |

**Usage:**
```bash
# 1. Edit the .rc file and replace placeholders
# 2. Run with msfconsole:
msfconsole -r reverse_shell_template.rc
```

### Network Scanning Scripts

Located in: `network/`

| Script | Description | Key Placeholders |
|--------|-------------|------------------|
| `nmap_scan_template.sh` | Nmap port scanning | TARGET_IP, PORT_RANGE, SCAN_TYPE |
| `masscan_template.sh` | Fast port scanning with masscan | TARGET_IP, PORT_RANGE, RATE |
| `netcat_listener_template.sh` | Netcat listener/connector | LPORT, MODE, RHOST |
| `ping_sweep_template.sh` | Network host discovery | NETWORK, START_IP, END_IP |

**Example:**
```bash
# Quick nmap scan
cp network/nmap_scan_template.sh my_scan.sh
# Edit my_scan.sh and set:
# TARGET="192.168.1.0/24"
# PORT_RANGE="1-1000"
# SCAN_TYPE="-sS"
# OUTPUT_FILE="/tmp/scan.txt"
# TIMING="4"
./my_scan.sh
```

### Exploitation Scripts

Located in: `exploitation/`

| Script | Description | Key Placeholders |
|--------|-------------|------------------|
| `sql_injection_template.py` | SQL injection testing tool | TARGET_URL, PARAMETER, METHOD |
| `reverse_shell_template.sh` | Generate reverse shell payloads | LHOST, LPORT, SHELL_TYPE |

**Example:**
```bash
# Generate a bash reverse shell
cp exploitation/reverse_shell_template.sh my_shell.sh
# Edit and set:
# LHOST="10.10.14.5"
# LPORT="4444"
# SHELL_TYPE="bash"
./my_shell.sh
```

### Payload Generation

Located in: `payloads/`

| Script | Description | Key Placeholders |
|--------|-------------|------------------|
| `msfvenom_template.sh` | MSFVenom payload generator | LHOST, LPORT, PAYLOAD_TYPE, FORMAT |
| `web_shell_template.php` | PHP web shell | PASSWORD |
| `powershell_reverse_shell_template.ps1` | PowerShell reverse shell | LHOST, LPORT |

**Example:**
```bash
# Generate a Windows Meterpreter payload
cp payloads/msfvenom_template.sh generate_payload.sh
# Edit and set:
# LHOST="10.10.14.5"
# LPORT="4444"
# PAYLOAD_TYPE="windows"
# FORMAT="exe"
# OUTPUT_FILE="payload.exe"
./generate_payload.sh
```

## 🔧 Configuration Templates

### Quick Configuration Generator

Run the interactive configuration generator:

```bash
cd config-templates
./quick_config.sh
```

This will create a configuration file with your values that can be sourced in other scripts.

### Manual Configuration

Copy and edit the template:

```bash
cp config-templates/target_config.conf my_config.conf
# Edit my_config.conf and fill in values
source my_config.conf
```

## 📝 Common Placeholders

| Placeholder | Description | Example |
|-------------|-------------|---------|
| `{{TARGET_IP}}` | Target machine IP address | 192.168.1.100 |
| `{{TARGET_NETWORK}}` | Target network range | 192.168.1.0/24 |
| `{{LHOST}}` | Your IP address (attacker) | 10.10.14.5 |
| `{{LPORT}}` | Your listener port | 4444 |
| `{{RHOST}}` | Remote host IP | 192.168.1.100 |
| `{{RPORT}}` | Remote host port | 445, 80, 443 |
| `{{USERNAME}}` | Target username | admin, root |
| `{{PASSWORD}}` | Target password | password123 |
| `{{PAYLOAD}}` | Metasploit payload type | windows/meterpreter/reverse_tcp |
| `{{PORT_RANGE}}` | Port range to scan | 1-65535, 1-1000 |
| `{{THREADS}}` | Number of threads | 10, 50 |

## 🛠️ Tips & Best Practices

### 1. Always Test in Authorized Environments

These scripts are for authorized security testing only. Always obtain proper authorization before testing.

### 2. Start with Configuration Files

Use the configuration file templates to centralize your values:

```bash
# Create config once
./config-templates/quick_config.sh

# Use in multiple scripts
source /tmp/pentest/config.conf
echo "Scanning $TARGET_IP on port $LPORT_MAIN"
```

### 3. Keep Backups of Templates

```bash
# Create a backup before modifying
cp scripts/network/nmap_scan_template.sh scripts/network/nmap_scan_template.sh.backup
```

### 4. Use Version Control

Track your customized scripts with git:

```bash
# Create a branch for your engagement
git checkout -b engagement-client-name

# Commit your customized scripts
git add my_custom_scripts/
git commit -m "Custom scripts for engagement"
```

### 5. Batch Replace Placeholders

Use `sed` for quick batch replacements:

```bash
# Replace in multiple files at once
find scripts/ -type f -name "*.sh" -exec sed -i 's/{{LHOST}}/10.10.14.5/g' {} \;
```

### 6. Validate Before Running

Always review scripts after filling in placeholders:

```bash
# Check for remaining placeholders
grep -r "{{" your_script.sh
```

## ⚠️ Security Warnings

1. **Never commit credentials** to version control
2. **Use these tools only in authorized environments**
3. **Be cautious with high scan rates** - they can cause network disruption
4. **Test scripts in safe environments first**
5. **Remove or encrypt sensitive configurations** after use
6. **Follow responsible disclosure** for any vulnerabilities found

## 📖 Learning Resources

### Metasploit Framework
- Official Documentation: https://docs.metasploit.com/
- Metasploit Unleashed: https://www.offensive-security.com/metasploit-unleashed/

### Network Scanning
- Nmap Documentation: https://nmap.org/book/
- Masscan GitHub: https://github.com/robertdavidgraham/masscan

### Penetration Testing
- OWASP Testing Guide: https://owasp.org/www-project-web-security-testing-guide/
- PentestMonkey Cheat Sheets: https://pentestmonkey.net/cheat-sheet

## 🤝 Contributing

Feel free to contribute additional templates! Keep the same placeholder format and documentation style.

## 📄 License

These templates are provided for educational and authorized security testing purposes only.

## ⚡ Quick Reference

```bash
# Metasploit: Start reverse shell handler
msfconsole -r metasploit/reverse_shell_template.rc

# Network: Scan with nmap
./network/nmap_scan_template.sh

# Network: Start netcat listener
./network/netcat_listener_template.sh

# Exploitation: Generate reverse shell
./exploitation/reverse_shell_template.sh

# Payloads: Generate msfvenom payload
./payloads/msfvenom_template.sh

# Config: Generate configuration
./config-templates/quick_config.sh
```

---

**Remember:** Always obtain proper authorization before conducting security testing!
