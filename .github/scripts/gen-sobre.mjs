#!/usr/bin/env node
// Paginas SOBRE do site: docs/sobre.html, about.html e acerca.html (dez/2026, SEO).
//
// O QUE SAO. O README do repositorio publico (PT, EN, ES) e o "pitch" do QualiLab: motivacao, a
// regua comparativa, os recursos, onde os dados ficam, formatos, limites. Ele morava so no GitHub;
// estas paginas o servem em qualilab.app (/sobre, /about, /acerca), com o visual do manual, para quem
// busca cair no site do app e nao no repositorio.
//
// gen-estavel.sh copia os READMEs de public/ para o destino e roda este gerador la, onde ele mora em
// .github/scripts/. O CI do destino confere as paginas com --check.
//
// OS LINKS DO README mudam de casa: o manual vira a pagina pronta do manual; os READMEs dos outros
// idiomas viram /about e /acerca; os demais arquivos do repositorio apontam para o GitHub (no site
// eles nao existem). O logo do topo sai, como no manual (a barra superior ja traz a marca). Nenhuma
// imagem de fora fica (ver rewriteLinks). Nada disso toca blocos de codigo (outsideCode).
//
// Uso (na raiz do repositorio publico, ou com --root):
//   node .github/scripts/gen-sobre.mjs [--root <dir>]           # (re)escreve as tres paginas
//   node .github/scripts/gen-sobre.mjs [--root <dir>] --check   # sai 1 se alguma estiver atras do README
import { readFileSync, existsSync } from 'node:fs';
import { join, posix, resolve } from 'node:path';
import { loadTemplate, buildPage, writeOrCheck, lf, fail } from './paginas-estaticas.mjs';

const WHO = 'gen-sobre';
const argRoot = process.argv.indexOf('--root');
const ROOT = argRoot > 0 ? resolve(process.argv[argRoot + 1]) : process.cwd();
const READMES = { pt: 'README.md', en: 'docs/README.en.md', es: 'docs/README.es.md' };
const GITHUB_BLOB = 'https://github.com/LuizPF42/QualiLab/blob/main/';

const T = loadTemplate(ROOT, WHO);
const SOBRE = T.R.PAGES.sobre;
const MANUAL = T.R.PAGES.manual;
const PAGE_OF_README = Object.fromEntries(Object.entries(READMES).map(([l, f]) => [f, SOBRE[l]]));
// o que ja aponta para uma pagina do site (ou para fora) fica como esta
const OURS = new RegExp('^(?:https?:|mailto:|#|manual-img/|' + [...Object.values(MANUAL), ...Object.values(SOBRE)].map(s => s.replace('.', '\\.')).join('|') + ')');

// aplica fn so FORA de codigo (blocos ``` e `trechos`): um exemplo de codigo com href= ou ](...) e
// texto do README, nao link a reescrever
const CODE = /(```[\s\S]*?```|`[^`\n]*`)/;
function outsideCode(md, fn) {
  return md.split(CODE).map((part, i) => (i % 2 ? part : fn(part))).join('');
}

function preprocessReadme(md, home) {
  // o logo do topo, em <img> ou <picture>: images/ nao e servida no site, entao ele viraria imagem
  // quebrada. A busca nao atravessa o fim do paragrafo, senao levaria junto o texto do meio.
  md = md.replace(/<p align="center">(?:(?!<\/p>)[\s\S])*?images\/logo[\w-]*\.(?:png|svg)[\s\S]*?<\/p>\s*/i, '');
  return outsideCode(md, (part) => rewriteLinks(part, home));
}

// home: a pasta do README. Os links dele sao relativos a ela, e as regras abaixo leem a partir da raiz do repositorio.
function rewriteLinks(md, home) {
  const fromRoot = (p) => (/^(?:[a-z][a-z0-9+.-]*:|#|\/)/i.test(p) ? p : posix.join(home, p));
  md = md.replace(/\]\(([^)\s]+)\)/g, (_, p) => '](' + fromRoot(p) + ')');
  md = md.replace(/\b(href|src)="([^"]+)"/g, (_, a, p) => a + '="' + fromRoot(p) + '"');
  // O molde ja destaca as citacoes. Os marcadores de alerta so funcionam no GitHub.
  md = md.replace(/^> \[!(?:NOTE|IMPORTANT)\]\n(?=>)/gm, '');
  /* NENHUMA imagem de fora: as paginas moram na origem do app (qualilab.app), e um selo buscado em
     img.shields.io ou zenodo.org entregaria a esses servicos o endereco de cada visitante. A imagem
     vira o seu texto alternativo; o link em volta dela (o DOI) continua. */
  md = md.replace(/<img\b[^>]*\bsrc="https?:[^"]*"[^>]*>/g, (tag) => {
    const alt = /\balt="([^"]*)"/.exec(tag);
    return alt ? alt[1] : '';
  });
  md = md.replace(/!\[([^\]]*)\]\(https?:[^)]*\)/g, (_, alt) => alt);
  const manual = (lang, hash) => MANUAL[lang || 'pt'] + (hash || '');
  // o manual -> a pagina pronta do manual (as ancoras sao as mesmas: o slug e o do GitHub nos dois)
  md = md.replace(/\]\(docs\/MANUAL(?:\.(en|es))?\.md(#[^)\s]*)?\)/g, (_, l, h) => '](' + manual(l, h) + ')');
  md = md.replace(/href="docs\/MANUAL(?:\.(en|es))?\.md(#[^"]*)?"/g, (_, l, h) => 'href="' + manual(l, h) + '"');
  // os READMEs dos outros idiomas -> as outras paginas Sobre
  md = md.replace(/\]\(((?:docs\/)?README(?:\.(?:en|es))?\.md)(#[^)\s]*)?\)/g, (_, f, h) => '](' + PAGE_OF_README[f] + (h || '') + ')');
  md = md.replace(/href="((?:docs\/)?README(?:\.(?:en|es))?\.md)(#[^"]*)?"/g, (_, f, h) => 'href="' + PAGE_OF_README[f] + (h || '') + '"');
  // As capturas ficam ao lado das paginas, dentro de docs/.
  md = md.replace(/\]\(docs\/manual-img\//g, '](manual-img/');
  md = md.replace(/src="docs\/manual-img\//g, 'src="manual-img/');
  // o resto do repositorio (schema, scripts, CHANGELOG, SECURITY...) -> GitHub
  md = md.replace(/\]\(([^)\s]+)\)/g, (m, p) => (OURS.test(p) ? m : '](' + GITHUB_BLOB + p + ')'));
  md = md.replace(/href="([^"]+)"/g, (m, p) => (OURS.test(p) ? m : 'href="' + GITHUB_BLOB + p + '"'));
  return md;
}

const pages = T.R.LANGS.map((lang) => {
  const file = join(ROOT, READMES[lang]);
  if (!existsSync(file)) fail(WHO, 'falta ' + READMES[lang] + ' em ' + ROOT);
  return {
    rel: 'docs/' + SOBRE[lang],
    html: buildPage(T, {
      kind: 'sobre', lang, md: lf(readFileSync(file, 'utf8')), preprocess: (md) => preprocessReadme(md, posix.dirname(READMES[lang])),
      source: READMES[lang], generator: '.github/scripts/gen-sobre.mjs',
    }),
  };
});
writeOrCheck(ROOT, pages, process.argv.includes('--check'), WHO,
  'rode  node .github/scripts/gen-sobre.mjs  na raiz do repositorio publico e commite.');
