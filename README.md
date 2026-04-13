# Pomodoro Timer

A minimal, elegant Progressive Web App for the Pomodoro Technique. Focus for 25 minutes, rest for 5, and build productive momentum.

## Features

- **Standard Pomodoro**: 25-minute work sessions with 5-minute breaks
- **Long Breaks**: 15-minute break after every 4 sessions
- **Customizable Durations**: Adjust work, break, and long break times in settings
- **Offline Support**: Works completely offline as a Progressive Web App
- **Wake Lock**: Screen stays on during active work sessions
- **Ambient Chime**: Gentle bowl chime sound at session transitions
- **Daily Stats**: Track sessions completed today
- **Dark Theme**: Minimal, distraction-free design with warm and cool color transitions
- **Responsive**: Perfect on mobile, tablet, and desktop

## Installation

### Install as App (Recommended)

1. Open in a mobile browser or modern desktop browser
2. Tap the menu button (three dots or share icon)
3. Select "Install app" or "Add to Home Screen"
4. The app is now available offline

### Run Locally

```bash
# Python 3.11+
python -m http.server 8000

# Or Node.js
npx http-server

# Or using live-server
npx live-server
```

Visit `http://localhost:8000`

## Design

- **Fonts**: Cormorant Garamond (serif) + Inter (sans-serif) from Google Fonts
- **Theme Colors**:
  - Dark background: `#0d1117`
  - Warm accent (work): `#c4a882`
  - Cool accent (break): `#6ba3d4`
- **Icons**: Tomato SVG-based
- **UI**: Minimal, keyboard-friendly, touch-optimized

## Usage

1. **Start**: Press "Start" to begin a 25-minute work session
2. **Customize**: Click the gear icon to adjust durations
3. **Reset**: Click "Reset" to stop and restart
4. **Info**: Click the info icon to view onboarding instructions

### Keyboard Shortcuts

- **Space**: Start/Pause timer

### Settings

- Work Duration: 1–60 minutes (default: 25)
- Break Duration: 1–30 minutes (default: 5)
- Long Break Duration: 1–60 minutes (default: 15)

## Data Storage

All settings and session counts are stored locally in your browser (`localStorage`):
- `pomodoroSettings`: Custom durations
- `pomodoroSessionCount`: Today's session count
- `pomodoroLastDate`: Date for daily reset
- `pomodoroOnboarded`: Onboarding completion flag

No data is sent to any server.

## Technical Details

### Service Worker

The app uses a Service Worker (`sw.js`) to:
- Cache all assets on first visit
- Serve cached content offline
- Update cache automatically

Cache name: `pomo-v1`

### Web APIs Used

- **Service Workers**: Offline support & caching
- **Web Audio API**: Chime sound generation
- **Screen Wake Lock**: Keep screen on during work
- **localStorage**: Persistent settings & stats
- **Progressive Web App**: Installable home screen app

## Browser Support

- Chrome/Edge 59+
- Firefox 55+
- Safari 15.1+ (partial PWA support)
- Requires HTTPS in production (HTTP OK for localhost)

## License

Free and open-source.

## Notes

- The app works best on mobile devices (portrait orientation optimized)
- Wake Lock is only active during work sessions on supported devices
- Chime uses Web Audio API sine wave synthesis (no external audio files)
- All data is stored locally — no cloud sync or accounts required
