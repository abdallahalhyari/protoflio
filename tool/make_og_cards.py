"""Builds the link previews: 1200x630 cards and /work/<slug>/ share pages.

    python3 tool/make_og_cards.py

Writes web/og/<slug>.jpg from assets/images/projects/<slug>.webp, and the
homepage card web/og-image.png from assets/my_image.webp, and a
share page per study at web/work/<slug>/index.html. Link-preview crawlers
never see the `#work/<slug>` fragment the app routes on, so shared case
study links used to preview as the homepage. Each share page carries the
study's own tags and forwards people to `/#work/<slug>`. Re-run after
changing a title, summary, headline metric, artwork or the headshot.
"""
import html
import json
import os

from PIL import Image, ImageDraw, ImageFont

W, H = 1200, 630
STUDIES = {
    'nathealth': ('NatHealth Mobile Suite', None,
                  'ISO-7816 NFC claims, NatRing BLE ECG & Compliance System'),
    'eskadenia': ('E-Learning & Healthcare Enterprise Suite', None,
                  'Modular MVVM Flutter refactor for hospital and university platforms'),
    'solutions': ('Loyalty Rewards & Ephemeral Social Media Apps', None,
                  'Shared Flutter design system and hardware-accelerated video stories'),
    'fais': ('M-Commerce & Media-Streaming Clients', None,
             'Checkout that is safe to retry, and streaming that keeps playing'),
    'raqibjo': ('RaqibJo — Android Family Safety', None,
                'Foreground GPS tracking, geofence boundary alerts and SOS WebRTC'),
}
DISPLAY = 'fonts/InstrumentSerif-Regular.ttf'  # cover display serif
SANS = 'fonts/ReadexPro.ttf'     # everything else (variable weight)

# The site's dark theme (lib/core/theme/tokens/colors.dart).
INK_TOP = (24, 22, 20)       # darkCard (#181614)
INK = (14, 13, 12)           # darkSurface (#0E0D0C)
INK_BOTTOM = (9, 8, 7)       # darkNight / ink950 (#090807)
GOLD = (231, 192, 120)       # contact gold (#E7C078)
GOLD_SOFT = (242, 210, 145)  # goldSoft (#F2D291), figures on obsidian
TEXT = (248, 246, 241)       # ivory (#F8F6F1)
MUTED = (214, 209, 201)      # darkSupportingText (#D6D1C9)
RULE = (46, 42, 38)          # darkSurfaceElevated (#2E2A26)


def sans(size, weight='Regular'):
    font = ImageFont.truetype(SANS, size)
    font.set_variation_by_name(weight)
    return font


def ink_background():
    img = Image.new('RGB', (W, H))
    d = ImageDraw.Draw(img)
    for y in range(H):
        t = y / (H - 1)
        a, b = (INK_TOP, INK) if t < 0.5 else (INK, INK_BOTTOM)
        u = t * 2 if t < 0.5 else (t - 0.5) * 2
        d.line([(0, y), (W, y)],
               fill=tuple(round(a[i] + (b[i] - a[i]) * u) for i in range(3)))
    return img.convert('RGBA')


def wrap(draw, text, font, width):
    lines, line = [], ''
    for word in text.split():
        trial = f'{line} {word}'.strip()
        if draw.textlength(trial, font=font) <= width:
            line = trial
        else:
            lines.append(line)
            line = word
    return lines + [line]


def card(slug, title, metric, caption):
    """web/og/<slug>.jpg: the study's artwork, its title and one figure."""
    art = Image.open(f'assets/images/projects/{slug}.webp').convert('RGB')
    scale = max(W / art.width, H / art.height)
    art = art.resize((round(art.width * scale), round(art.height * scale)),
                     Image.LANCZOS)
    left, top = (art.width - W) // 2, (art.height - H) // 2
    img = art.crop((left, top, left + W, top + H)).convert('RGBA')

    # Fade the artwork into ink from the left so the text sits on ink.
    scrim = Image.new('RGBA', (W, H))
    px = scrim.load()
    for x in range(W):
        a = int(250 * max(0.0, min(1.0, 1.3 - x / (W * 0.7))))
        for y in range(H):
            px[x, y] = (*INK, a)
    img = Image.alpha_composite(img, scrim)
    d = ImageDraw.Draw(img)

    x, max_w = 72, 620
    d.text((x, 72), 'Case study', font=sans(26, 'Medium'), fill=MUTED)

    title_font = sans(52, 'Bold')
    y = 116
    for line in wrap(d, title, title_font, max_w):
        d.text((x, y), line, font=title_font, fill=TEXT)
        y += 64

    y += 28
    if metric:
        d.text((x, y), metric, font=sans(88, 'Bold'), fill=GOLD_SOFT)
        y += 112
    caption_font = sans(28 if metric else 36)
    for line in wrap(d, caption, caption_font, max_w):
        d.text((x, y), line, font=caption_font, fill=TEXT)
        y += 38 if metric else 48

    d.text((x, H - 72), f'alhyari.web.app/work/{slug}',
           font=sans(24, 'Medium'), fill=MUTED)
    img.convert('RGB').save(f'web/og/{slug}.jpg', quality=86, optimize=True,
                            progressive=True)


