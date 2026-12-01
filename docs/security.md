# Security notes

## Why no port forwarding
Both the Pi and my remote devices connect outward to Tailscale and form an
encrypted WireGuard tunnel. Nothing on my home router is exposed to the internet.

## Threat model
The Pi is a doorway into my home LAN. If it is compromised, an attacker is inside.
Mitigations below.

## Controls
- **ACLs:** only my own devices can reach the home subnet, and only on needed
  ports (see `acl/policy.example.hujson`).
- **Key expiry disabled on the Pi:** so the gateway does not silently drop off
  after ~180 days. Trade-off: a long-lived key, so the device must be kept secure.
- **SSH keys only, no root login:** see `scripts/harden.sh`.
- **Automatic security updates:** unattended-upgrades.
- **Fixed LAN IP for the Pi:** DHCP reservation on the router.
- **Less common home subnet:** avoids clashes with cafe and office networks.

## Known limitations
- If Tailscale's coordination server is down, new connections cannot be set up
  (existing tunnels keep working).
- Traffic may fall back to DERP relays on strict networks: still encrypted,
  but slower.
