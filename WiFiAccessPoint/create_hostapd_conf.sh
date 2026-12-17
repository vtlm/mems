#https://oneuptime.com/blog/post/2026-03-02-set-up-wifi-access-point-ubuntu/view

# Create the hostapd configuration file
sudo tee /etc/hostapd/hostapd_cust.conf << 'EOF'
# Wireless interface to use as the access point
interface=wlan0

# WiFi driver - nl80211 works for most modern cards
driver=nl80211

# Network name (SSID)
ssid=MainAP

# Country code - required for regulatory compliance
country_code=BY

# Channel to operate on (1-14 for 2.4GHz, varies for 5GHz)
channel=6

# Hardware mode: g = 2.4GHz 802.11g/n, a = 5GHz 802.11a/n/ac
hw_mode=g

# Enable 802.11n (WiFi 4) support
ieee80211n=1

# Enable WMM (WiFi Multimedia) - required for 802.11n
wmm_enabled=1

# Authentication: WPA2 (recommended)
auth_algs=1
wpa=2
wpa_key_mgmt=WPA-PSK
rsn_pairwise=CCMP

# WiFi password (minimum 8 characters)
wpa_passphrase=Very_Secure_Password#123

# Logging - bitmask of module categories to log (-1 = all modules)
logger_syslog=-1
logger_stdout=-1
# Minimum log level: 0=verbose, 1=debug, 2=info, 3=notice, 4=warning
logger_syslog_level=2
logger_stdout_level=2
EOF
