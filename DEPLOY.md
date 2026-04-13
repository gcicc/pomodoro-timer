# Deployment Guide

## GitHub Pages Setup

### 1. Create Repository

```bash
cd C:/Users/gcicc/Dropbox/01-Active-Projects/MobileTapper/pomodoro

# Initialize git (already done)
# git init

# Create repo on GitHub.com
# - Repo name: pomodoro-timer
# - Public
# - No README (we have one)

# Add remote
git remote add origin https://github.com/YOUR_USERNAME/pomodoro-timer.git

# Push
git branch -M main
git push -u origin main
```

### 2. Enable GitHub Pages

1. Go to `pomodoro-timer` repository Settings
2. Scroll to **Pages**
3. Set **Source** to `Deploy from a branch`
4. Select branch: `main`
5. Select folder: `/ (root)`
6. Click **Save**

Your app will be live at: `https://YOUR_USERNAME.github.io/pomodoro-timer/`

### 3. Update manifest.json (GitHub Pages)

If deploying to a subdirectory (e.g., `username.github.io/pomodoro-timer/`), update manifest.json:

```json
{
  "start_url": "/pomodoro-timer/",
  "scope": "/pomodoro-timer/",
  ...
}
```

For root domain deployment, keep as is:
```json
{
  "start_url": "/",
  "scope": "/",
  ...
}
```

## Local Testing

### Quick Server

```bash
# Python 3
cd C:/Users/gcicc/Dropbox/01-Active-Projects/MobileTapper/pomodoro
python -m http.server 8000
# Visit http://localhost:8000
```

### Test Checklist

- [ ] Timer starts/pauses/resets
- [ ] Session transitions (work → break, break → work)
- [ ] Session counter increments (1 of 4 → 4 of 4 → 1 of 4)
- [ ] Chime plays at transitions
- [ ] Daily counter updates
- [ ] Settings save and apply
- [ ] Onboarding shows on first visit
- [ ] App installable (PWA prompt on mobile)
- [ ] Offline works (disable network, reload)
- [ ] Wake lock active during work (check on mobile)
- [ ] Color transitions (warm/cool theme)

### DevTools

```javascript
// In browser console
// Check cached assets
caches.keys().then(names => console.log(names));

// Check localStorage
JSON.parse(localStorage.getItem('pomodoroSettings'));
localStorage.getItem('pomodoroSessionCount');

// Test Service Worker
navigator.serviceWorker.getRegistration().then(reg => console.log(reg));
```

## HTTPS Requirement

Service Workers and some PWA features require HTTPS in production.

### Free HTTPS Options

1. **GitHub Pages** (built-in HTTPS)
2. **Netlify** (free + custom domain)
3. **Vercel** (free + auto-deploy from GitHub)
4. **Firebase Hosting** (free + auto-deploy)

## Update Cycle

To push updates:

1. Make changes locally
2. Commit: `git commit -m "fix: ..."`
3. Push: `git push origin main`
4. GitHub Pages auto-deploys in ~1 minute

### Cache Busting

When updating assets, the Service Worker caches them. To force update:

**Option A**: Update cache name in `sw.js` and `index.html`
```javascript
// sw.js
const CACHE_NAME = 'pomo-v2'; // Increment version
```

**Option B**: Users can force refresh browser cache
- Desktop: `Ctrl+Shift+Delete` (or Cmd+Shift+Delete on Mac) → Clear browsing data
- Mobile: Settings → App/Browser → Clear cache

## Domain Name

To use a custom domain with GitHub Pages:

1. Purchase domain (Namecheap, GoDaddy, etc.)
2. Add `CNAME` file to repo root with your domain
3. Configure DNS records (see GitHub Pages docs)

Example CNAME:
```
pomodoro-timer.com
```

## Analytics (Optional)

Add to index.html for usage tracking:

```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_MEASUREMENT_ID');
</script>
```

## Revenue Model

**$2.99 price point strategies**:

1. **In-App Purchase** (mobile app stores)
   - Package as native app or use Capacitor
   - iOS App Store / Google Play
   
2. **Donation Link** (current PWA)
   - Add "Support Development" button
   - Link to Buy Me a Coffee, Patreon, PayPal
   
3. **Premium Features** (future)
   - Multiple timers
   - Themes
   - Cloud sync
   - Analytics dashboard

For now, distribute free on GitHub Pages with optional donation prompt.
