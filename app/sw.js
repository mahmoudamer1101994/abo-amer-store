var C='debts-shell-v1152',A=['./','index.html','app.js?v=1152','cairo-ar-700.woff2','cairo-ar-800.woff2','cairo-la-700.woff2','cairo-la-800.woff2','app-9f3k2x7q.webmanifest','i-abo2-192.png','i-abo2-512.png','i-abo2-180.png','favicon-32.png'];
self.addEventListener('install',function(e){self.skipWaiting();e.waitUntil(caches.open(C).then(function(c){return Promise.all(A.map(function(u){return fetch(u,{cache:'reload'}).then(function(r){if(r&&r.ok)c.put(u,r)}).catch(function(){})}))}))});
self.addEventListener('activate',function(e){e.waitUntil(caches.keys().then(function(k){return Promise.all(k.filter(function(x){return x!==C}).map(function(x){return caches.delete(x)}))}).then(function(){return self.clients.claim()}))});
/* v997: cache-first للأصول الثابتة + تحديث في الخلفية (stale-while-revalidate) لتقليل سحب الكوتة */
self.addEventListener('fetch',function(e){
  var u=new URL(e.request.url);
  if(u.origin!==location.origin||e.request.method!=='GET')return;
  var SC=new URL(self.registration.scope).pathname;if(u.pathname.indexOf(SC+'dl/')===0)return;
  if(u.pathname===SC+'version.json'){e.respondWith(fetch(e.request,{cache:'no-store'}).catch(function(){return caches.match(e.request)}));return}
  var isShell=(u.pathname===SC||u.pathname===SC+'index.html');
  if(u.pathname.indexOf('/index.html')>=0||u.pathname.slice(-1)==='/'){
    e.respondWith(fetch(e.request,{cache:'no-store'}).then(function(r){if(r&&r.ok){var c=r.clone();caches.open(C).then(function(x){x.put(e.request,c)})}return r}).catch(function(){return caches.match(e.request)||caches.match('index.html')}));
    return;
  }
  e.respondWith(caches.match(e.request).then(function(m){
    var net=fetch(e.request).then(function(r){if(r&&r.ok){var c=r.clone();caches.open(C).then(function(x){x.put(e.request,c)})}return r}).catch(function(){return m||(e.request.mode==='navigate'?caches.match('index.html'):Response.error())});
    return m||net;
  }));
});