def home_card():
    """web/og-image.png: the site's cover as a card. Name, role and
    availability on ink; the colour portrait on its white print."""
    img = ink_background()
    d = ImageDraw.Draw(img)

    # Portrait: transparent cutout on a subtle studio-lit obsidian backdrop,
    # matching the cover's ProfilePanel pedestal.
    cut = Image.open('assets/my_image.webp').convert('RGBA')
    cw, ch = cut.size
    photo = Image.new('RGBA', (cw, ch))
    px = photo.load()
    cx, cy = cw * 0.5, ch * 0.32
    max_r = max(cw, ch) * 0.78
    c0, c1 = (33, 31, 28), (24, 22, 20)  # AppColors.ink800 -> AppColors.darkCard
    for y in range(ch):
        dy = y - cy
        for x in range(cw):
            dx = x - cx
            t = min(1.0, ((dx * dx + dy * dy) ** 0.5) / max_r)
            px[x, y] = (
                round(c0[0] + (c1[0] - c0[0]) * t),
                round(c0[1] + (c1[1] - c0[1]) * t),
                round(c0[2] + (c1[2] - c0[2]) * t),
                255,
            )
    photo = Image.alpha_composite(photo, cut).convert('RGB')
    ph = 486
    pw = round(photo.width * ph / photo.height)
    photo = photo.resize((pw, ph), Image.LANCZOS)
    px0, py0 = W - 72 - pw, (H - ph) // 2
    mask = Image.new('L', (pw, ph), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, pw - 1, ph - 1), 10,
                                           fill=255)
    img.paste(photo, (px0, py0), mask)
    d.rounded_rectangle((px0 - 1, py0 - 1, px0 + pw, py0 + ph), 11,
                        outline=RULE, width=2)

    x = 72
    name = ImageFont.truetype(DISPLAY, 112)
    d.text((x, 102), 'Abdallah', font=name, fill=TEXT)
    d.text((x, 206), 'Alhyari', font=name, fill=GOLD)
    d.text((x, 342), 'Senior Flutter & Android engineer',
           font=sans(30, 'SemiBold'), fill=TEXT)
    y = 394
    for line in wrap(d, 'Available now for remote and contract work. '
                        'On-site in Brno from February 2027.', sans(26), 560):
        d.text((x, y), line, font=sans(26), fill=MUTED)
        y += 36
    d.text((x, H - 72), 'alhyari.web.app', font=sans(24, 'Medium'),
           fill=MUTED)
    # Quantize to 256 adaptive colors so og-image.png stays crisp (~120-160 KB
    # vs ~460 KB 24-bit RGB) for fast link-preview crawler fetches.
    optimized = img.convert('RGB').quantize(
        colors=256,
        method=Image.Quantize.FASTOCTREE,
        dither=Image.Dither.FLOYDSTEINBERG,
    )
    optimized.save('web/og-image.png', optimize=True)


SUMMARIES = {
    'nathealth': 'At NatHealth, I built ISO-7816 NFC checks for E-Health Gate, '
                 'live 30s ECG waveforms for NatRing, and insurer complaint '
                 'tracking in the Compliance System.',
    'eskadenia': 'I rebuilt Flutter screens at ESKADENIA so hospital staff could scroll '
                 'through dense tables at 60 FPS and look up cached records offline.',
    'solutions': 'At Solutions Now, I built voucher scanning and resumable photo uploads. '
                 'Both Flutter apps launched on time for iOS and Android.',
    'fais': 'At FuAIS, I made payment retries safe after a lost connection and kept '
            'workout audio playing when the phone was locked.',
    'raqibjo': 'Native Android graduation project pairing foreground GPS tracking, '
               'safety-radius boundary alerts, one-tap SOS pushes and WebRTC family calls.',
}

