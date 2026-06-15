# 🎂 CakeStack.in — Deploy to Netlify (Free) + Point GoDaddy Domain

This folder contains everything needed to get cakestack.in live in under 10 minutes.

---

## What's in this folder

| File | Purpose |
|---|---|
| `index.html` | Your complete CakeStack website |
| `netlify.toml` | Netlify routing + security headers config |
| `deploy.sh` | One-command deploy for Mac / Linux |
| `deploy.ps1` | One-command deploy for Windows |

---

## Step 1 — Add Firebase config to index.html

Before deploying, open `index.html` in any text editor (VS Code, Notepad++).

Find this block near the top and replace every `YOUR_*` value:

```javascript
const firebaseConfig = {
  apiKey:            "YOUR_API_KEY",
  authDomain:        "YOUR_PROJECT.firebaseapp.com",
  projectId:         "YOUR_PROJECT_ID",
  storageBucket:     "YOUR_PROJECT.appspot.com",
  messagingSenderId: "YOUR_SENDER_ID",
  appId:             "YOUR_APP_ID"
};
```

**Where to get these values:**
1. Go to https://console.firebase.google.com
2. Select your project → click the ⚙️ gear icon → **Project Settings**
3. Scroll down to **Your Apps** → **Web app**
4. Copy the `firebaseConfig` object shown there

Save the file.

---

## Step 2 — Deploy to Netlify

Make sure **Node.js** is installed: https://nodejs.org (LTS version)

### Mac / Linux
```bash
# Open Terminal in this folder, then:
chmod +x deploy.sh
./deploy.sh
```

### Windows
```
Right-click deploy.ps1 → "Run with PowerShell"
```

### What happens:
1. Netlify CLI installs (if not already)
2. Browser opens → **sign up free** at netlify.com with your Google/GitHub account
3. Script deploys your site
4. You get a live URL like: `https://cakestack-abc123.netlify.app`

**Test it** — open that URL and place a demo order. Check Firebase Console → Firestore → orders.

---

## Step 3 — Point cakestack.in to Netlify

### In Netlify dashboard:
1. Go to https://app.netlify.com → your site → **Domain settings**
2. Click **Add a domain** → type `cakestack.in` → **Verify**
3. Netlify will show you **2 nameservers**, e.g.:
   ```
   dns1.p04.nsone.net
   dns2.p04.nsone.net
   dns3.p04.nsone.net
   dns4.p04.nsone.net
   ```

### In GoDaddy:
1. Log in → **My Products** → **Domains** → click **cakestack.in**
2. Click **Manage DNS** (or **DNS Settings**)
3. Scroll to **Nameservers** → click **Change**
4. Select **Enter my own nameservers**
5. Paste the nameservers Netlify gave you (all 4)
6. Save

### Wait for DNS propagation:
- Usually **15 minutes to 2 hours**
- Check status at https://dnschecker.org — search for `cakestack.in`
- Once green globally, `https://cakestack.in` will serve your site with **free SSL** (Netlify handles the certificate automatically)

---

## Step 4 — Enable Netlify's free SSL (HTTPS)

Netlify does this automatically after your domain is connected.
Go to: **Site → Domain settings → HTTPS → Verify DNS configuration → Provision certificate**

---

## Optional: Deploy admin dashboard too

Your `admin.html` can also be deployed. After deploying:
1. In Netlify dashboard → **Deploys** → drag the `admin` folder
   OR add `admin/admin.html` to this deploy folder before running the script

Access it at: `https://cakestack.in/admin/admin.html`

---

## Troubleshooting

| Problem | Fix |
|---|---|
| "netlify: command not found" | Run `npm install -g netlify-cli` first |
| Site loads but orders don't save | Firebase config not set — re-check Step 1 |
| cakestack.in not working after DNS change | Wait up to 48 hrs; check dnschecker.org |
| SSL certificate error | In Netlify → Domain settings → HTTPS → Force certificate renewal |
| White screen / JS error | Open browser DevTools (F12) → Console tab → share the error |

---

## Upgrading to real Razorpay payments later

1. Deploy `backend/server.js` to Railway (free): `railway up`
2. Get your Railway URL, e.g. `https://cakestack.up.railway.app`
3. In `index.html`, find `YOUR_RAZORPAY_KEY_ID` and `YOUR_BACKEND` — replace both
4. Re-run `./deploy.sh` to push the update to Netlify

---

## Summary of costs

| Service | Cost |
|---|---|
| Netlify hosting | Free (100GB bandwidth/month) |
| Netlify SSL certificate | Free |
| Firebase Firestore | Free (Spark plan) |
| cakestack.in domain | Already paid via GoDaddy ✓ |
| Razorpay (when live) | 2% per transaction |
| **Total to launch** | **₹0** |
