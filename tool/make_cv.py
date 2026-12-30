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
    margin: 11.5mm 13.5mm 13.5mm 13.5mm;
    @bottom-left {{
      content: "Abdallah Alhyari · Senior Mobile Engineer · alhyari.web.app";
      font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
      font-size: 7.2pt;
      color: #707784;
    }}
    @bottom-right {{
      content: "Page " counter(page) " of " counter(pages);
      font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
      font-size: 7.2pt;
      color: #707784;
    }}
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
    --chip-bg: #F3EFE5;
    --chip-border: #DFD5BF;
  }}

  body {{
    font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
    color: var(--ink);
    font-size: 8.85pt;
    line-height: 1.38;
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
  }}

  a {{
    color: inherit;
    text-decoration: none;
  }}

  .header {{
    padding-bottom: 6pt;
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
    font-size: 24.5pt;
    line-height: 1.02;
    font-weight: 400;
    letter-spacing: -0.3pt;
    color: #11151B;
  }}

  .location {{
    font-size: 8.5pt;
    color: var(--ink-muted);
    white-space: nowrap;
  }}

  .headline {{
    margin-top: 2pt;
    font-size: 9.7pt;
    font-weight: 600;
    color: var(--gold-deep);
  }}

  .contacts {{
    margin-top: 4.5pt;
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

  .callout {{
    margin-top: 7pt;
    background: var(--tint);
    border-left: 2.25pt solid var(--gold);
    border-radius: 3pt;
    padding: 5.5pt 8.5pt;
    font-size: 8.25pt;
    line-height: 1.38;
    color: #242933;
  }}

  .callout div + div {{
    margin-top: 1.5pt;
  }}

  .callout strong {{
    color: #12161C;
    font-weight: 600;
  }}

  section {{
    margin-top: 8pt;
  }}

  h2 {{
    display: flex;
    align-items: center;
    gap: 5pt;
    font-size: 9.8pt;
    font-weight: 700;
    letter-spacing: 0.15pt;
    color: #12161C;
    padding-bottom: 2.5pt;
    border-bottom: 0.75pt solid var(--rule);
    margin-bottom: 4.5pt;
  }}

  h2::before {{
    content: '';
    display: inline-block;
    width: 1.75pt;
    height: 9.5pt;
    background: var(--gold);
    border-radius: 1pt;
  }}

  .summary {{
    font-size: 8.55pt;
    line-height: 1.4;
    color: #222730;
  }}

  .core-strip {{
    display: flex;
    flex-wrap: wrap;
    gap: 3.5pt;
    margin-bottom: 5pt;
  }}

  .core-pill {{
    background: var(--chip-bg);
    border: 0.6pt solid var(--chip-border);
    border-radius: 2.5pt;
    padding: 1.8pt 5.5pt;
    font-size: 7.8pt;
    font-weight: 600;
    color: #171B21;
  }}

  .skills-list {{
    display: flex;
    flex-direction: column;
    gap: 2.5pt;
    font-size: 8.3pt;
    line-height: 1.35;
  }}

  .skills-list strong {{
    font-weight: 700;
    color: #12161C;
  }}

  .role {{
    margin-top: 6pt;
    break-inside: avoid;
    page-break-inside: avoid;
  }}

  .role:first-of-type {{
    margin-top: 0;
  }}

  .role-head {{
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    gap: 8pt;
    margin-bottom: 2pt;
  }}

  .role-title {{
    font-size: 9pt;
    font-weight: 700;
    color: #12161C;
  }}

  .role-company {{
    color: var(--gold-deep);
  }}

  .role-meta {{
    font-size: 7.95pt;
    color: var(--ink-subtle);
    white-space: nowrap;
  }}

  ul {{
    padding-left: 11.5pt;
  }}

  li {{
    margin-bottom: 2pt;
    font-size: 8.3pt;
    line-height: 1.36;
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
    margin-top: 6pt;
    padding: 5pt 8pt;
    background: var(--tint);
    border-left: 2pt solid var(--gold);
    border-radius: 2.5pt;
    break-inside: avoid;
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
    font-size: 8.8pt;
    font-weight: 700;
    color: #12161C;
  }}

  .work-links {{
    font-size: 7.95pt;
    color: var(--gold-deep);
    font-weight: 500;
    white-space: nowrap;
  }}

  .work-desc {{
    margin-top: 1.8pt;
    font-size: 8.2pt;
    line-height: 1.38;
    color: #222730;
  }}

  .work-stack {{
    margin-top: 2pt;
    font-size: 7.65pt;
    color: var(--ink-subtle);
    font-weight: 500;
  }}

  .p2-role + .role {{
    margin-top: 8.5pt;
  }}

  .p2-section {{
    margin-top: 11pt;
  }}

  .two-col {{
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14pt;
    align-items: start;
  }}

  .domain-block + .domain-block {{
    margin-top: 4pt;
  }}

  .domain-block {{
    font-size: 8.25pt;
    line-height: 1.36;
  }}

  .domain-block strong {{
    color: #12161C;
  }}

  .edu-item + .edu-item {{
    margin-top: 5pt;
  }}

  .edu-degree {{
    font-size: 8.6pt;
    font-weight: 700;
    color: #12161C;
  }}

  .edu-school {{
    font-size: 8.25pt;
    color: #2B313B;
  }}

  .edu-period {{
    font-size: 7.9pt;
    color: var(--ink-subtle);
  }}

  .languages {{
    font-size: 8.35pt;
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
    <div><strong>Availability:</strong> Open immediately for remote and contract senior mobile engineering roles; available on-site in Brno from February 2027.</div>
  </div>

  <section>
    <h2>Professional Summary</h2>
    <p class="summary">
      Senior Mobile Engineer with <strong>5+ years of production Flutter and native Android (Kotlin/Java)</strong> delivery since 2021 across healthcare insurance systems <strong>serving 400,000+ beneficiaries</strong>, contactless smart-card authentication, wearable biometrics, enterprise HIS/LMS, e-commerce, and real-time media. Experienced owning end-to-end client architecture and native hardware bridges — <strong>ISO-7816 APDU NFC smart cards</strong>, continuous <strong>BLE telemetry &amp; live 30s ECG</strong>, device-bound JWT security, single-writer encrypted SQLCipher ingestion, zero-downtime modular refactors, and CI-enforced UI guardrails. Relocating to Brno in February 2027 for an M.Sc. in Open Informatics at Mendel University; targeting Senior Flutter / Android engineering roles with international teams.
    </p>
  </section>

  <section>
    <h2>Core Expertise &amp; Technical Stack</h2>
    <div class="core-strip">
      <span class="core-pill">Flutter &amp; Dart (5+ yrs)</span>
      <span class="core-pill">Native Android (Kotlin / Java)</span>
      <span class="core-pill">ISO-7816 APDU NFC</span>
      <span class="core-pill">BLE &amp; Live ECG Telemetry</span>
      <span class="core-pill">Clean Architecture · BLoC · MVVM</span>
      <span class="core-pill">SQLCipher · Device-Bound JWT</span>
    </div>
    <div class="skills-list">
      <div><strong>Hardware &amp; Native Channels:</strong> ISO-7816 APDU NFC (NFCCardReader Kotlin/Swift bridge), BLE wearable streaming, live ECG capture, WorkManager, GPS &amp; Geofencing, WebRTC, FCM, &lt;300ms QR/1D–2D barcode validation</div>
      <div><strong>Architecture &amp; Quality:</strong> Clean Architecture, MVVM modular packages, BLoC / Cubit, GoRouter (StatefulShellRoute), ordered DI graphs, CustomPainter &amp; Slivers (60 FPS profiling), ADRs, fake-channel CI tests &amp; AppScreen guardrails</div>
      <div><strong>Security &amp; Persistence:</strong> Two-step JWT lifecycle, Android Keystore &amp; iOS Secure Enclave, RSA / AES / PBKDF2 cryptography, GUID device binding, PII-safe logging, SQLCipher (AES-256), two-level memory + SQLite caches, MySQL, SQL Server</div>
      <div><strong>Cloud, APIs &amp; Tooling:</strong> REST &amp; SOAP integration, Firebase (Auth, Firestore, Realtime DB, FCM), AWS S3 multipart &amp; CloudFront, Git, GitHub, Bitbucket, WCAG AA accessibility, RTL/LTR localization &amp; automated UI test suites</div>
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
        <li><strong>E-Health Gate &amp; IrisGuard (NFC Smart-Card Claims):</strong> Led native Kotlin ISO-7816 APDU integration and architected the unified <strong>NFCCardReader</strong> interface across diagnosis, prescriptions, lab, radiology, physiotherapy, medical supplies, pharmacy, and claims workflows — replacing paper forms across Jordan, Palestine, and Iraq for a platform serving <strong>400,000+ beneficiaries</strong>, alongside IrisGuard engineering work.</li>
        <li><strong>NatRing (BLE Smart-Ring &amp; Live ECG):</strong> Architected continuous BLE wearable pairing, connection-gate recovery, live 30s ECG waveform recording &amp; rhythm classification (Sinus Rhythm / AFib / Unclassified), HR/SpO2/HRV tracking, sleep hypnograms, 12-mode HR-zone/GPS workouts, and PDF/CSV/FHIR export through a unified <strong>TelemetryBloc</strong> pipeline (ADR-0004).</li>
        <li><strong>Encrypted Persistence &amp; Background Sync:</strong> Introduced a single-writer, 2s-batched <strong>SQLCipher</strong> ingestion service (ADR-0001) eliminating concurrent write locks under high-frequency BLE streams, paired with WorkManager / BGTaskScheduler background sync, status polling, and exponential-backoff retries.</li>
        <li><strong>Compliance, Security &amp; Governance:</strong> Built a two-step JWT token-lifecycle framework with Keystore/Secure Enclave storage, GUID device binding, PII-safe logging, and fake-channel CI tests; delivered insurer complaint-ticket tracking (ticket ID, status &amp; department filters) in the <strong>Compliance System</strong> and unified screens onto canonical CI-enforced <strong>AppScreen</strong> templates (ADR-0003).</li>
      </ul>
    </div>

    <div class="role">
      <div class="role-head">
        <div class="role-title">Flutter Developer · <span class="role-company">ESKADENIA Software</span></div>
        <div class="role-meta">Amman, Jordan · Dec 2022 – Nov 2024</div>
      </div>
      <ul>
        <li><strong>Enterprise Healthcare &amp; Education Platforms:</strong> Built and modernized Flutter mobile clients for <em>ESKA Carenet</em> (Hospital Information Systems, Clinics, Lab/Radiology, Pharmacy) and <em>ESKA Universities / Schools / Training Centres</em> serving clinical rounds and academic administration.</li>
        <li><strong>Zero-Downtime Modular MVVM Refactor:</strong> Decomposed legacy monolithic mobile codebases feature-by-feature into isolated, testable MVVM packages with typed REST layers and two-level memory + SQLite lookup caches while keeping scheduled production releases uninterrupted.</li>
        <li><strong>60 FPS Ward-Tablet Optimization:</strong> Audited memory pressure and jank with Flutter DevTools &amp; Android Profiler, replacing heavy nested clinical tables with CustomScrollView, SliverList, and RepaintBoundary to hold smooth frame pacing across multi-hour hospital shifts.</li>
      </ul>
    </div>
  </section>

  <div class="page-break"></div>

  <section class="p2-role" style="margin-top: 0;">
    <h2>Earlier Experience</h2>
    <div class="role">
      <div class="role-head">
        <div class="role-title">Mobile Developer · <span class="role-company">Solutions Now IT</span></div>
        <div class="role-meta">Amman, Jordan · Nov 2021 – Dec 2022</div>
      </div>
      <ul>
        <li><strong>Consumer iOS &amp; Android Delivery:</strong> Shipped a retail loyalty rewards redemption application and a Snapchat-style ephemeral short-video &amp; stories application under tight client release timelines.</li>
        <li><strong>Isolate Media Pipeline &amp; Resumable S3 Uploads:</strong> Offloaded bitmap decoding, EXIF orientation normalization, resizing, and compression into background <strong>Dart isolates</strong> to preserve 60 FPS camera previews across Android OEM ROMs before streaming presigned <strong>AWS S3 multipart chunks</strong>.</li>
        <li><strong>Shared Design System &amp; Fast Barcode Validation:</strong> Established reusable white-label Flutter design tokens and widget templates shared across both apps, alongside &lt;300ms camera barcode/QR checksum validation and encrypted local voucher caching for weak retail reception.</li>
      </ul>
    </div>

    <div class="role">
      <div class="role-head">
        <div class="role-title">Mobile Developer · <span class="role-company">Future Advanced Internet Solutions</span></div>
        <div class="role-meta">Amman, Jordan · Jul 2021 – Nov 2021</div>
      </div>
      <ul>
        <li><strong>Idempotent M-Commerce Checkout:</strong> Coordinated end-to-end checkout integration using client-generated <strong>UUID idempotency keys</strong>, local SQLite cart/order staging, and defensive network interceptors so payment-confirmation timeouts retry safely without duplicate charges.</li>
        <li><strong>Adaptive Streaming &amp; WebRTC Modules:</strong> Engineered fitness streaming and peer-to-peer WebRTC modules backed by Android foreground playback services, AudioFocus handling, and throughput-adaptive buffers resilient to OEM battery restrictions and locked screens.</li>
        <li><strong>Production Observability &amp; Triage:</strong> Instrumented HTTP latency/payload interceptors and correlated client breadcrumbs with backend logs to diagnose and resolve live checkout failures and buffer underruns, reducing transaction support tickets.</li>
      </ul>
    </div>
  </section>

  <section class="p2-section">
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
      <div class="work-stack">Stack: Flutter Web · Bilingual Arabic RTL / English LTR · Role-Based Workflows · Simulated JoFotara</div>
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
        Production Flutter Web WASM application with trilingual English, Czech, and Arabic (RTL) localization, deep-linked case studies, Command Palette navigation, interactive NFC &amp; BLE telemetry walkthroughs, reduced-motion support, and 600+ automated accessibility, design-token, and performance tests.
      </div>
      <div class="work-stack">Stack: Flutter Web WASM / Skwasm · BLoC · Deferred Splitting · CustomPainter · WCAG AA &amp; CI Audits</div>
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
      <div class="work-stack">Stack: Native Android (Java) · Foreground Services · Google Maps Geofencing · Firebase &amp; FCM · WebRTC</div>
    </div>
  </section>

  <section class="p2-section">
    <h2>Domain Experience</h2>
    <div class="two-col">
      <div>
        <div class="domain-block"><strong>Healthcare &amp; Wearables:</strong> NFC smart-card claims, clinical provider modules, BLE smart-ring ECG &amp; vitals, FHIR export</div>
        <div class="domain-block"><strong>Security &amp; Identity:</strong> ISO-7816 smart cards, two-step JWT issuance, device binding, encrypted SQLCipher storage</div>
      </div>
      <div>
        <div class="domain-block"><strong>Enterprise &amp; Education:</strong> Hospital Information Systems (HIS), University/School LMS, bilingual ERP &amp; e-invoicing</div>
        <div class="domain-block"><strong>Consumer &amp; Media:</strong> Idempotent m-commerce checkout, loyalty engines, isolate video stories, WebRTC streaming</div>
      </div>
    </div>
  </section>

  <section class="two-col p2-section">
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

  <section class="p2-section">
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
