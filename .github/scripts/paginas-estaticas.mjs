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
// o ?v= sobe junto com o do src/pagina/cabeca.html quando a imagem muda (scripts/gen-marca.mjs)
export const OG_IMAGE = HOME + 'pwa/og-image.png?v=3';
const HTML_LANG = { pt: 'pt-BR', en: 'en', es: 'es' };
const OG_LOCALE = { pt: 'pt_BR', en: 'en_US', es: 'es_ES' };
const OG_ALT = {
  pt: 'QualiLab QDA: análise qualitativa de dados',
  en: 'QualiLab QDA: qualitative data analysis',
  es: 'QualiLab QDA: análisis cualitativo de datos',
};

/* STRUCTURED DATA (JSON-LD) of the ready pages. The app's own block lives in src/pagina/cabeca.html, in
   Portuguese. The About pages repeat it in THEIR language, and gen-sobre.mjs runs in the public
   repository, where cabeca.html does not exist, so the copy is unavoidable: seo_estatico.test.mjs
   compares every shared field with the app's block (M5). No rating or review, ever: there is none. */
export const SOFTWARE = {
  '@type': 'SoftwareApplication',
  '@id': HOME + '#software',
  name: 'QualiLab QDA',
  alternateName: 'QualiLab',
  applicationCategory: 'EducationalApplication',
  operatingSystem: 'Web browser (Windows, macOS, Linux, ChromeOS)',
  url: HOME,
  image: OG_IMAGE,
  screenshot: ['codificar', 'leitura', 'reconciliar', 'graficos', 'relatorio'].map((s) => HOME + 'pwa/screenshot-' + s + '.png'),
  inLanguage: ['pt-BR', 'en', 'es'],
  isAccessibleForFree: true,
  offers: { '@type': 'Offer', price: '0', priceCurrency: 'USD' },
  license: 'https://opensource.org/license/mit',
  author: {
    '@type': 'Person',
    name: 'Luiz Cláudio Pimenta Filho',
    identifier: 'https://orcid.org/0000-0002-5165-6232',
    sameAs: 'https://orcid.org/0000-0002-5165-6232',
  },
  sameAs: [
    'https://github.com/LuizPF42/QualiLab',
    'https://doi.org/10.5281/zenodo.21935682',
    'https://apps.microsoft.com/detail/9pd7qqgp75g2',
  ],
};
export const SOFTWARE_TEXT = {
  pt: {
    applicationSubCategory: 'CAQDAS — análise qualitativa de dados',
    browserRequirements: 'Requer JavaScript. Chrome ou Edge para abrir e salvar arquivos .qualilab.',
    description: 'Ferramenta livre de análise qualitativa de dados (CAQDAS) que roda inteira no navegador, a partir de um único arquivo HTML, sem instalação e sem servidor próprio. Codificação hierárquica de trechos em texto e PDF, categorias por documento, pesquisa coletiva em camadas com reconciliação, interoperabilidade REFI-QDA (QDPX/QDC) e W3C Web Annotation, e análise assistida por IA em modo BYOK com o prompt inteiro visível ao pesquisador.',
    keywords: 'caqdas, qda, análise qualitativa, qualitative data analysis, pesquisa qualitativa, refi-qda, qdpx, codificação temática, ciência aberta',
    featureList: [
      'Codificação hierárquica de trechos em texto e PDF',
      'Categorias (atributos) por documento',
      'Pesquisa coletiva em camadas, com reconciliação entre codificadores',
      'Codificação cega e distribuição de corpus',
      'Interoperabilidade REFI-QDA (QDPX/QDC), W3C Web Annotation, CSV e JSON',
      'Análise assistida por IA em modo BYOK, com o prompt visível',
      'Relatórios de transparência (DA-RT/ATI) e censura de trechos sensíveis',
    ],
  },
  en: {
    applicationSubCategory: 'CAQDAS — qualitative data analysis',
    browserRequirements: 'Requires JavaScript. Chrome or Edge to open and save .qualilab files.',
    description: 'Free, open-source qualitative data analysis software (CAQDAS) that runs entirely in the browser from a single HTML file, with nothing to install and no server of its own. Hierarchical coding of text and PDF passages, document attributes, layered teamwork with reconciliation between coders, REFI-QDA (QDPX/QDC) and W3C Web Annotation interoperability, and BYOK AI-assisted analysis with the full prompt visible to the researcher.',
    keywords: 'caqdas, qda, qualitative data analysis, qualitative research, refi-qda, qdpx, thematic coding, open science',
    featureList: [
      'Hierarchical coding of text and PDF passages',
      'Attributes (categories) per document',
      'Layered teamwork with reconciliation between coders',
      'Blind coding and corpus distribution',
      'REFI-QDA (QDPX/QDC), W3C Web Annotation, CSV and JSON interoperability',
      'BYOK AI-assisted analysis with the prompt visible',
      'Transparency reports (DA-RT/ATI) and redaction of sensitive passages',
    ],
  },
  es: {
    applicationSubCategory: 'CAQDAS — análisis cualitativo de datos',
    browserRequirements: 'Requiere JavaScript. Chrome o Edge para abrir y guardar archivos .qualilab.',
    description: 'Software libre de análisis cualitativo de datos (CAQDAS) que funciona por completo en el navegador, a partir de un único archivo HTML, sin instalación y sin servidor propio. Codificación jerárquica de fragmentos en texto y PDF, categorías por documento, investigación colectiva en capas con reconciliación, interoperabilidad REFI-QDA (QDPX/QDC) y W3C Web Annotation, y análisis asistido por IA en modo BYOK con el prompt completo visible.',
    keywords: 'caqdas, qda, análisis cualitativo, qualitative data analysis, investigación cualitativa, refi-qda, qdpx, codificación temática, ciencia abierta',
    featureList: [
      'Codificación jerárquica de fragmentos en texto y PDF',
      'Categorías (atributos) por documento',
      'Investigación colectiva en capas, con reconciliación entre codificadores',
      'Codificación ciega y distribución del corpus',
      'Interoperabilidad REFI-QDA (QDPX/QDC), W3C Web Annotation, CSV y JSON',
      'Análisis asistido por IA en modo BYOK, con el prompt visible',
      'Informes de transparencia (DA-RT/ATI) y censura de fragmentos sensibles',
    ],
  },
};

