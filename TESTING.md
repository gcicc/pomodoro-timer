# Testing Guide

## Quick Start

```bash
# Terminal 1: Start local server
cd C:/Users/gcicc/Dropbox/01-Active-Projects/MobileTapper/pomodoro
python -m http.server 8000

# Terminal 2: Open browser
# Desktop: http://localhost:8000
# Mobile: http://<your-computer-ip>:8000
```

## Manual Testing Checklist

### Core Timer Functionality

- [ ] **App loads**: Page displays correctly, no console errors
- [ ] **Display shows**: "25:00" on initial load
- [ ] **Start button works**: Click "Start" → timer counts down
- [ ] **Pause works**: Timer pauses at current time
- [ ] **Resume works**: Click "Resume" → timer continues from paused time
- [ ] **Reset works**: Click "Reset" → timer returns to "25:00"

### Session Flow

- [ ] **Work → Break**: At 25:00, work session completes
  - Chime sound plays
  - Display changes to "5:00" (or custom break duration)
  - Label changes from "Work Session" to "Short Break"
  - Session counter stays at "Pomodoro 1 of 4"
  
- [ ] **Break → Work (1 of 3)**: After 5-min break ends
  - Chime plays
  - Display shows "25:00"
  - Label shows "Work Session"
  - Counter shows "Pomodoro 2 of 4"

- [ ] **Long Break (4th session)**: After 4th work session
  - Break shows "15:00" (or custom long break duration)
  - Label shows "Long Break"
  - Next work session resets counter to "1 of 4"

### Color Transitions

- [ ] **Work session**: Warm sand/orange tones
  - Background: Dark brown gradient
  - Display: #c4a882 (warm sand)
  - Session label: Same warm sand
  
- [ ] **Break session**: Cool blue tones
  - Background: Dark blue-gray gradient
  - Display: #6ba3d4 (cool blue)
  - Session label: Same cool blue

### Settings

- [ ] **Open settings**: Click gear icon (top-right)
- [ ] **Change work duration**: Edit to 1 minute, save
  - Timer resets to "1:00"
  - Work session uses new duration
  
- [ ] **Change break duration**: Edit to 2 minutes, save
  - Next break uses "2:00"
  
- [ ] **Change long break**: Edit to 5 minutes, save
  - Next long break uses "5:00"
  
- [ ] **Settings persist**: Refresh page → durations remain saved
- [ ] **Invalid input**: Try negative or zero → stays at current value

### Daily Counter

- [ ] **Shows on load**: "Today: 0 sessions" (or higher if session completed today)
- [ ] **Increments**: Complete a work session (via settings: 1-min work)
  - Counter shows "Today: 1 sessions"
  
- [ ] **Persists**: Refresh page → counter unchanged
- [ ] **Resets**: At midnight (next day), counter resets to 0

### Onboarding

- [ ] **Shows on first visit**: After clearing localStorage
  - Overlay displays with Pomodoro icon
  - Text explains the technique
  - "Start" button visible
  
- [ ] **Close onboarding**: Click "Start" → overlay hides
- [ ] **Open from info button**: Click "ℹ" button (top-left) → onboarding shows again
- [ ] **Never shows again**: Close onboarding → refresh → overlay gone

### Sound (Chime)

- [ ] **Work → Break**: Chime plays (sine wave)
- [ ] **Break → Work**: Chime plays
- [ ] **No errors**: Check browser console for Web Audio API errors

### Accessibility

- [ ] **Keyboard navigation**: Tab through buttons
- [ ] **Space to start/pause**: Press Space while not in settings
- [ ] **Color contrast**: Text readable on dark background
- [ ] **Mobile touch**: All buttons easy to tap
- [ ] **No layout shifts**: Timer display stable

## PWA & Service Worker Testing

### Installation (Mobile/Desktop)

1. Open in Chrome (Android) or Firefox (Desktop) or Edge
2. Look for install prompt (banner or menu option)
3. Tap "Install app" or "Add to Home Screen"
4. App icon appears on home screen
5. Launch from home screen → full-screen app mode

### Offline Testing

1. Start timer on work session
2. Disconnect network (unplug WiFi or enable flight mode)
3. Timer continues running
4. Refresh page → still works offline
5. Settings still accessible
6. Reconnect network → nothing breaks

### Service Worker Inspection

Open DevTools → Application tab:

- [ ] **Manifest**: Check manifest.json loads correctly
- [ ] **Service Workers**: Registered, active status
- [ ] **Cache Storage**: `pomo-v1` cache exists
  - Contains: index.html, manifest.json, sw.js
  
