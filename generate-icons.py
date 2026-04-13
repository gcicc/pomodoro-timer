"""Icons for Pomodoro Timer."""
try:
    from PIL import Image, ImageDraw
except ImportError:
    import subprocess, sys
    subprocess.check_call([sys.executable, "-m", "pip", "install", "Pillow"])
    from PIL import Image, ImageDraw
from pathlib import Path

SIZES = {"icon-180.png": 180, "icon-192.png": 192, "icon-512.png": 512}
ROOT = Path(__file__).parent

for fname, size in SIZES.items():
    img = Image.new("RGBA", (size, size), (13, 17, 23, 255))
    draw = ImageDraw.Draw(img)
    cx, cy = size // 2, size // 2 + size // 16
    r = size // 3
    # Tomato body
    draw.ellipse([cx - r, cy - r, cx + r, cy + r], fill=(196, 60, 50, 200))
    # Stem
    sw = max(2, size // 30)
    draw.line([cx, cy - r, cx, cy - r - size // 8], fill=(76, 140, 50, 200), width=sw)
    # Leaf
    draw.ellipse([cx + 2, cy - r - size // 10, cx + size // 8, cy - r + size // 20], fill=(76, 140, 50, 160))
    # Circle border
    m = size // 7
    draw.ellipse([m, m, size - m, size - m], outline=(196, 168, 130, 40), width=max(1, size // 80))
    img.save(ROOT / fname)

print("  pomodoro: icons done")
