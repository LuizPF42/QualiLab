#!/usr/bin/env node
// Paginas SOBRE do site: docs/sobre.html, about.html e acerca.html (dez/2026, SEO).
//
// O QUE SAO. O README do repositorio publico (PT, EN, ES) e o "pitch" do QualiLab: motivacao, a
// regua comparativa, os recursos, onde os dados ficam, formatos, limites. Ele morava so no GitHub;
// estas paginas o servem em qualilab.app (/sobre, /about, /acerca), com o visual do manual, para quem
// busca cair no site do app e nao no repositorio.
//
// ONDE RODA: NO REPOSITORIO PUBLICO, onde os READMEs sao escritos a mao (decisao do autor, 02/dez/2026:
// gerar na publicacao). O gen-estavel.sh copia este script e a biblioteca (paginas-estaticas.mjs) para
// la e o roda; o CI de la roda o --check, que acusa README editado sem regerar. Por isso a publicacao
// passou a exigir node.
//
// OS LINKS DO README mudam de casa: o manual vira a pagina pronta do manual; os READMEs dos outros
// idiomas viram /about e /acerca; os demais arquivos do repositorio apontam para o GitHub (no site
// eles nao existem). O logo do topo sai, como no manual (a barra superior ja traz a marca). Nenhuma
// imagem de fora fica (ver rewriteLinks). Nada disso toca blocos de codigo (outsideCode).
//
// Uso (na raiz do repositorio publico, ou com --root):
//   node scripts/gen-sobre.mjs [--root <dir>]           # (re)escreve as tres paginas
//   node scripts/gen-sobre.mjs [--root <dir>] --check   # sai 1 se alguma estiver atras do README
import { readFileSync, existsSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join, resolve } from 'node:path';
import { loadTemplate, buildPage, writeOrCheck, lf, fail } from './paginas-estaticas.mjs';

const WHO = 'gen-sobre';
const argRoot = process.argv.indexOf('--root');
const ROOT = argRoot > 0 ? resolve(process.argv[argRoot + 1]) : join(dirname(fileURLToPath(import.meta.url)), '..');
const READMES = { pt: 'README.md', en: 'README.en.md', es: 'README.es.md' };
const GITHUB_BLOB = 'https://github.com/LuizPF42/QualiLab/blob/main/';

const T = loadTemplate(ROOT, WHO);
const SOBRE = T.R.PAGES.sobre;
const MANUAL = T.R.PAGES.manual;
const PAGE_OF_README = Object.fromEntries(Object.entries(READMES).map(([l, f]) => [f, SOBRE[l]]));
// o que ja aponta para uma pagina do site (ou para fora) fica como esta
const OURS = new RegExp('^(?:https?:|mailto:|#|' + [...Object.values(MANUAL), ...Object.values(SOBRE)].map(s => s.replace('.', '\\.')).join('|') + ')');

// aplica fn so FORA de codigo (blocos ``` e `trechos`): um exemplo de codigo com href= ou ](...) e
// texto do README, nao link a reescrever
const CODE = /(```[\s\S]*?```|`[^`\n]*`)/;
function outsideCode(md, fn) {
  return md.split(CODE).map((part, i) => (i % 2 ? part : fn(part))).join('');
}

function preprocessReadme(md) {
  md = md.replace(/<p align="center">[\s\S]*?logo\.png[\s\S]*?<\/p>\s*/i, '');
  return outsideCode(md, rewriteLinks);
}

function rewriteLinks(md) {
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
  md = md.replace(/\]\((?:\.\/)?docs\/MANUAL(?:\.(en|es))?\.md(#[^)\s]*)?\)/g, (_, l, h) => '](' + manual(l, h) + ')');
  md = md.replace(/href="(?:\.\/)?docs\/MANUAL(?:\.(en|es))?\.md(#[^"]*)?"/g, (_, l, h) => 'href="' + manual(l, h) + '"');
  // os READMEs dos outros idiomas -> as outras paginas Sobre
  md = md.replace(/\]\((README(?:\.(?:en|es))?\.md)(#[^)\s]*)?\)/g, (_, f, h) => '](' + PAGE_OF_README[f] + (h || '') + ')');
  md = md.replace(/href="(README(?:\.(?:en|es))?\.md)(#[^"]*)?"/g, (_, f, h) => 'href="' + PAGE_OF_README[f] + (h || '') + '"');
  // o resto do repositorio (schema, scripts, CHANGELOG, SECURITY...) -> GitHub
  md = md.replace(/\]\(([^)\s]+)\)/g, (m, p) => (OURS.test(p) ? m : '](' + GITHUB_BLOB + p.replace(/^\.\//, '') + ')'));
  md = md.replace(/href="([^"]+)"/g, (m, p) => (OURS.test(p) ? m : 'href="' + GITHUB_BLOB + p.replace(/^\.\//, '') + '"'));
  return md;
}

const pages = T.R.LANGS.map((lang) => {
  const file = join(ROOT, READMES[lang]);
  if (!existsSync(file)) fail(WHO, 'falta ' + READMES[lang] + ' em ' + ROOT);
  return {
    rel: 'docs/' + SOBRE[lang],
    html: buildPage(T, {
      kind: 'sobre', lang, md: lf(readFileSync(file, 'utf8')), preprocess: preprocessReadme,
      source: READMES[lang], generator: 'gen-sobre.mjs',
    }),
  };
});
writeOrCheck(ROOT, pages, process.argv.includes('--check'), WHO,
  'rode  node scripts/gen-sobre.mjs  na raiz do repositorio publico e commite.');
