// Montagem das paginas PRONTAS do site (dez/2026, SEO): o manual (gen-manual-static.mjs, roda aqui) e
// as paginas Sobre (gen-sobre.mjs, roda no repositorio publico, sobre os READMEs de la).
//
// O molde e o docs/manual.html: o mesmo visual, o mesmo bloco de conversao (MANUAL-RENDER) e o mesmo
// marked embutido (bloco MARKED), avaliados aqui no node. Uma biblioteca so, para as duas familias
// de pagina nao montarem cabecalho, endereco oficial e alternativas de idioma de dois jeitos (M5).
//
// Viaja para o repositorio publico pela lista de copia do gen-estavel.sh, junto do gen-sobre.mjs.
import { readFileSync, writeFileSync, existsSync } from 'node:fs';
import { join } from 'node:path';
import vm from 'node:vm';

export const HOME = 'https://qualilab.app/';
// o ?v= sobe junto com o do src/pagina/cabeca.html quando a imagem muda (scripts/gen-og-image.py)
export const OG_IMAGE = HOME + 'pwa/og-image.png?v=2';
const HTML_LANG = { pt: 'pt-BR', en: 'en', es: 'es' };
const OG_LOCALE = { pt: 'pt_BR', en: 'en_US', es: 'es_ES' };

export const lf = (s) => s.replace(/\r\n/g, '\n');
export const fail = (who, msg) => { console.error(who + ': ' + msg); process.exit(1); };

// o molde, com o marked e o bloco de conversao avaliados
export function loadTemplate(root, who) {
  const tpl = lf(readFileSync(join(root, 'docs', 'manual.html'), 'utf8'));
  const block = (begin, end) => {
    const i = tpl.indexOf(begin), j = tpl.indexOf(end, i);
    if (i < 0 || j < 0) fail(who, `marcas ${begin} ... ${end} ausentes em docs/manual.html`);
    const text = tpl.slice(i, j + end.length);
    return { i, j: j + end.length, js: text.slice(text.indexOf('<script>') + '<script>'.length, text.lastIndexOf('</script>')) };
  };
  const MARKED = block('<!-- MARKED:BEGIN', '<!-- MARKED:END -->');
  const RENDER = block('<!-- MANUAL-RENDER:BEGIN', '<!-- MANUAL-RENDER:END -->');
  const ctx = {};
  ctx.window = ctx; ctx.self = ctx;
  vm.createContext(ctx);
  vm.runInContext(MARKED.js, ctx, { filename: 'marked (embutido em docs/manual.html)' });
  vm.runInContext(RENDER.js, ctx, { filename: 'MANUAL-RENDER (docs/manual.html)' });
  const R = ctx.qlManualRender;
  if (!R || !R.PAGES || !ctx.marked || !ctx.marked.Marked) fail(who, 'o bloco MANUAL-RENDER ou o marked nao se registraram');
  return { tpl, MARKED, R, marked: ctx.marked, who };
}

/* Uma pagina pronta. kind: 'manual' ou 'sobre'. source: o arquivo de onde veio o texto (vai no
   aviso de GERADO). preprocess: o tratamento de links da pagina (o do manual, se ausente). */
