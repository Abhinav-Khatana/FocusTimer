const C='emberly-1';
self.oninstall=e=>e.waitUntil(caches.open(C).then(async c=>{await c.addAll(['./','index.html','manifest.webmanifest','icon-192.png','icon-512.png']);c.add(new Request('https://cdn.jsdelivr.net/npm/peerjs@1.5.4/dist/peerjs.min.js',{mode:'no-cors'})).catch(()=>{})}));
self.onfetch=e=>{if(e.request.method!='GET')return;e.respondWith(fetch(e.request).then(r=>{const x=r.clone();caches.open(C).then(c=>c.put(e.request,x));return r}).catch(()=>caches.match(e.request,{ignoreSearch:true})))};
