#!/bin/bash
# Pomodoro Timer — Local Development Server

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "${BLUE}🍅 Pomodoro Timer PWA${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "Starting local development server..."
echo ""

# Change to script directory
cd "$SCRIPT_DIR"

# Check if Python is available
if command -v python3 &> /dev/null; then
    PYTHON="python3"
elif command -v python &> /dev/null; then
    PYTHON="python"
else
    echo "Error: Python not found. Please install Python 3."
    exit 1
fi

# Check if port 8000 is available
if lsof -Pi :8000 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
    echo "⚠️  Port 8000 is already in use."
    echo "   Trying port 8001 instead..."
    PORT=8001
else
    PORT=8000
fi

echo -e "${GREEN}✓${NC} Server starting on port ${PORT}..."
echo ""
echo "Available at:"
echo -e "  ${BLUE}Local:       http://localhost:${PORT}${NC}"
echo -e "  ${BLUE}LAN:        http://$(hostname -I 2>/dev/null | awk '{print $1}'):${PORT}${NC}"
echo ""
echo "Instructions:"
echo "  1. Open the URL above in your browser"
echo "  2. Click 'Start' to begin a Pomodoro session"
echo "  3. To test offline: DevTools → Network → Offline"
echo "  4. Press Ctrl+C to stop the server"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Start server
$PYTHON -m http.server $PORT
