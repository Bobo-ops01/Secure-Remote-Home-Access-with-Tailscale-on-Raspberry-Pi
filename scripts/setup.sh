#!/usr/bin/env bash
set -euo pipefail

# Usage: sudo ./setup.sh 192.168.1.0/24
SUBNET="${1:?Provide your home subnet, e.g. 192.168.1.0/24}"

# Install Tailscale
curl -fsSL https://tailscale.com/install.sh | sh

# Enable IP forwarding (needed for subnet routing)
echo 'net.ipv4.ip_forward = 1' | tee /etc/sysctl.d/99-tailscale.conf
echo 'net.ipv6.conf.all.forwarding = 1' | tee -a /etc/sysctl.d/99-tailscale.conf
sysctl -p /etc/sysctl.d/99-tailscale.conf

# Start Tailscale and advertise the home subnet
tailscale up --advertise-routes="$SUBNET"

echo "Done. Approve the route in the Tailscale admin console."
