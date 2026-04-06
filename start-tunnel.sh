#!/usr/bin/env bash
# Start a Cloudflare quick tunnel to your TAK server so it's reachable from the internet.
# Keep this running while you want the server accessible.
# Copy the https://....trycloudflare.com URL it prints and replace YOUR_TUNNEL_HOST in netlify.toml (all three "to" lines), then git push.

set -e
echo "Starting tunnel to https://localhost:8446 (add --no-tls-verify in this script if your cert is self-signed) ..."
echo "Replace YOUR_TUNNEL_HOST in netlify.toml with the hostname from the URL below, then 'git push'."
echo ""
cloudflared tunnel --url https://localhost:8446 --no-tls-verify
