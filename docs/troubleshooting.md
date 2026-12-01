# Troubleshooting

Format: Symptom -> Cause -> Fix. Add real issues here as I hit them.

## Subnet route not working
- **Check:** route approved in the admin console?
- **Check:** `sysctl net.ipv4.ip_forward` returns 1?
- **Check:** Linux clients need `tailscale up --accept-routes`.

## Connection is slow
- Run `tailscale status` and `tailscale netcheck` to see whether the path is
  direct or via a DERP relay.

## Pi shows offline
- Check power, wifi signal, and whether the key expired.

## Cannot reach home devices from a cafe
- Possible subnet clash with the cafe network. Change the home subnet to a
  less common range.
