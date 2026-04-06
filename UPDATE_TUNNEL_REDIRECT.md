# Update Netlify redirect when you get a new Cloudflare tunnel URL

**When:** You ran `./start-tunnel.sh` and have a new `https://...trycloudflare.com` URL (e.g. after restarting the tunnel).

**Option 1 – Composer (Cmd + I)**  
Paste this prompt and replace the bracketed part with your actual URL hostname (e.g. `abc-def.trycloudflare.com`):

```
I need to update my Netlify redirect to use a new Cloudflare tunnel URL. Please perform these steps:

Open netlify.toml.
Replace YOUR_TUNNEL_HOST in every "to =" line with [PASTE FULL HOSTNAME e.g. abc-def.trycloudflare.com].
Ensure force = true is present on each redirect block.
Commit with message 'update tunnel redirect' and push to main.
```

**Option 2 – Manual**  
1. Open `netlify.toml`.  
2. Replace **YOUR_TUNNEL_HOST** in **all three** `[[redirects]]` blocks with your new tunnel hostname (e.g. `abc-def.trycloudflare.com`).  
3. Run: `git add netlify.toml && git commit -m "update tunnel redirect" && git push`

---

**Note:** We use `status = 302` (redirect). The browser is sent to the tunnel URL; the address bar changes. `force = true` applies the redirect even when `index.html` exists.
