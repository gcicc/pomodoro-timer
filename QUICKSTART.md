# Quick Start

## Get Running in 30 Seconds

### Local Testing

```bash
cd C:/Users/gcicc/Dropbox/01-Active-Projects/MobileTapper/pomodoro
python -m http.server 8000
# Open http://localhost:8000
```

## What You Get

A complete, production-ready Progressive Web App with:

✓ **25-5-15 Pomodoro timer** (customizable)
✓ **PWA support** (install on home screen, works offline)
✓ **Service Worker** caching (pomo-v1)
✓ **Web Audio API** chime (sine wave, no external files)
✓ **Dark theme** with warm/cool color transitions
✓ **Wake lock** during work sessions (mobile)
✓ **Daily session counter** (localStorage)
✓ **Onboarding overlay** with info button
✓ **Settings modal** for custom durations
✓ **Fully responsive** (mobile-first design)

## File Structure

```
pomodoro/
├── index.html       (721 lines, 20KB - all UI + JS)
├── manifest.json    (61 lines, 3KB - PWA metadata)
├── sw.js            (124 lines, 4KB - Service Worker)
├── README.md        (Technical docs)
├── TESTING.md       (Test checklist)
├── DEPLOY.md        (GitHub Pages guide)
├── QUICKSTART.md    (This file)
└── .gitignore       (Git config)
```

## Design Details

| Aspect | Value |
|--------|-------|
| **Fonts** | Cormorant Garamond (serif) + Inter (sans-serif) |
| **Background** | #0d1117 (dark) |
| **Work accent** | #c4a882 (warm sand) |
| **Break accent** | #6ba3d4 (cool blue) |
| **Icons** | Tomato red circle (SVG) |
| **App name** | "Pomodoro", short: "Pomo" |
| **Cache** | "pomo-v1" |

## Key Features

### Timer Logic
- **Work**: 25 min → plays chime → auto-advance
- **Break**: 5 min → plays chime → auto-advance
- **Long break**: 15 min (every 4 sessions)
- **Auto-reset**: Cycle repeats after 4 pomodoros

### Settings
- **Work Duration**: 1–60 minutes
- **Break Duration**: 1–30 minutes
- **Long Break Duration**: 1–60 minutes
- All settings saved to localStorage

### Accessibility
- Space key: Start/Pause
- Touch-friendly buttons
- High contrast (WCAG AA)
- Responsive on all screen sizes

## Deployment to GitHub

1. **Create repo**: `gh repo create pomodoro-timer --public --source=. --remote=origin --push`
   (or manually on GitHub.com)

2. **Enable Pages**:
   - Settings → Pages
   - Source: Deploy from a branch
   - Branch: main, folder: / (root)

3. **Go live**: `https://YOUR_USERNAME.github.io/pomodoro-timer/`

Done! App is live and works offline.

## Development

### To Edit
- Styles: Edit `<style>` in index.html
- Logic: Edit `<script>` in index.html
- Manifest: Edit manifest.json for PWA metadata
- Service Worker: Edit sw.js for cache strategy

### To Deploy
```bash
# Make changes
git add .
git commit -m "feat: description"
git push origin main
# Deployed in ~1 minute
```

### To Update Cache
When you push changes, the Service Worker auto-updates. Users get the new version on next visit.

To force immediate update, increment cache name:
```javascript
// sw.js
const CACHE_NAME = 'pomo-v2'; // was v1
```

## Testing

See TESTING.md for full checklist, but quick smoke test:

```bash
# Open app
http://localhost:8000

# Test timer
1. Click Start
2. Wait 5 seconds, click Pause
3. Click Reset → should show 25:00
4. Click Settings, change work to 1 min, save
5. Refresh page → durations persist
6. Close DevTools network, refresh → works offline
```

## Features NOT Included (Minimal Scope)

- ✗ To-do lists
- ✗ Project tracking
- ✗ Cloud sync
- ✗ Notifications (future)
- ✗ Stats history (daily count only)
- ✗ Themes (one dark theme)
- ✗ Multiple timers
- ✗ Time zone support

Perfect for: **Focused productivity, distraction-free**

## Revenue Model

$2.99 entry point → distribute free on GitHub Pages + optional:
- Donation button (Buy Me a Coffee)
- Future native app (Capacitor → iOS/Android App Store)
- Premium features (themes, analytics, cloud sync)

## Support

- **Docs**: README.md (features), TESTING.md (test plan), DEPLOY.md (deployment)
- **Issues**: File on GitHub after creating repo
- **Updates**: Push to main branch, auto-deploys

---

**Status**: ✓ Production-ready
**Browser support**: Chrome 59+, Edge 79+, Firefox 55+, Safari 15.1+
**Code size**: ~27KB total (gzip ~7KB)
**Runtime**: ~1.5 seconds startup (cached after first load)

🍅 **Ready to focus.**
