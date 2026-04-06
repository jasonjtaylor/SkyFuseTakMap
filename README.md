# SkyFuseTakMap

Static Netlify site that redirects visitors (with path preserved) to your TAK server via a **Cloudflare quick tunnel**.

## Quick setup

1. **GitHub:** Create an empty repo, then from this folder:
   ```bash
   git init
   git branch -M main
   git add .
   git commit -m "Initial SkyFuseTakMap Netlify + tunnel scaffold"
   git remote add origin git@github.com:YOUR_USER/SkyFuseTakMap.git
   git push -u origin main
   ```

2. **Netlify:** Add site → Import repo → Branch `main`, **no** build command, **Publish directory:** `.`  
   Until you replace **YOUR_TUNNEL_HOST** in `netlify.toml`, redirects point at a non-existent host—do step 4 before sharing the site URL.

3. **Tunnel:** With TAK listening on `https://localhost:8446`, run `./start-tunnel.sh` (edit the script if your host/port differ).

4. **Redirects:** Copy the printed `https://….trycloudflare.com` hostname. In `netlify.toml`, replace **YOUR_TUNNEL_HOST** in all three `to =` lines, then:
   ```bash
   git add netlify.toml && git commit -m "update tunnel redirect" && git push
   ```

See [PUBLIC_ACCESS.md](PUBLIC_ACCESS.md) and [UPDATE_TUNNEL_REDIRECT.md](UPDATE_TUNNEL_REDIRECT.md) for details.
