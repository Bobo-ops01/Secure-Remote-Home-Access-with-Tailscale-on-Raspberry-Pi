#!/usr/bin/env bash
set -euo pipefail

# Run on the Pi AFTER you have added your SSH public key
# (ssh-copy-id user@pi), or you will lock yourself out.

# Automatic security updates
apt-get update
apt-get install -y unattended-upgrades
dpkg-reconfigure -f noninteractive unattended-upgrades

# SSH: keys only, no root login
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
systemctl restart ssh

echo "Hardening done. Test a new SSH session before closing this one."
