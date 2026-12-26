"""Builds the SVG favicon, PNG favicon, Apple touch icon, and PWA icons from
the portfolio's SignatureMark: the folded A with two contactless NFC waves
finished in brushed champagne gold over midnight obsidian (#0D1117).

    python3 tool/make_icons.py
"""
import math
from PIL import Image, ImageDraw

SS = 4  # 4x supersampling for crisp anti-aliased edges

# Palette matching lib/core/theme/tokens/colors.dart
OBSIDIAN_CENTER = (0x1A, 0x23, 0x30)  # AppColors.darkCardHover
OBSIDIAN_MID = (0x0D, 0x11, 0x17)     # AppColors.darkSurface
OBSIDIAN_EDGE = (0x09, 0x0C, 0x11)    # AppColors.darkNight

GOLD_STOPS = [
    (0.00, (0xF8, 0xF6, 0xF1)),  # AppColors.ivory
    (0.42, (0xF2, 0xD2, 0x91)),  # AppColors.goldSoft
    (0.82, (0xE7, 0xC0, 0x78)),  # AppColors.gold
    (1.00, (0xD2, 0xA6, 0x57)),  # burnished champagne edge
]

# SignatureMark vector geometry (from signature_mark.dart viewBox 0..40.25, 3..29)
A_OUTER = [
    (0.0, 29.0),
    (11.0, 3.0),
    (18.0, 3.0),
    (29.0, 29.0),
    (22.0, 29.0),
    (14.5, 10.0),
    (7.0, 29.0),
]
A_DELTA = [
    (11.5, 26.0),
    (14.5, 19.0),
    (17.5, 26.0),
]
ARC_CENTER = (21.0, 15.0)
ARC_RADII = (12.0, 18.0)
ARC_HALF_ANGLE = 0.57
ARC_STROKE = 2.5

# Visual bounding box of the mark (including stroke half-width)
MARK_MIN_X = 0.0
MARK_MAX_X = 21.0 + 18.0 + ARC_STROKE / 2.0  # 40.25
MARK_MIN_Y = 3.0
MARK_MAX_Y = 29.0
MARK_W = MARK_MAX_X - MARK_MIN_X
MARK_H = MARK_MAX_Y - MARK_MIN_Y


def _lerp_color(stops, t):
    t = max(0.0, min(1.0, t))
    for (t0, c0), (t1, c1) in zip(stops, stops[1:]):
        if t <= t1:
            f = (t - t0) / (t1 - t0)
            return tuple(round(a + (b - a) * f) for a, b in zip(c0, c1))
    return stops[-1][1]


def _obsidian_canvas(size):
    """Obsidian background with subtle top-left studio glow."""
    img = Image.new('RGBA', (size, size))
    px = img.load()
    cx, cy = size * 0.28, size * 0.22
    max_r = size * 0.95
    for y in range(size):
        dy = y - cy
        for x in range(size):
            dx = x - cx
            t = min(1.0, math.hypot(dx, dy) / max_r)
            if t < 0.55:
                u = t / 0.55
                c = tuple(
                    round(OBSIDIAN_CENTER[i] +
                          (OBSIDIAN_MID[i] - OBSIDIAN_CENTER[i]) * u)
                    for i in range(3)
                )
            else:
                u = (t - 0.55) / 0.45
                c = tuple(
                    round(OBSIDIAN_MID[i] +
                          (OBSIDIAN_EDGE[i] - OBSIDIAN_MID[i]) * u)
                    for i in range(3)
                )
            px[x, y] = (*c, 255)
    return img


def _gold_gradient(size):
    """135deg brushed champagne gold gradient."""
    img = Image.new('RGBA', (size, size))
    px = img.load()
    denom = max(1, 2 * (size - 1))
    for y in range(size):
        for x in range(size):
            px[x, y] = (*_lerp_color(GOLD_STOPS, (x + y) / denom), 255)
    return img


def _draw_mark_mask(big, width_frac):
    """Draws the SignatureMark into an L-mode mask scaled cleanly to width_frac."""
    mask = Image.new('L', (big, big), 0)
    d = ImageDraw.Draw(mask)

    target_w = big * width_frac
    scale = target_w / MARK_W
    offset_x = (big - MARK_W * scale) / 2.0 - MARK_MIN_X * scale
    offset_y = (big - MARK_H * scale) / 2.0 - MARK_MIN_Y * scale

    def pt(x, y):
        return (offset_x + x * scale, offset_y + y * scale)

    d.polygon([pt(x, y) for x, y in A_OUTER], fill=255)
    d.polygon([pt(x, y) for x, y in A_DELTA], fill=255)

    stroke_r = (ARC_STROKE * scale) / 2.0
    steps = 160
    for radius in ARC_RADII:
        for i in range(steps + 1):
            theta = -ARC_HALF_ANGLE + (2.0 * ARC_HALF_ANGLE * i / steps)
            mx = ARC_CENTER[0] + radius * math.cos(theta)
            my = ARC_CENTER[1] + radius * math.sin(theta)
            cx, cy = pt(mx, my)
            d.ellipse(
                (cx - stroke_r, cy - stroke_r, cx + stroke_r, cy + stroke_r),
                fill=255,
            )
    return mask


