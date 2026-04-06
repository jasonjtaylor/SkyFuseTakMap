# Making the TAK server reachable for visitors off your network

Netlify can only redirect to a **public** URL. Your server on the local network needs one of these:

---

## Option A: Cloudflare Tunnel (no router config)

1. **Install:** `brew install cloudflared`
2. **Run a quick tunnel** (run this on your Mac when the TAK server is running):
   ```bash
   ./start-tunnel.sh
   ```
   Or edit `start-tunnel.sh` to use `https://YOUR_LOCAL_IP:8446` instead of `localhost`.
3. **Copy the URL** it prints (e.g. `https://xxxx-xx-xx.trycloudflare.com`).
4. Replace **YOUR_TUNNEL_HOST** in all three `to =` lines in `netlify.toml` with that full hostname (e.g. `abc-xyz.trycloudflare.com`, no `https://`), then commit and push.  
   Note: Quick-tunnel URLs change each time you start the tunnel. For a stable URL, use a [named Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/).

---

## Option B: DuckDNS + port forwarding (stable hostname)

1. **Sign up** at [duckdns.org](https://www.duckdns.org), create a subdomain.
2. **Point it at your public IP** using their update script or a DDNS client.
3. **On your router:** Forward external port **8446** (TCP) to your TAK host.
4. **Your public URL:** `https://yourname.duckdns.org:8446` — use that in `netlify.toml` instead of trycloudflare (same three redirect patterns, with your host).

---

Once you have a public URL, it gets added to `netlify.toml` and the site will redirect visitors there.