export function buildPage(T, { kind, lang, md, preprocess, source, generator }) {
  const { R } = T;
  const about = kind === 'sobre';
  const out = R.render(md, lang, T.marked, preprocess ? { preprocess } : undefined);
  const ui = R.LABELS[lang];
  const esc = R.escapeHtml;
  const url = (l) => HOME + R.PAGES[kind][l].replace(/\.html$/, '');
  const title = about ? ui.aboutTitle : out.title;
  const description = about ? ui.aboutDescription : ui.description;
  // o formatador nao serve a uma pagina que ja vem pronta
  let h = T.tpl.slice(0, T.MARKED.i) + '<!-- formatador (marked) omitido: esta pagina ja vem pronta -->' + T.tpl.slice(T.MARKED.j);
  const rep = (a, b) => {
    const n = h.split(a).length - 1;
    if (n !== 1) fail(T.who, `esperava 1 ocorrencia de ${JSON.stringify(a.slice(0, 60))} em docs/manual.html, achei ${n}`);
    h = h.replace(a, () => b);
  };
  rep('<!doctype html>\n<html lang="pt-BR">',
    '<!doctype html>\n<!-- GERADO por scripts/' + generator + ' a partir de docs/manual.html e ' + source + '.\n'
    + '     Nao edite: mude a fonte e rode  node scripts/' + generator + ' -->\n'
    + '<html lang="' + HTML_LANG[lang] + '" data-manual-lang="' + lang + '"' + (about ? ' data-page="sobre"' : '') + '>');
  rep('<title>Manual do QualiLab</title>', '<title>' + esc(title) + '</title>');
  rep('<meta name="description" content="Guia completo de uso do QualiLab, do primeiro acesso a publicacao dos resultados.">', [
    '<meta name="description" content="' + esc(description) + '">',
    '<link rel="canonical" href="' + url(lang) + '">',
    '<link rel="alternate" hreflang="pt-BR" href="' + url('pt') + '">',
    '<link rel="alternate" hreflang="en" href="' + url('en') + '">',
    '<link rel="alternate" hreflang="es" href="' + url('es') + '">',
    '<link rel="alternate" hreflang="x-default" href="' + url('en') + '">',
    '<meta property="og:type" content="article">',
    '<meta property="og:site_name" content="QualiLab">',
    '<meta property="og:title" content="' + esc(title) + '">',
    '<meta property="og:description" content="' + esc(description) + '">',
    '<meta property="og:url" content="' + url(lang) + '">',
    '<meta property="og:locale" content="' + OG_LOCALE[lang] + '">',
    '<meta property="og:image" content="' + OG_IMAGE + '">',
    '<meta name="twitter:card" content="summary_large_image">',
  ].join('\n'));
  // a barra superior ja sai no idioma (o codigo da pagina repete isto ao abrir; aqui e para quem
  // nao roda JavaScript)
  rep('<span class="tagword" id="tagword">Manual</span>', '<span class="tagword" id="tagword">' + esc(about ? ui.aboutTag : ui.manualLink) + '</span>');
  rep('<a class="top-link secondary" id="otherPage" href="sobre.html">Sobre</a>',
    '<a class="top-link secondary" id="otherPage" href="' + R.PAGES[about ? 'manual' : 'sobre'][lang] + '">' + esc(about ? ui.manualLink : ui.aboutLink) + '</a>');
  rep('<a class="top-link cta" id="openApp" href="https://qualilab.app/">Abrir o QualiLab</a>',
    '<a class="top-link cta" id="openApp" href="' + HOME + '?lang=' + lang + '">' + esc(ui.openApp) + '</a>');
  rep('placeholder="Buscar no manual..."', 'placeholder="' + esc(about ? ui.aboutSearch : ui.search) + '"');
  rep('<div class="md-content" id="content"><p class="loading">Carregando o manual...</p></div>',
    '<div class="md-content" id="content">' + out.html + '</div>');
  rep('<nav id="toc-nav" class="toc" aria-label="Indice do manual"></nav>',
    '<nav id="toc-nav" class="toc" aria-label="' + esc(about ? ui.aboutContents : ui.contents) + '">' + out.toc + '</nav>');
  return h;
}

// grava (dizendo o que mudou) ou, com --check, so compara e sai 1 se algo estiver atras
export function writeOrCheck(root, files, check, who, fix) {
  let stale = 0;
  for (const { rel, html } of files) {
    const target = join(root, rel);
    const cur = existsSync(target) ? lf(readFileSync(target, 'utf8')) : null;
    if (check) {
      if (cur !== html) { stale++; console.error('  ATRAS           ' + rel); }
      else console.log('  em dia          ' + rel);
    } else if (cur === html) console.log('  igual           ' + rel);
    else { writeFileSync(target, html); console.log('  ATUALIZADO      ' + rel + ' (' + Math.round(html.length / 1024) + ' KB)'); }
  }
  if (stale) fail(who, stale + ' pagina(s) atras da fonte: ' + fix);
}