def tile(size, *, rounded, width_frac, border_alpha=72):
    """Renders a supersampled brand icon tile."""
    big = size * SS
    canvas = _obsidian_canvas(big)

    # Subtle gold rim inside rounded app icons so dark edges separate cleanly
    # against dark OS taskbars / browser chrome.
    if rounded and border_alpha > 0:
        inset = max(1, round(big * 0.014))
        border_layer = Image.new('RGBA', (big, big), (0, 0, 0, 0))
        ImageDraw.Draw(border_layer).rounded_rectangle(
            (inset, inset, big - 1 - inset, big - 1 - inset),
            radius=max(1, round(big * rounded) - inset),
            outline=(0xF2, 0xD2, 0x91, border_alpha),
            width=max(2, round(big * 0.018)),
        )
        canvas = Image.alpha_composite(canvas, border_layer)

    gold = _gold_gradient(big)
    mark_mask = _draw_mark_mask(big, width_frac)
    gold.putalpha(mark_mask)
    canvas = Image.alpha_composite(canvas, gold)

    if rounded:
        alpha_mask = Image.new('L', (big, big), 0)
        ImageDraw.Draw(alpha_mask).rounded_rectangle(
            (0, 0, big - 1, big - 1),
            radius=round(big * rounded),
            fill=255,
        )
        canvas.putalpha(alpha_mask)

    return canvas.resize((size, size), Image.Resampling.LANCZOS)


def write_svg_favicon(path='web/favicon.svg'):
    """Writes a crisp vector SVG favicon matching SignatureMark."""
    svg = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64" width="64" height="64">
  <defs>
    <radialGradient id="obsidian" cx="28%" cy="22%" r="90%">
      <stop offset="0%" stop-color="#1A2330"/>
      <stop offset="55%" stop-color="#0D1117"/>
      <stop offset="100%" stop-color="#090C11"/>
    </radialGradient>
    <linearGradient id="gold" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#F8F6F1"/>
      <stop offset="45%" stop-color="#F2D291"/>
      <stop offset="100%" stop-color="#E7C078"/>
    </linearGradient>
  </defs>
  <rect x="1" y="1" width="62" height="62" rx="14" fill="url(#obsidian)" stroke="#F2D291" stroke-opacity="0.28" stroke-width="1.2"/>
  <g transform="translate(10.875, 15.2) scale(1.05)">
    <path d="M0 29 L11 3 L18 3 L29 29 L22 29 L14.5 10 L7 29 Z M11.5 26 L14.5 19 L17.5 26 Z" fill="url(#gold)"/>
    <path d="M31.1 8.53 A12 12 0 0 1 31.1 21.47" fill="none" stroke="url(#gold)" stroke-width="2.5" stroke-linecap="round"/>
    <path d="M36.15 5.29 A18 18 0 0 1 36.15 24.71" fill="none" stroke="url(#gold)" stroke-width="2.5" stroke-linecap="round"/>
  </g>
</svg>
"""
    with open(path, 'w', encoding='utf-8') as f:
        f.write(svg)
    print('wrote', path, '(vector SVG)')


if __name__ == '__main__':
    write_svg_favicon()
    outputs = {
        # Browser tab fallback PNG: rounded obsidian badge, prominent mark.
        'web/favicon.png': tile(48, rounded=0.22, width_frac=0.70),
        # iOS rounds corners itself and strips alpha: full-bleed obsidian.
        'web/icons/apple-touch-icon.png': tile(180, rounded=0, width_frac=0.64),
        'web/icons/Icon-192.png': tile(192, rounded=0.22, width_frac=0.66),
        'web/icons/Icon-512.png': tile(512, rounded=0.22, width_frac=0.66),
        # Maskable icons: full-bleed obsidian, mark centered within 80% safe circle.
        'web/icons/Icon-maskable-192.png': tile(192, rounded=0, width_frac=0.52),
        'web/icons/Icon-maskable-512.png': tile(512, rounded=0, width_frac=0.52),
    }
    for path, img in outputs.items():
        img.save(path, optimize=True)
        print('wrote', path, img.size)