PAGE = """<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- Generated by tool/make_og_cards.py. Edit there, not here. -->
  <title>{title} — case study by Abdallah Alhyari</title>
  <meta name="description" content="{summary}">
  <link rel="canonical" href="{url}">
  <meta name="author" content="Abdallah Alhyari">
  <meta name="robots" content="index, follow, max-image-preview:large">
  <meta property="og:type" content="article">
  <meta property="og:locale" content="en_US">
  <meta property="og:site_name" content="Abdallah Alhyari">
  <meta property="og:title" content="{title} — case study">
  <meta property="og:description" content="{summary}">
  <meta property="og:url" content="{url}">
  <meta property="og:image" content="{image}">
  <meta property="og:image:secure_url" content="{image}">
  <meta property="og:image:type" content="image/jpeg">
  <meta property="og:image:width" content="1200">
  <meta property="og:image:height" content="630">
  <meta property="og:image:alt" content="{alt}">
  <script type="application/ld+json">{breadcrumb}</script>
  <script type="application/ld+json">{schema}</script>
  <meta name="theme-color" content="#0E0D0C">
  <style>
    html, body {{ margin: 0; height: 100%; background: #0E0D0C; color: #F8F6F1;
      font: 16px/1.5 system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; }}
    main {{ min-height: 100%; display: grid; place-items: center; padding: 24px;
      box-sizing: border-box; text-align: center; }}
    article {{ max-width: 60ch; }}
    a {{ color: #F2D291; }}
  </style>
  <script>
    // People go straight to the case study; crawlers read the tags above.
    location.replace('/' + location.search + '#work/{slug}');
  </script>
</head>
<body>
  <main>
    <article>
      <h1>{title}</h1>
      <p>{summary}</p>
      <p><a href="/#work/{slug}">Open interactive case study</a></p>
      <p><a href="/#case-study-{slug}">Read the project summary by Abdallah Alhyari</a></p>
    </article>
  </main>
</body>
</html>
"""


def share_page(slug, title, metric, caption):
    esc = lambda s: html.escape(s, quote=True)
    url = f'https://alhyari.web.app/work/{slug}/'
    image = f'https://alhyari.web.app/og/{slug}.jpg'
    schema = {
        '@context': 'https://schema.org',
        '@type': 'Article',
        '@id': url,
        'url': url,
        'headline': title,
        'description': SUMMARIES[slug],
        'author': {
            '@type': 'Person',
            '@id': 'https://alhyari.web.app/#person',
            'name': 'Abdallah Alhyari',
            'url': 'https://alhyari.web.app/',
        },
        'image': image,
    }
    breadcrumb = {
        '@context': 'https://schema.org',
        '@type': 'BreadcrumbList',
        'itemListElement': [
            {
                '@type': 'ListItem',
                'position': 1,
                'name': 'Home',
                'item': 'https://alhyari.web.app/',
            },
            {
                '@type': 'ListItem',
                'position': 2,
                'name': 'Work',
                'item': 'https://alhyari.web.app/#work',
            },
            {
                '@type': 'ListItem',
                'position': 3,
                'name': title,
                'item': url,
            },
        ],
    }
    out = PAGE.format(
        schema=json.dumps(schema, ensure_ascii=False).replace('<', r'\u003c'),
        breadcrumb=json.dumps(breadcrumb, ensure_ascii=False).replace('<', r'\u003c'),
        slug=slug,
        title=esc(title),
        summary=esc(SUMMARIES[slug]),
        alt=esc(f'{title}: {metric} {caption}' if metric else f'{title}: {caption}'),
        url=url, image=image,
    )
    os.makedirs(f'web/work/{slug}', exist_ok=True)
    with open(f'web/work/{slug}/index.html', 'w', encoding='utf-8') as f:
        f.write(out)


if __name__ == '__main__':
    for slug, (title, metric, caption) in STUDIES.items():
        card(slug, title, metric, caption)
        share_page(slug, title, metric, caption)
        print('wrote', f'web/og/{slug}.jpg', f'web/work/{slug}/index.html')
    home_card()
    print('wrote web/og-image.png')
