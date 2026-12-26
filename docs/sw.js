// Działanie offline: pokazuje zapisaną kopię, a w tle pobiera nowszą na następne uruchomienie
const C='wilkolaki-f05dc512',FILES=['./', 'alegreya-sans-latin-400-normal.woff2', 'alegreya-sans-latin-700-normal.woff2', 'alegreya-sans-latin-ext-400-normal.woff2', 'alegreya-sans-latin-ext-700-normal.woff2', 'clips.js', 'grenze-latin-600-normal.woff2', 'grenze-latin-ext-600-normal.woff2', 'manifest.webmanifest', 'wind.js', 'icon-180.png', 'icon-192.png', 'icon-512.png'];
self.addEventListener('install',e=>e.waitUntil(caches.open(C).then(c=>c.addAll(FILES)).then(()=>self.skipWaiting())));
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x.startsWith('wilkolaki-')&&x!==C).map(x=>caches.delete(x)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{if(e.request.method!=='GET'||new URL(e.request.url).origin!==location.origin)return;
  e.respondWith(caches.open(C).then(async c=>{const key=e.request.mode==='navigate'?'./':e.request,hit=await c.match(key),
    net=fetch(e.request).then(r=>{if(r.ok)c.put(key,r.clone());return r});
    if(hit){e.waitUntil(net.catch(()=>{}));return hit}return net}))});
