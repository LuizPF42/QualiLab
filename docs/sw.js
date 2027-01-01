/* ============ SERVICE WORKER do QualiLab (PWA, ago/2026) ============
   O que ele faz, e SO isso:
   1. SHELL OFFLINE, network-first: o index.html e sempre buscado da rede quando ha rede (nunca
      se serve versao velha com rede de pe — o numero do cabecalho continua sendo a verdade), e
      a ultima copia boa responde quando NAO ha (antes, sem rede, digitar a URL dava a pagina de
      erro do navegador — num app cujo argumento e "funciona offline no modo arquivo").
   2. DEPENDENCIAS DE CDN, cache-first: as URLs sao PINADAS em versao exata (decisao do SRI),
      entao sao chave de cache perfeita — imutaveis por construcao. Depois do primeiro uso,
      PDF/OCR/planilha/zip funcionam offline para sempre. O `integrity` do import map continua
      valendo por cima do que sai daqui: o SW serve bytes, o hash confere do mesmo jeito.
   3. NADA de API: Supabase nao passa por aqui (a fila de escrita do app resolve o problema
      certo do jeito certo); so GET e cacheado.
   ATUALIZACAO: o registro (no boot.js) detecta um worker novo em espera e mostra o chip
   "nova versao disponivel · recarregar" na barra de status; o clique manda SKIP_WAITING.
   Sem isso, SW e a maquina de mascarar deploy que o resto do repo existe para evitar. */
const SHELL_CACHE = 'ql-shell-v2';
// v2: the v1 cache may hold unpinned URLs from before pinnedCdnUrl; `activate` drops it.
const DEPS_CACHE = 'ql-deps-v2';
// cdn.sheetjs.com entrou na 1.4.64: o SheetJS passou a vir do fabricante na 1.4.57 (S04) e esta
// lista ficou para tras, entao o app instalado nao importava .xlsx sem rede. A URL de la tambem e
// pinada em versao (xlsx-0.20.3), a mesma condicao que torna o cache-first seguro nos outros dois.
const CDN_HOSTS = ['cdn.jsdelivr.net', 'esm.sh', 'cdn.sheetjs.com'];
/* ONLY a URL that names an exact version is immutable, and so only it may be served cache-first
   (auditoria de out/2026). Before, ANY GET to these hosts was cached forever: an unpinned URL
   (`/npm/pkg/+esm`, a `@latest`, a range) would keep the first copy it ever saw, and the "new
   version" chip of the app would not reach it. Pinned = an `@x.y.z` in the path (jsdelivr and
   esm.sh, including the second hops of the esm.sh shim), the `xlsx-x.y.z/` folder of SheetJS, or
   an esm.sh build path (`/v135/...`, `/stable/...`), which esm.sh itself pins. Anything else goes to
   the network untouched. tests/sw_cdn.test.mjs reads this function out of this file. */
