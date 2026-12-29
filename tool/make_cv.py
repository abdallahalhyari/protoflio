"""Builds the downloadable editorial resume PDF at web/cv.pdf.

    python3 tool/make_cv.py

Renders HTML/CSS using Chrome headless (--print-to-pdf) with the bundled
Instrument Serif display font and A» monogram, matching the quiet luxury
identity of the portfolio. Preserves exact career chronology and avoids
offline claims on NatHealth workflows.
"""
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent.parent
OUT_PDF = ROOT / 'web' / 'cv.pdf'
DISPLAY_FONT = (ROOT / 'fonts' / 'InstrumentSerif-Regular.ttf').resolve().as_uri()

CHROME_CANDIDATES = [
    '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',
    shutil.which('google-chrome') or '',
    shutil.which('chromium') or '',
]


def find_chrome() -> str:
    for path in CHROME_CANDIDATES:
        if path and Path(path).exists():
            return path
    raise RuntimeError(
        'Google Chrome / Chromium is required to render web/cv.pdf cleanly.'
    )


HTML_TEMPLATE = f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Abdallah Alhyari — CV</title>
<style>
  @font-face {{
    font-family: 'InstrumentSerif';
    src: url('{DISPLAY_FONT}') format('truetype');
    font-weight: 400;
    font-style: normal;
  }}

  @page {{
    size: A4 portrait;
    margin: 13mm 14mm 12mm 14mm;
  }}

  * {{
    box-sizing: border-box;
    margin: 0;
    padding: 0;
  }}

  :root {{
    --ink: #171B21;
    --ink-muted: #464D58;
    --ink-subtle: #666E7A;
    --gold: #8A621B;
    --gold-deep: #7B5412;
    --rule: #E2DDD2;
    --tint: #F6F3EC;
  }}

  body {{
    font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
    color: var(--ink);
    font-size: 9.15pt;
    line-height: 1.42;
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
  }}

  a {{
    color: inherit;
    text-decoration: none;
  }}

  .header {{
    padding-bottom: 7pt;
    border-bottom: 1.25pt solid var(--gold);
  }}

  .header-top {{
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    gap: 12pt;
  }}

  .brand {{
    display: flex;
    align-items: center;
    gap: 7pt;
  }}

  .monogram {{
    width: 19pt;
    height: 16pt;
    flex-shrink: 0;
  }}

  .name {{
    font-family: 'InstrumentSerif', Georgia, serif;
    font-size: 25pt;
    line-height: 1.02;
    font-weight: 400;
    letter-spacing: -0.3pt;
    color: #11151B;
  }}

  .location {{
    font-size: 8.7pt;
    color: var(--ink-muted);
    white-space: nowrap;
  }}

  .headline {{
    margin-top: 2pt;
    font-size: 10pt;
    font-weight: 600;
    color: var(--gold-deep);
  }}

  .contacts {{
    margin-top: 5pt;
    font-size: 7.9pt;
    color: var(--ink-muted);
    display: flex;
    flex-wrap: nowrap;
    align-items: center;
    gap: 3.5pt;
    white-space: nowrap;
  }}

  .contacts .sep {{
    color: #B4AC9B;
  }}

  .contacts a:hover {{
    color: var(--gold-deep);
  }}

  .callout {{
    margin-top: 8pt;
    background: var(--tint);
    border-left: 2.25pt solid var(--gold);
    border-radius: 3pt;
    padding: 6.5pt 9pt;
    font-size: 8.55pt;
    line-height: 1.42;
    color: #242933;
  }}

  .callout div + div {{
    margin-top: 2pt;
  }}

  .callout strong {{
    color: #12161C;
    font-weight: 600;
  }}

  section {{
    margin-top: 9pt;
  }}

  h2 {{
    display: flex;
    align-items: center;
    gap: 5pt;
    font-size: 10.1pt;
    font-weight: 700;
    letter-spacing: 0.15pt;
    color: #12161C;
    padding-bottom: 3pt;
    border-bottom: 0.75pt solid var(--rule);
    margin-bottom: 5.5pt;
  }}

  h2::before {{
    content: '';
    display: inline-block;
    width: 1.75pt;
    height: 10pt;
    background: var(--gold);
    border-radius: 1pt;
  }}

  .summary {{
    font-size: 8.8pt;
    line-height: 1.44;
    color: #222730;
  }}

  .skills-list {{
    display: flex;
    flex-direction: column;
    gap: 3pt;
    font-size: 8.65pt;
    line-height: 1.38;
  }}

  .skills-list strong {{
    font-weight: 700;
    color: #12161C;
  }}

  .role {{
    margin-top: 6.5pt;
  }}

  .role:first-of-type {{
    margin-top: 0;
  }}

  .role-head {{
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    gap: 8pt;
    margin-bottom: 2.5pt;
  }}

  .role-title {{
    font-size: 9.2pt;
    font-weight: 700;
    color: #12161C;
  }}

  .role-company {{
    color: var(--gold-deep);
  }}

  .role-meta {{
    font-size: 8.1pt;
    color: var(--ink-subtle);
    white-space: nowrap;
  }}

  ul {{
    padding-left: 12pt;
  }}

  li {{
    margin-bottom: 2.3pt;
    font-size: 8.6pt;
    line-height: 1.4;
    color: #222730;
  }}

  li strong {{
    font-weight: 700;
    color: #12161C;
  }}

  .page-break {{
    break-before: page;
    page-break-before: always;
  }}

  .work-item {{
    margin-top: 6.5pt;
  }}

  .work-item:first-of-type {{
    margin-top: 0;
  }}

  .work-head {{
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    gap: 8pt;
  }}

  .work-title {{
    font-size: 9pt;
    font-weight: 700;
    color: #12161C;
  }}

  .work-links {{
    font-size: 8.1pt;
    color: var(--gold-deep);
    font-weight: 500;
    white-space: nowrap;
  }}

  .work-desc {{
    margin-top: 1.5pt;
    font-size: 8.55pt;
    line-height: 1.4;
    color: #222730;
  }}

  .two-col {{
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14pt;
    align-items: start;
  }}

  .domain-block + .domain-block {{
    margin-top: 5pt;
  }}

  .domain-block {{
    font-size: 8.55pt;
    line-height: 1.4;
  }}

  .domain-block strong {{
    color: #12161C;
  }}

  .edu-item + .edu-item {{
    margin-top: 6pt;
  }}

  .edu-degree {{
    font-size: 8.85pt;
    font-weight: 700;
    color: #12161C;
  }}

  .edu-school {{
    font-size: 8.55pt;
    color: #2B313B;
  }}

  .edu-period {{
    font-size: 8.1pt;
    color: var(--ink-subtle);
  }}

  .languages {{
    font-size: 8.65pt;
    color: #222730;
  }}

  .languages strong {{
    color: #12161C;
  }}