function jsonLd(o) {
  return '<script type="application/ld+json">\n'
    + JSON.stringify({ '@context': 'https://schema.org', ...o }, null, 2).replace(/<\//g, '<\\/') + '\n</script>';
}

/* The main picture of an About page: the first capture of its README. Nobody named one, and an
   assistant that recommended QualiLab from /sobre illustrated the answer with another program
   (dec/2026). The alt goes along as the caption: in EN and ES it says the interface is in Portuguese. */
const unescapeHtml = (s) => s.replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"').replace(/&#39;/g, "'").replace(/&amp;/g, '&');
function mainPicture(html, pageUrl) {
  const tag = (/<img\b[^>]*\bsrc="manual-img\/[^"]+"[^>]*>/.exec(html) || [])[0];
  if (!tag) return null;
  const attr = (n) => unescapeHtml((new RegExp('\\b' + n + '="([^"]*)"').exec(tag) || ['', ''])[1]);
  const url = HOME + attr('src');
  return { '@type': 'ImageObject', '@id': pageUrl + '#primaryimage', url, contentUrl: url, caption: attr('alt'), representativeOfPage: true };
}

function structuredData({ about, lang, title, description, pageUrl, manualUrl, crumb, picture }) {
  const page = {
    '@type': about ? 'AboutPage' : 'TechArticle',
    '@id': pageUrl,
    url: pageUrl,
    [about ? 'name' : 'headline']: title,
    description,
    inLanguage: HTML_LANG[lang],
    isPartOf: { '@id': HOME + '#website' },
  };
  if (picture) page.primaryImageOfPage = picture;
  if (about) page.mainEntity = { ...SOFTWARE, ...SOFTWARE_TEXT[lang],
    softwareHelp: { '@type': 'CreativeWork', inLanguage: HTML_LANG[lang], url: manualUrl } };
  else Object.assign(page, { about: { '@id': HOME + '#software' }, author: SOFTWARE.author, license: SOFTWARE.license, image: OG_IMAGE });
  return [jsonLd(page), jsonLd({
    '@type': 'BreadcrumbList',
    itemListElement: [
      { '@type': 'ListItem', position: 1, name: SOFTWARE.name, item: HOME },
      { '@type': 'ListItem', position: 2, name: crumb, item: pageUrl },
    ],
  })].join('\n');
}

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
/* The size of each capture goes in its <img>, and the page keeps its place before it arrives (loading="lazy"). Without it the page grew under whoever followed a
   link to a section: it stopped thousands of pixels before, in another chapter (dec/2026). Width and height are bytes 16 to 23 of a PNG. */
export const pngSizes = (html, dir) => html.replace(/<img\b([^>]*\bsrc="(manual-img\/[^"]+\.png)"[^>]*)>/g, (_, attrs, src) => {
  const b = readFileSync(join(dir, src)); return `<img${attrs} width="${b.readUInt32BE(16)}" height="${b.readUInt32BE(20)}">`;
});
export function buildPage(T, { kind, lang, md, preprocess, source, generator, images }) {
  const { R } = T;
  const about = kind === 'sobre';
  const out = R.render(md, lang, T.marked, preprocess ? { preprocess } : undefined);
  if (images) out.html = pngSizes(out.html, images);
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
    '<!doctype html>\n<!-- GERADO por ' + generator + ' a partir de docs/manual.html e ' + source + '.\n'
    + '     Nao edite: mude a fonte e rode  node ' + generator + ' -->\n'
    + '<html lang="' + HTML_LANG[lang] + '" data-manual-lang="' + lang + '"' + (about ? ' data-page="sobre"' : '') + '>');
  rep('<title>Manual do QualiLab</title>', '<title>' + esc(title) + '</title>');
  rep('<meta name="description" content="Guia completo de uso do QualiLab, do primeiro acesso a publicacao dos resultados.">', [
    '<meta name="description" content="' + esc(description) + '">',
    '<link rel="canonical" href="' + url(lang) + '">',
    '<link rel="alternate" hreflang="pt-BR" href="' + url('pt') + '">',
    '<link rel="alternate" hreflang="en" href="' + url('en') + '">',
    '<link rel="alternate" hreflang="es" href="' + url('es') + '">',
    '<link rel="alternate" hreflang="x-default" href="' + url('en') + '">',
    '<meta property="og:type" content="' + (about ? 'website' : 'article') + '">',
    '<meta property="og:site_name" content="QualiLab QDA">',
    '<meta property="og:title" content="' + esc(title) + '">',
    '<meta property="og:description" content="' + esc(description) + '">',
    '<meta property="og:url" content="' + url(lang) + '">',
    '<meta property="og:locale" content="' + OG_LOCALE[lang] + '">',
    ...R.LANGS.filter((l) => l !== lang).map((l) => '<meta property="og:locale:alternate" content="' + OG_LOCALE[l] + '">'),
    '<meta property="og:image" content="' + OG_IMAGE + '">',
    '<meta property="og:image:width" content="1200">',
    '<meta property="og:image:height" content="630">',
    '<meta property="og:image:alt" content="' + esc(OG_ALT[lang]) + '">',
    '<meta name="twitter:card" content="summary_large_image">',
    structuredData({ about, lang, title, description, pageUrl: url(lang), picture: about ? mainPicture(out.html, url(lang)) : null,
      manualUrl: HOME + R.PAGES.manual[lang].replace(/\.html$/, ''), crumb: about ? ui.aboutLink : ui.manualLink }),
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