// SW-PINNED-START
function pinnedCdnUrl(u) {
  if (!CDN_HOSTS.includes(u.hostname)) return false;
  const p = u.pathname;
  if (/@\d+\.\d+\.\d+(?:[-+][0-9A-Za-z.-]+)?(?:\/|$)/.test(p)) return true;
  if (u.hostname === 'cdn.sheetjs.com' && /^\/xlsx-\d+\.\d+\.\d+\//.test(p)) return true;
  if (u.hostname === 'esm.sh' && /^\/(?:v\d+|stable)\//.test(p)) return true;
  return false;
}
// SW-PINNED-END

const privateResponse = response => /\b(?:no-store|private)\b/i.test(response?.headers.get('cache-control') || '');
const cacheable = response => response?.ok && !privateResponse(response);
/* THE COPY IS A HELP, NEVER A CONDITION (dec/2026). SYMPTOM: from the second visit on the app was the error page of the
   browser, with the network up, wherever the storage of the browser does not open or does not write (full disk, damaged
   profile: `caches.open` says "Unexpected internal error", or a `put` never answers). Every branch waited for the storage before
   giving the answer it already had in hand, and the libraries failed with it. So the network answers, and keeping the copy goes
   by the side (`keep`); a copy that cannot be read is no copy (`copyOf`). */
const copyOf = (name, key) => caches.open(name).then(cache => cache.match(key)).catch(() => undefined);
function keep(e, name, key, fresh) {
  const drop = privateResponse(fresh), copy = cacheable(fresh) ? fresh.clone() : null;
  if (copy || drop) e.waitUntil(caches.open(name).then(async cache => copy ? cache.put(key, await semRedirecionamento(copy)) : cache.delete(key)).catch(() => {}));
}
const scope = new URL(self.registration.scope);
const shellPaths = new Set(['', 'index.html', 'manual', 'manual.html'].map(path => new URL(path, scope).pathname));
const staticPaths = new Set(['manifest.webmanifest', 'robots.txt', 'sitemap.xml'].map(path => new URL(path, scope).pathname));

self.addEventListener('install', (e) => {
  /* O worker novo fica em waiting ate o SKIP_WAITING (toast) — mas o PRE-CACHE do shell roda
     JA AQUI, e ele nao e otimizacao: sem ele a promessa do item 1 era falsa na primeira
     sessao. A primeira visita NUNCA e controlada pelo SW que ela registra, e clique de aba e
     mudanca de hash (nao navegacao) — entao "a ultima copia boa" so nascia num F5 que ninguem
     sabe que deve dar. Medido ao vivo (26/ago/2026): instalar o PWA, fechar, derrubar o
     servidor e reabrir dava a pagina de erro do navegador. Falha de rede aqui NAO derruba a
     instalacao (o fallback fica como era: sem copia). */
  e.waitUntil((async () => {
    try {
      const cache = await caches.open(SHELL_CACHE);
      const fresh = await fetch('index.html', { cache: 'no-cache' });
      if (cacheable(fresh)) await cache.put('index.html', await semRedirecionamento(fresh));
    } catch (_) { /* sem rede durante a instalacao: instala mesmo assim */ }
  })());
});

/* Em qualilab.app (Cloudflare) /index.html responde 307 para /, entao o fetch('index.html') do
   install chega como resposta REDIRECIONADA. O navegador recusa servir uma dessas a uma navegacao
   (o modo de redirecionamento dela e 'manual'), e o app instalado abria na pagina de erro na
   primeira vez sem rede. Guardamos e servimos uma copia limpa, com o mesmo corpo e cabecalhos.
   Vale tambem para a copia redirecionada que um install anterior ja tenha guardado. */
async function semRedirecionamento(r) {
  if (!r || !r.redirected) return r;
  return new Response(await r.blob(), { status: r.status, statusText: r.statusText, headers: r.headers });
}

self.addEventListener('activate', (e) => {
  e.waitUntil((async () => {
    /* So apaga caches NOSSOS (prefixo ql-): caches.keys() e por ORIGEM, nao por escopo do
       worker — no Pages a origem (luizpf42.github.io) e compartilhada com qualquer outro
       site da conta, e apagar tudo comeria o cache de um vizinho futuro em silencio. */
    const keep = new Set([SHELL_CACHE, DEPS_CACHE]);
    for (const k of await caches.keys()) if (k.startsWith('ql-') && !keep.has(k)) await caches.delete(k);
    // Purga entradas antigas com query string (?join=, ?code=, ?server=) ou .qualilab fora de examples/
    try {
      const sh = await caches.open(SHELL_CACHE);
      for (const r of await sh.keys()) {
        const u = new URL(r.url);
        const isEx = /(?:^|\/)examples\/[^/]+\.qualilab$/.test(u.pathname);
        if (u.search || (u.pathname.endsWith('.qualilab') && !isEx)) await sh.delete(r);
      }
    } catch (_) {}
    await self.clients.claim();
  })());
});

self.addEventListener('message', (e) => {
  if (e.data && e.data.type === 'SKIP_WAITING') self.skipWaiting();
});

self.addEventListener('fetch', (e) => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);

  const inScope = url.origin === scope.origin && url.pathname.startsWith(scope.pathname);
  const relative = inScope ? url.pathname.slice(scope.pathname.length) : '';
  const example = /^examples\/[^/]+\.qualilab$/.test(relative);
  if (inScope && /\.qualilab$/i.test(url.pathname) && !example) return;

  // Guarda só o shell conhecido, sem credenciais de convite ou OAuth na chave do cache.
  if (inScope && req.mode === 'navigate' && shellPaths.has(url.pathname)) {
    const cacheKey = url.origin + url.pathname;
    e.respondWith((async () => {
      try {
        const fresh = await fetch(req);
        if (!url.search) keep(e, SHELL_CACHE, cacheKey, fresh);
        return fresh;
      } catch (_) {
        const hit = (await copyOf(SHELL_CACHE, cacheKey)) || (await copyOf(SHELL_CACHE, 'index.html'));
        return hit ? await semRedirecionamento(hit) : Response.error();
      }
    })());
    return;
  }

  // 2. CDN pinada: cache-first (URL com versao exata e imutavel); sem versao, o SW nao toca
  if (pinnedCdnUrl(url)) {
    e.respondWith((async () => {
      const hit = await copyOf(DEPS_CACHE, req);
      if (hit) return hit;
      const fresh = await fetch(req);
      keep(e, DEPS_CACHE, req, fresh);
      return fresh;
    })());
    return;
  }

  // corpus de exemplo (examples/*.qualilab): network-first, fallback ao cache (evita servir
  // versao antiga no primeiro clique apos um deploy, mantendo o exemplo funcionando offline).
  // Restrito a examples/ e sem cachear respostas HTML/no-store/private.
  if (example && !url.search) {
    e.respondWith((async () => {
      try {
        const fresh = await fetch(req, { cache: 'no-cache' });
        // servidor que RESPONDE com erro (503 de manutencao, 5xx do CDN) nao e rede fora, mas o efeito
        // para quem abre o exemplo e o mesmo: com copia no cache, ela vence o erro
        if (!fresh.ok) {
          const hit = await copyOf(SHELL_CACHE, req);
          if (hit) return hit;
        }
        const ct = (fresh?.headers?.get('content-type') || '').toLowerCase();
        if (privateResponse(fresh) || !ct.includes('text/html')) keep(e, SHELL_CACHE, req, fresh);
        return fresh;
      } catch (_) {
        return (await copyOf(SHELL_CACHE, req)) || Response.error();
      }
    })());
    return;
  }

  // Só recursos estáticos públicos podem persistir na mesma origem.
  if (inScope && !url.search && (staticPaths.has(url.pathname) || /^(?:pwa|images)\//.test(relative))) {
    e.respondWith((async () => {
      const hit = await copyOf(SHELL_CACHE, req);
      const refresh = fetch(req).then(fresh => { keep(e, SHELL_CACHE, req, fresh); return fresh; }).catch(() => null);
      e.waitUntil(refresh);   // the copy in hand answers now, and the new one still has to be kept
      return hit || (await refresh) || Response.error();
    })());
  }
  // demais origens (Supabase, provedor de IA em BYOK): o SW nao toca
});
