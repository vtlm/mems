#https://oneuptime.com/blog/post/2026-03-02-set-up-wifi-access-point-ubuntu/view
# Configure static IP for the AP interface using netplan
sudo tee /etc/netplan/10-ap-interface.yaml << 'EOF'
network:
  version: 2
  renderer: networkd
  ethernets:
    wlan0:
      dhcp4: false
      addresses:
        - 192.168.1.1/24
EOF

# Apply the netplan configuration
sudo netplan apply

# Verify the IP is assigned
ip addr show wlan0