</style>
</head>
<body>
  <header class="header">
    <div class="header-top">
      <div class="brand">
        <svg class="monogram" viewBox="0 0 40 31" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
          <path d="M0 29 L11 3 L18 3 L29 29 L22 29 L14.5 10 L7 29 Z M11.5 26 L14.5 19 L17.5 26 Z" fill="#8A621B"/>
          <path d="M31.1 8.53 A12 12 0 0 1 31.1 21.47" fill="none" stroke="#8A621B" stroke-width="2.4" stroke-linecap="round"/>
          <path d="M36.15 5.29 A18 18 0 0 1 36.15 24.71" fill="none" stroke="#8A621B" stroke-width="2.4" stroke-linecap="round"/>
        </svg>
        <h1 class="name">Abdallah Alhyari</h1>
      </div>
      <div class="location">Amman, Jordan · Relocating to Brno, Czechia (Feb 2027)</div>
    </div>
    <div class="headline">Senior Mobile Engineer | Flutter, Android (Kotlin), NFC Smart Cards &amp; BLE Wearables</div>
    <div class="contacts">
      <a href="mailto:alhyariabdallh@gmail.com">alhyariabdallh@gmail.com</a>
      <span class="sep">·</span>
      <a href="tel:+962787032264">+962 78 703 2264</a>
      <span class="sep">·</span>
      <a href="https://alhyari.web.app/">alhyari.web.app</a>
      <span class="sep">·</span>
      <a href="https://www.linkedin.com/in/abdallah-alhyari-95b915201/">linkedin.com/in/abdallah-alhyari-95b915201</a>
      <span class="sep">·</span>
      <a href="https://github.com/abdallahalhyari">github.com/abdallahalhyari</a>
    </div>
  </header>

  <div class="callout">
    <div><strong>Work Eligibility:</strong> Eligible to work in the Czech Republic without a separate work permit as a full-time student in an accredited Master’s programme (Mendel University in Brno).</div>
    <div><strong>Availability:</strong> Open for remote and contract mobile engineering roles immediately; on-site in Brno from February 2027.</div>
  </div>

  <section>
    <h2>Professional Summary</h2>
    <p class="summary">
      Senior mobile engineer shipping production Flutter and native Android applications since 2021 across healthcare, smart-card authentication, wearable biometrics, enterprise HIS/LMS, e-commerce, and real-time media domains. Experienced owning native hardware boundaries (ISO-7816 NFC smart cards, continuous BLE telemetry and live ECG), device-bound JWT security, encrypted SQLCipher persistence, Clean Architecture / BLoC state boundaries, and CI-enforced design-system guardrails. Relocating to Brno in February 2027 for an M.Sc. in Open Informatics at Mendel University and seeking senior mobile engineering roles within international teams.
    </p>
  </section>

  <section>
    <h2>Technical Skills</h2>
    <div class="skills-list">
      <div><strong>Mobile &amp; Languages:</strong> Dart, Flutter, Kotlin, Java, Native Android, iOS &amp; Swift (platform channels), CustomPainter, DevTools profiling</div>
      <div><strong>Hardware &amp; Protocols:</strong> ISO-7816 APDU NFC smart cards, BLE wearable streaming, live ECG telemetry, WorkManager, GPS &amp; Geofencing, WebRTC, FCM, QR/barcodes</div>
      <div><strong>Architecture &amp; State:</strong> Clean Architecture, MVVM, BLoC / Cubit, GoRouter (StatefulShellRoute), ordered modular DI, ADRs, CI screen guardrails</div>
      <div><strong>Security &amp; Data:</strong> Two-step JWT lifecycle, Keystore / encrypted secure storage, GUID device binding, RSA/AES/PBKDF2, SQLCipher, SQLite, MySQL, SQL Server</div>
      <div><strong>Cloud, APIs &amp; Tooling:</strong> REST &amp; SOAP integration, Firebase, AWS S3 &amp; CloudFront, Git, GitHub, Bitbucket, WCAG AA accessibility, Arabic RTL</div>
    </div>
  </section>

  <section>
    <h2>Professional Experience</h2>

    <div class="role">
      <div class="role-head">
        <div class="role-title">Senior Mobile Engineer · <span class="role-company">NatHealth</span></div>
        <div class="role-meta">Amman, Jordan · Nov 2024 – Present</div>
      </div>
      <ul>
        <li><strong>E-Health Gate (NFC Smart-Card Claims):</strong> Led native Kotlin ISO-7816 APDU NFC integration and designed the unified <strong>NFCCardReader</strong> interface across diagnosis, prescriptions, lab, radiology, physiotherapy, medical supplies, pharmacy, and claims workflows — replacing paper submissions with instant contactless validation.</li>
        <li><strong>NatRing (BLE Smart-Ring &amp; Live ECG):</strong> Architected continuous BLE wearable pairing, connection recovery, live 30s ECG waveform capture &amp; rhythm classification, HR/SpO2/HRV tracking, sleep hypnograms, 12-mode HR-zone/GPS workouts, and PDF/CSV/FHIR medical export through a unified <strong>TelemetryBloc</strong> pipeline (ADR-0004).</li>
        <li><strong>Encrypted Persistence &amp; Background Sync:</strong> Introduced a single-writer, 2s-batched SQLCipher ingestion service (ADR-0001) to eliminate concurrent write races under high-frequency BLE streams, paired with WorkManager background sync, status polling, and exponential-backoff retry protocols.</li>
        <li><strong>Security &amp; Governance:</strong> Built a two-step JWT token-lifecycle framework with encrypted secure storage, GUID-based device binding, and PII-safe logging; unified feature screens onto canonical CI-enforced <strong>AppScreen</strong> templates (ADR-0003) and an ordered modular DI graph across NatRing, E-Health Gate, and Compliance System.</li>
      </ul>
    </div>

    <div class="role">
      <div class="role-head">
        <div class="role-title">Flutter Developer · <span class="role-company">ESKADENIA Software</span></div>
        <div class="role-meta">Amman, Jordan · Dec 2022 – Nov 2024</div>
      </div>
      <ul>
        <li><strong>Healthcare &amp; Education Enterprise Clients:</strong> Built and refactored Flutter applications across Hospital Information Systems (HIS), Clinics, Lab/Radiology, Pharmacy, School Management, University Management, and Training Centres platforms.</li>
        <li><strong>Incremental MVVM Architecture Refactor:</strong> Decomposed legacy monolithic mobile codebases into decoupled, testable MVVM feature packages with typed REST API layers and cached repositories while keeping production deployments running continuously.</li>
        <li><strong>Performance &amp; Reliability:</strong> Profiled dense hospital tables and ward-tablet workflows with Flutter DevTools to reduce memory pressure, sustain smooth frame pacing, and strengthen stability across multi-hour clinical shifts.</li>
      </ul>
    </div>
  </section>

  <div class="page-break"></div>

  <section style="margin-top: 0;">
    <div class="role">
      <div class="role-head">
        <div class="role-title">Mobile Developer · <span class="role-company">Solutions Now IT</span></div>
        <div class="role-meta">Amman, Jordan · Nov 2021 – Dec 2022</div>
      </div>
      <ul>
        <li><strong>Consumer iOS &amp; Android Apps:</strong> Delivered a loyalty rewards redemption engine and a Snapchat-style ephemeral video and stories application on compressed release schedules.</li>
        <li><strong>Shared Design System &amp; Media Pipeline:</strong> Established reusable Flutter design tokens and component libraries shared across both apps, and built hardware-accelerated camera/video pipelines with background isolate compression before AWS S3 upload.</li>
        <li><strong>Backend Integration:</strong> Modeled dynamic REST datasets into typed client layers and documented reusable engineering patterns across iterative delivery cycles.</li>
      </ul>
    </div>

    <div class="role">
      <div class="role-head">
        <div class="role-title">Mobile Developer · <span class="role-company">Future Advanced Internet Solutions</span></div>
        <div class="role-meta">Amman, Jordan · Jul 2021 – Nov 2021</div>
      </div>
      <ul>
        <li><strong>M-Commerce Checkout Resilience:</strong> Coordinated end-to-end backend–frontend integration for an m-commerce platform using idempotent checkout flows, client-side state reconciliation, and defensive network interceptors to reduce failed orders and cart abandonment.</li>
        <li><strong>Media &amp; Real-Time Streaming:</strong> Engineered streaming and peer-to-peer WebRTC modules for a fitness and media-streaming application with foreground-service playback buffering resilient to OEM battery restrictions.</li>
        <li><strong>Production Diagnostics:</strong> Investigated and resolved live runtime issues through telemetry and data analysis, improving operational reliability and user satisfaction.</li>
      </ul>
    </div>
  </section>

  <section>
    <h2>Featured Engineering &amp; Open-Source Work</h2>

    <div class="work-item">
      <div class="work-head">
        <div class="work-title">Mizan ERP — Bilingual Flutter Web Business Suite Demo</div>
        <div class="work-links">
          <a href="https://abdallahalhyari.github.io/jordan-erp-demo/">Live Demo</a> ·
          <a href="https://github.com/abdallahalhyari/jordan-erp-demo">GitHub</a>
        </div>
      </div>
      <div class="work-desc">
        Interactive Arabic/English RTL/LTR enterprise workflow demo for a distributor in Jordan, featuring role switching across sales, van &amp; warehouse inventory, cheques, accounting, and simulated JoFotara e-invoicing.
      </div>
    </div>

    <div class="work-item">
      <div class="work-head">
        <div class="work-title">Interactive Engineering Portfolio — Flutter Web (WASM)</div>
        <div class="work-links">
          <a href="https://alhyari.web.app/">alhyari.web.app</a> ·
          <a href="https://github.com/abdallahalhyari">GitHub</a>
        </div>
      </div>
      <div class="work-desc">
        Production Flutter Web WASM application with trilingual English, Czech, and Arabic (RTL) localization, deep-linked case studies, Command Palette navigation, interactive NFC &amp; BLE telemetry walkthroughs, reduced-motion support, and automated accessibility, design-token, and performance test suites.
      </div>
    </div>

    <div class="work-item">
      <div class="work-head">
        <div class="work-title">RaqibJo — Android Child-Safety &amp; Parental Control Platform (B.Sc. Capstone)</div>
        <div class="work-links">
          <a href="https://alhyari.web.app/#work/raqibjo">Case Study</a>
        </div>
      </div>
      <div class="work-desc">
        Native Android (Java) graduation project at Al-Hussein Bin Talal University pairing foreground FusedLocationProvider GPS tracking, safety-radius geofence alerts, one-tap SOS pushes (FCM), Firestore/Realtime Database sync, and PeerJS/WebRTC family audio &amp; video.
      </div>
    </div>
  </section>

  <section>
    <h2>Domain Experience</h2>
    <div class="two-col">
      <div>
        <div class="domain-block"><strong>Healthcare &amp; Wearables:</strong> NFC smart-card claims, clinical provider modules, BLE smart-ring ECG &amp; vitals, FHIR export</div>
        <div class="domain-block"><strong>Security &amp; Identity:</strong> ISO-7816 smart cards, two-step JWT issuance, device binding, encrypted SQLCipher storage</div>
      </div>
      <div>
        <div class="domain-block"><strong>Enterprise &amp; Education:</strong> Hospital Information Systems (HIS), University/School LMS, bilingual ERP &amp; e-invoicing</div>
        <div class="domain-block"><strong>Consumer &amp; Media:</strong> M-commerce checkout, loyalty engines, ephemeral video/camera stories, WebRTC streaming</div>
      </div>
    </div>
  </section>

  <section class="two-col" style="margin-top: 10pt;">
    <div>
      <h2>Education</h2>
      <div class="edu-item">
        <div class="edu-degree">M.Sc. in Open Informatics</div>
        <div class="edu-school">Mendel University in Brno — Faculty of Business and Economics</div>
        <div class="edu-period">Brno, Czech Republic · Admitted, commencing February 2027</div>
      </div>
      <div class="edu-item">
        <div class="edu-degree">B.Sc. in Software Engineering</div>
        <div class="edu-school">Al-Hussein Bin Talal University</div>
        <div class="edu-period">Jordan · 2018 – 2021</div>
      </div>
    </div>
    <div>
      <h2>Certifications</h2>
      <ul>
        <li>Concurrent Programming with Android: Threads, Workers &amp; Kotlin Coroutines — LinkedIn Learning</li>
        <li>Flutter Development — Udemy</li>
        <li>Android App Development — Udemy</li>
        <li>Android App Development — One Million Arab Coders</li>
        <li>Multinational Communication in the Workplace — LinkedIn Learning</li>
      </ul>
    </div>
  </section>

  <section>
    <h2>Languages</h2>
    <p class="languages"><strong>English:</strong> Professional working proficiency (international engineering teams) · <strong>Arabic:</strong> Native</p>
  </section>
</body>
</html>
"""


def build_pdf() -> None:
    chrome = find_chrome()
    with tempfile.TemporaryDirectory() as tmp:
        html_path = Path(tmp) / 'cv.html'
        html_path.write_text(HTML_TEMPLATE, encoding='utf-8')
        subprocess.run(
            [
                chrome,
                '--headless=new',
                '--disable-gpu',
                '--no-pdf-header-footer',
                f'--print-to-pdf={OUT_PDF}',
                html_path.resolve().as_uri(),
            ],
            check=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
    print(f'Wrote {OUT_PDF.relative_to(ROOT)} ({OUT_PDF.stat().st_size:,} B)')


if __name__ == '__main__':
    try:
        build_pdf()
    except Exception as exc:
        print(f'Failed to build web/cv.pdf: {exc}', file=sys.stderr)
        sys.exit(1)
