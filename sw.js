const CACHE_NAME = 'ypok-v3';
// Relatif terhadap lokasi sw.js, jadi ikut ke mana pun aplikasi dipasang
// (root domain maupun subfolder) tanpa perlu diedit.
const urlsToCache = [
  'assets/css/style.css',
  'assets/css/responsive.css',
  'assets/js/app.js',
  'assets/js/chart.umd.min.js'
];

self.addEventListener('install', event => {
  event.waitUntil(caches.open(CACHE_NAME).then(cache => cache.addAll(urlsToCache)));
});

self.addEventListener('activate', event => {
  event.waitUntil(
    caches.keys().then(keys =>
      Promise.all(keys.filter(k => k !== CACHE_NAME).map(k => caches.delete(k)))
    )
  );
});

// Static assets: cache-first. Everything else (PHP pages, AJAX): network only —
// cache-first served stale/logged-out pages and outdated data.
self.addEventListener('fetch', event => {
  const url = new URL(event.request.url);
  if (event.request.method !== 'GET' || url.origin !== location.origin) return;
  if (!/\.(css|js|svg|png|jpg|jpeg|woff2?)$/.test(url.pathname)) return;

  event.respondWith(
    caches.match(event.request).then(cached => cached || fetch(event.request).then(resp => {
      if (resp.ok) {
        const copy = resp.clone();
        caches.open(CACHE_NAME).then(c => c.put(event.request, copy));
      }
      return resp;
    }))
  );
});
