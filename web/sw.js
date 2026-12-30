// Only cache resources from this portfolio. App code has stable filenames
// across releases and must be revalidated as a unit, including WASM.
const CACHE_NAME = 'alhyari-portfolio-v4';

const STATIC_ASSETS = [
  './',
  './index.html',
  './manifest.json',
  './favicon.png',
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => {
      return cache.addAll(STATIC_ASSETS.map(path =>
        new Request(path, {cache: 'no-cache'})));
    }).then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) => {
      return Promise.all(
        keys.map((key) => {
          if (key.startsWith('alhyari-portfolio-') && key !== CACHE_NAME) {
            return caches.delete(key);
          }
        })
      );
    }).then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (event) => {
  const request = event.request;
  const url = new URL(request.url);
  if (request.method !== 'GET' || url.origin !== self.location.origin ||
      request.headers.has('range')) return;

  const image = /\.(?:webp|png|ico)$/i.test(url.pathname);
  event.respondWith((async () => {
    const cache = await caches.open(CACHE_NAME);
    if (image) {
      const saved = await cache.match(request);
      if (saved) return saved;
    }
    let response;
    try {
      // Revalidate even if an older deployment marked this URL immutable.
      response = await fetch(request, {cache: image ? 'default' : 'no-cache'});
    } catch (error) {
      const saved = await cache.match(request);
      if (saved) return saved;
      if (request.mode === 'navigate') {
        const shell = await cache.match('./index.html');
        if (shell) return shell;
      }
      throw error;
    }
    if (response.status === 200 && !response.redirected) {
      event.waitUntil(cache.put(request, response.clone()).catch(() => {}));
    }
    return response;
  })());
});