- [ ] **Update**: Edit index.html, refresh twice
  - New version in cache after second refresh

### Wake Lock (Mobile Only)

1. Enable on work session (wake lock active)
2. Screen should stay on during work
3. When paused or on break: screen can turn off
4. Unlocks on pause/reset

## Responsive Design Testing

### Desktop (1920×1080)
- [ ] Timer centered, readable
- [ ] All buttons accessible
- [ ] No horizontal scroll

### Tablet (768×1024)
- [ ] Layout adapts well
- [ ] Touch targets large enough

### Mobile Portrait (375×667)
- [ ] Timer large and readable
- [ ] Buttons stack appropriately
- [ ] No overlapping elements
- [ ] Settings modal fits screen

### Mobile Landscape (667×375)
- [ ] Content doesn't overflow
- [ ] Buttons still accessible

## Browser Compatibility

| Browser | Version | Status | Notes |
|---------|---------|--------|-------|
| Chrome | 59+ | ✓ Full | Service Worker, Web Audio, Wake Lock |
| Edge | 79+ | ✓ Full | Chromium-based, all features |
| Firefox | 55+ | ⚠ Partial | No Wake Lock, rest works |
| Safari | 15.1+ | ⚠ Partial | Limited PWA, Service Worker OK |
| Mobile Safari | 15.1+ | ⚠ Partial | Can install, limited offline |

## Performance Testing

Open DevTools → Lighthouse:

- [ ] **Performance**: Score 90+
- [ ] **Accessibility**: Score 90+
- [ ] **Best Practices**: Score 85+
- [ ] **PWA**: Score 90+
- [ ] **SEO**: Score 90+

Run audit on both mobile and desktop.

## Sound Testing

Open DevTools → Console:

```javascript
// Test chime manually
const audioCtx = new (window.AudioContext || window.webkitAudioContext)();
const now = audioCtx.currentTime;
const osc = audioCtx.createOscillator();
const gain = audioCtx.createGain();
osc.connect(gain);
gain.connect(audioCtx.destination);
osc.frequency.setValueAtTime(528, now);
osc.frequency.exponentialRampToValueAtTime(264, now + 0.5);
gain.gain.setValueAtTime(0.3, now);
gain.gain.exponentialRampToValueAtTime(0.01, now + 0.5);
osc.start(now);
osc.stop(now + 0.5);
```

Should hear a descending chime tone.

## LocalStorage Data Inspection

Open DevTools → Application → LocalStorage:

```javascript
// Check all stored data
console.log('Settings:', JSON.parse(localStorage.getItem('pomodoroSettings')));
console.log('Session count:', localStorage.getItem('pomodoroSessionCount'));
console.log('Last date:', localStorage.getItem('pomodoroLastDate'));
console.log('Onboarded:', localStorage.getItem('pomodoroOnboarded'));

// Clear all data (reset app)
localStorage.clear();
```

## Stress Testing

- [ ] **Quick start/stop**: Click start/pause 10 times → no lag
- [ ] **Rapid settings changes**: Change durations 5 times → app stable
- [ ] **Long session**: Let timer run for 1+ hour → no memory leak
- [ ] **Many days**: Increment daily counter for 10 days → persists correctly

## Known Limitations

1. **No cloud sync**: Settings only on this device
2. **No notifications**: Currently silent (browser notifications not implemented)
3. **No statistics**: Daily count only, no historical data
4. **Firefox**: No wake lock (screen can turn off during work)
5. **Safari**: Limited offline support, PWA features vary by version

## Troubleshooting

### Service Worker Not Registering
```javascript
// Check registration
navigator.serviceWorker.getRegistration().then(reg => {
  console.log('Registered:', reg ? 'Yes' : 'No');
});
```
Solution: Ensure HTTPS (or localhost), check console for errors.

### Timer Doesn't Continue Offline
- Verify Service Worker is active (DevTools → Application)
- Check cache contains index.html
- Try hard refresh: Ctrl+Shift+R (or Cmd+Shift+R on Mac)

### Sound Not Playing
- Check browser volume (not muted)
- Check console for Web Audio API errors
- Try in different browser
- Ensure page is focused when sound should play

### Settings Not Saving
- Check browser allows localStorage (not in private/incognito)
- Verify localStorage quota (usually 5-10MB)
- Check for browser extensions blocking storage

## Final Sign-Off

All tests pass ✓ → Ready for deployment
