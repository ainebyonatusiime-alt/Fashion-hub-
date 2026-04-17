# Wi-Fi Password Retriever

This Python script is designed for educational purposes to help IT students understand how to interact with system commands and the filesystem to retrieve stored information.

## How it works

The script uses different methods depending on the operating system:

### Windows
Uses the `netsh` command-line utility to list Wi-Fi profiles and retrieve their "Key Content" (passwords).
- `netsh wlan show profiles`: Lists all saved Wi-Fi networks.
- `netsh wlan show profile <name> key=clear`: Displays the password for a specific network.

### Linux
Reads configuration files from `/etc/NetworkManager/system-connections/`.
- These files contain the SSID and the PSK (Pre-Shared Key) in plain text.
- **Note:** This requires root privileges (sudo) to read the files.

### macOS (Darwin)
Uses the `networksetup` and `security` commands.
- `networksetup -listpreferredwirelessnetworks en0`: Lists preferred Wi-Fi networks.
- `security find-generic-password -wa <SSID>`: Attempts to retrieve the password from the System Keychain.
- **Note:** This may trigger a macOS security prompt asking for user permission to access the Keychain.

## Requirements
- Python 3.x
- Administrative/Root privileges (depending on the OS)

## Usage

1. Navigate to the tool directory:
   ```bash
   cd wifi_password_tool
   ```

2. Run the script:
   ```bash
   python3 wifi_passwords.py
   ```

   *On Linux, you likely need to run with sudo:*
   ```bash
   sudo python3 wifi_passwords.py
   ```

## Disclaimer
This tool is for educational and personal use only. Unauthorized access to computer systems or networks is illegal and unethical. Always ensure you have permission before accessing network credentials.
