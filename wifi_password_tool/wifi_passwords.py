import subprocess
import os
import platform
import re

def get_wifi_passwords_windows():
    try:
        profiles_data = subprocess.check_output(['netsh', 'wlan', 'show', 'profiles']).decode('utf-8', errors="backslashreplace")
        profile_names = (re.findall(r"All User Profile\s*:\s*(.*)", profiles_data))
    except (subprocess.CalledProcessError, FileNotFoundError):
        return []

    wifi_list = []
    for name in profile_names:
        name = name.strip()
        try:
            profile_info = subprocess.check_output(['netsh', 'wlan', 'show', 'profile', name, 'key=clear']).decode('utf-8', errors="backslashreplace")
            password_search = re.search(r"Key Content\s*:\s*(.*)", profile_info)
            if password_search:
                password = password_search.group(1).strip()
            else:
                password = None
            wifi_list.append({"ssid": name, "password": password})
        except subprocess.CalledProcessError:
            wifi_list.append({"ssid": name, "password": "Error retrieving password"})
    return wifi_list

def get_wifi_passwords_linux():
    wifi_list = []
    path = "/etc/NetworkManager/system-connections/"
    try:
        files = os.listdir(path)
        for file in files:
            file_path = os.path.join(path, file)
            with open(file_path, 'r') as f:
                content = f.read()
                ssid_search = re.search("ssid=(.*)", content)
                psk_search = re.search("psk=(.*)", content)
                if ssid_search:
                    ssid = ssid_search.group(1).strip()
                    password = psk_search.group(1).strip() if psk_search else None
                    wifi_list.append({"ssid": ssid, "password": password})
    except PermissionError:
        print("Permission denied: Please run as root (sudo) to read Wi-Fi configurations on Linux.")
    except FileNotFoundError:
        print("NetworkManager configurations not found at /etc/NetworkManager/system-connections/")
    return wifi_list

def get_wifi_passwords_macos():
    # macOS requires user interaction or specific keychain access for each password
    # This lists the SSIDs and attempts to get the password for the currently connected one or requires SSID input
    wifi_list = []
    try:
        # Get SSIDs
        output = subprocess.check_output(['/usr/sbin/networksetup', '-listpreferredwirelessnetworks', 'en0']).decode('utf-8')
        ssids = output.splitlines()[1:] # First line is header
        for ssid in ssids:
            ssid = ssid.strip()
            try:
                # This will trigger a system prompt for the keychain password
                password = subprocess.check_output(['security', 'find-generic-password', '-wa', ssid]).decode('utf-8').strip()
                wifi_list.append({"ssid": ssid, "password": password})
            except subprocess.CalledProcessError:
                wifi_list.append({"ssid": ssid, "password": "Could not retrieve (maybe not stored in keychain)"})
    except Exception as e:
        print(f"Error on macOS: {e}")
    return wifi_list

def main():
    system = platform.system()
    print(f"Detected System: {system}")
    print("-" * 30)

    wifi_passwords = []

    if system == "Windows":
        wifi_passwords = get_wifi_passwords_windows()
    elif system == "Linux":
        wifi_passwords = get_wifi_passwords_linux()
    elif system == "Darwin":
        wifi_passwords = get_wifi_passwords_macos()
    else:
        print("Unsupported Operating System")
        return

    if not wifi_passwords:
        print("No Wi-Fi profiles found or could not access them.")
    else:
        print(f"{'SSID':<30} | {'Password'}")
        print("-" * 45)
        for wifi in wifi_passwords:
            print(f"{wifi['ssid']:<30} | {wifi['password']}")

if __name__ == "__main__":
    main()
