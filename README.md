# Secure Remote Home Access with Tailscale on Raspberry Pi

A low-power, always-on gateway that lets me reach my home network from anywhere, securely, for about KSh 4,000.

## Problem
My home router can't run a VPN client, and I didn't want to open ports to the internet. I needed a secure way to reach home devices from anywhere.

## Solution
A Raspberry Pi Zero 2 W running Tailscale as a subnet router. Remote devices join the same tailnet and reach home devices by their local IPs. No port forwarding or router changes needed.

## Architecture
_Diagram coming once the Pi is set up._

## Hardware
- Raspberry Pi Zero 2 W (~KSh 3,800)
- microSD card (16-32GB)
- 5V 2.5A power supply

## Setup
```bash
sudo ./scripts/setup.sh 192.168.1.0/24
```
Then approve the advertised route in the Tailscale admin console.

## Results
_Screenshots and test results coming._

## Docs
- [Security notes](docs/security.md)
- [Troubleshooting](docs/troubleshooting.md)

## Status
In progress. Waiting on hardware.
