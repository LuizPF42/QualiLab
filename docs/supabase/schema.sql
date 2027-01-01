-- ============================================================
-- QUALILAB — backend coletivo (Supabase / Postgres)
-- ------------------------------------------------------------
-- Cole tudo no SQL Editor do Supabase e clique em Run.
-- Idempotente: pode rodar mais de uma vez sem efeitos colaterais.
-- Depois, em Authentication > Providers, habilite Email e
-- (opcional) "Allow anonymous sign-ins" para o modo visitante.
-- ============================================================

-- ---------- tabelas ----------
create table if not exists public.projects (
  id          uuid primary key default gen_random_uuid(),
  name        text not null,
  code        text not null unique,
  mode        text not null default 'collective',   -- individual | collective
  created_at  timestamptz not null default now(),
  created_by  uuid
);
alter table public.projects add column if not exists mode text not null default 'collective';
-- DISTRIBUICAO/CEGO (jul/2026): duas dimensoes ORTOGONAIS, ambas DESLIGADAS por padrao
-- (projeto que ja existe nao muda de comportamento):
--   restrict_docs = membro so ENXERGA os documentos atribuidos a ele (tabela assignments)
--   blind         = membro so ENXERGA as PROPRIAS codificacoes/respostas (true blind)
-- Combinam: cego + o MESMO doc para 2 pessoas = duplo-cego (confiabilidade inter-codificador);
-- restrito + 1 pessoa por doc = divisao de trabalho. Ver can_see_doc/can_see_authored abaixo.
alter table public.projects add column if not exists blind         boolean not null default false;
alter table public.projects add column if not exists restrict_docs boolean not null default false;
-- DESLIGAR A IA POR PROJETO (S7, ago/2026). Um mecanismo serve os DOIS consumidores — a pesquisa
-- que quer se DECLARAR sem IA, e o admin que teme codificacao de modelo entrando como julgamento
-- humano — mudando so o ESCOPO, e e isso que evita dois flags sobrepostos:
--   'none'    ninguem perde nada
--   'members' membros perdem os paineis; admin mantem
--   'all'     todos perdem, admin inclusive (contrato de Ulisses: fecha-se a porta pra nao poder
--             abri-la sob pressa, e pra poder dizer a equipe "ninguem aqui usa, eu inclusive")
-- NAO E FRONTEIRA TECNICA: em BYOK o navegador fala DIRETO com o provedor e qualquer pessoa copia
-- o trecho pra outra aba. O que isto faz e LIMITAR A TAXA, e o dano escala com VOLUME (tres
-- codificacoes por copiar-colar nao movem concordancia; duzentas sugestoes aceitas substituem o
-- julgamento do codificador). O default 'none' e RETROCOMPATIBILIDADE de projeto ANTIGO: projeto
-- novo nunca cai nele, porque a criacao PERGUNTA e nasce desativado.
alter table public.projects add column if not exists restrict_ai text not null default 'none';
-- ESPELHAR BASE: o interruptor do espelho AUTOMATICO antes das operacoes irreversiveis. Ligado por
-- padrao (pedido do autor, 03/set/2026): quem desliga sabe o que perde, e a tela diz o custo em
-- tamanho. Decisao do PROJETO, como restrict_ai — muda pelo set_project_flags (admin) e fica na trilha.
alter table public.projects add column if not exists snapshots_auto boolean not null default true;
-- TRAVAR O VERBETE DOS CODIGOS (set/2026). O memo de escopo 'code' e a DEFINICAO do codigo — a
-- rubrica que o codificador segue e que o prompt da IA recebe. Num estudo de validacao ele e o
-- INSTRUMENTO: reescrito no meio da rodada, as codificacoes de antes e de depois deixam de ser
-- comparaveis e NADA na tela denuncia (as duas metades continuam parecendo a mesma tarefa; o
-- trigger memos_provenance so guarda QUEM editou por ULTIMO, ou seja serve para descobrir
-- depois, nunca para impedir).
-- POR QUE UMA FLAG, e nao tirar 'code' do memo_is_note: aquela funcao existe para o VIEWER
-- COMENTAR, e memo de codigo e comentario legitimo na maioria dos projetos — fechar para todo
-- mundo cobraria de todos por um risco que so existe enquanto uma rodada esta em campo. Ligada,
-- a escrita vai para ADMIN (nao para can_edit): a trava serve justamente contra o membro que
-- codifica, que e quem tem o instrumento aberto na tela.
-- Default FALSE: projeto que ja existia nao muda de comportamento.
alter table public.projects add column if not exists restrict_code_memos boolean not null default false;
-- GABARITO DE CATEGORIA SOB CEGO (set/2026). `layer='final'` significa DUAS coisas nas duas tabelas:
-- em codings e o gabarito da CODIFICACAO, consolidado na Reconciliacao — e o que se esta medindo,
-- e sob cego fica oculto SEMPRE (nao e configuravel); em doc_values pode ser um veredito por
-- documento OU metadado do DESENHO (plataforma, perfil sorteado, tema), e ai esconde-lo deixa o
-- codificador cego sem saber de que material se trata. A regra tratava as duas como a mesma coisa;
-- esta flag desfaz so essa conflacao. O NOME e sobre a PROPRIEDADE que o projeto declara ("as
-- categorias aqui sao configuracao do estudo, nao juizo de ninguem"), e a visibilidade e a
-- consequencia — um nome mecanico convidaria a reusa-la em codings, que e exatamente o que nao
-- pode acontecer. Le-a SO o can_see_value, consumido SO pela doc_values_select.
-- Default FALSE: projeto que ja existia nao muda de comportamento. Nao viaja no .qualilab (governa
-- a EQUIPE, como blind/restrict_docs).
alter table public.projects add column if not exists cats_are_metadata boolean not null default false;
-- REGRAS DE ACESSO POR PAPEL (set/2026): overrides por papel do que o LEITOR e o MEMBRO podem fazer
-- ({member:{code:false}, viewer:{comment:false}}); vazio = o comportamento de antes. Lido pelo
-- role_can (abaixo, ao lado do can_edit); escrito so pelo set_role_caps (admin), que valida e leva
-- a trilha. Decidido na CRIACAO do projeto coletivo (a matriz do Gate) e editavel no hub.
alter table public.projects add column if not exists role_caps jsonb not null default '{}'::jsonb;
alter table public.projects drop constraint if exists projects_restrict_ai_check;
alter table public.projects add constraint projects_restrict_ai_check check (restrict_ai in ('none','members','all'));
-- TRAVA DE UMA VIA. Existe porque o interruptor e REVERSIVEL, e a reversibilidade abre exatamente
-- um buraco na declaracao do Relatorio: da pra ativar, conversar SEM salvar a conversa e desativar
-- de volta, e o bloco (que conta conversas salvas e memorias) diria "os recursos de IA nao foram
-- ativados neste projeto", que e FALSO. Ela registra DISPONIBILIDADE, nunca uso — confundir os
-- dois recria o defeito da frase datada, que PRESSUPUNHA uso anterior.
alter table public.projects add column if not exists ai_ever_enabled boolean not null default false;
-- backfill honesto: projeto que ja existia sempre teve os paineis disponiveis.
update public.projects set ai_ever_enabled = true where restrict_ai <> 'all' and not ai_ever_enabled;

create table if not exists public.members (
  id           uuid primary key default gen_random_uuid(),
  project_id   uuid not null references public.projects(id) on delete cascade,
  user_id      uuid not null,
  display_name text not null default 'anonimo',
  role         text not null default 'member',   -- admin | member | viewer
  joined_at    timestamptz not null default now(),
  unique (project_id, user_id)
);
alter table public.members add column if not exists role text not null default 'member';
-- The creator becomes the admin ONLY where nobody is one (the projects from before the column). Without that
-- condition every "update the server" gave the role back to a creator the team had demoted, or who had left
-- and come back as a member.
update public.members m set role = 'admin'
  from public.projects p
  where m.project_id = p.id and m.user_id = p.created_by and m.role <> 'admin'
    and not exists (select 1 from public.members a where a.project_id = p.id and a.role = 'admin');

create table if not exists public.documents (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  name        text not null,
  content     text not null default '',
  created_at  timestamptz not null default now(),
  created_by  uuid
);
-- PDF-BLOCK (Camada 2): o texto+offset continua a espinha; guardar o PDF ORIGINAL e' aditivo.
-- Nos modos arquivo/local os bytes vivem no .qualilab (zip) / IndexedDB. Na NUVEM iriam pro
-- Supabase Storage (bucket 'pdfs', objeto '<doc_id>.pdf') e a linha so marca has_pdf. So com
-- CONSENTIMENTO EXPLICITO (decisao do autor) e planejado como removivel.
alter table public.documents add column if not exists has_pdf boolean not null default false;
-- WHEN THE TEXT LAST CHANGED (app 1.4.86). After a write that does not touch documents (codes,
-- categories, codings) the app re-reads the document list WITHOUT the text and downloads again only
-- the text whose stamp moved; before this, every such write pulled the whole corpus (16.8 MB on a real
-- project of 141 documents). The stamp belongs to the SERVER: trg_documents_content_stamp (below, next
-- to documents_guard) sets it when `content` changes and keeps it on any other update, whatever the
-- client sends. Only the TEXT counts, on purpose: name and has_pdf already travel in the light list,
-- so stamping a rename would only make every client download that text again for nothing.
-- `default now()` and not clock_timestamp(): a stable default fills existing rows without rewriting
-- the table; new rows get their value from the trigger.
alter table public.documents add column if not exists content_updated_at timestamptz not null default now();
-- bucket privado 'pdfs' (bytes como '<doc_id>.pdf') + RLS por MEMBRO do projeto do documento.
-- O front so sobe o PDF pra nuvem com CONSENTIMENTO explicito (cloudPdfConsentOk no index.html).
insert into storage.buckets (id, name, public) values ('pdfs','pdfs',false) on conflict (id) do nothing;
-- As 4 policies do bucket MUDARAM DE LUGAR (jul/2026): passaram a depender de can_see_doc()
-- (distribuicao restritiva), que so pode ser criada depois de is_admin e da tabela assignments.
-- Rodar este arquivo de cima para baixo num banco NOVO falharia aqui. Elas agora ficam na
-- secao RLS, logo apos as policies de doc_values. Ver "RLS: storage (PDF original)".

create table if not exists public.categories (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  name        text not null,
  kind        text not null default 'single',     -- single | text | select | date | checkbox | number | boolean
                                                  -- (number/boolean desde ago/2026; sem check constraint de proposito:
                                                  --  o cliente e a autoridade sobre o vocabulario de tipos, e uma
                                                  --  constraint aqui exigiria migracao a cada tipo novo)
  options     jsonb not null default '[]'::jsonb,
  description text not null default '',
  color       int  not null default 0,
  position    int  not null default 0
);
alter table public.categories add column if not exists description text not null default '';

create table if not exists public.doc_values (
  id           uuid primary key default gen_random_uuid(),
  project_id   uuid not null references public.projects(id) on delete cascade,
  document_id  uuid not null references public.documents(id) on delete cascade,
  category_id  uuid not null references public.categories(id) on delete cascade,
  value        text not null default '',
  set_by       uuid,
  author_name  text not null default 'anonimo',
  layer        text not null default 'individual',  -- individual | final (gabarito)
  updated_at   timestamptz not null default now(),
  unique (document_id, category_id, set_by, layer)
);
alter table public.doc_values add column if not exists layer text not null default 'individual';
alter table public.doc_values drop constraint if exists doc_values_document_id_category_id_key;
-- (dec/2026) a fresh database got the four-column uniqueness TWICE: the inline `unique (...)` of the
-- create table above (named by Postgres) and doc_values_uniq below. Two identical unique indexes, both
-- checked on every write. The named one stays (the do block below creates it where it is missing).
alter table public.doc_values drop constraint if exists doc_values_document_id_category_id_set_by_layer_key;
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'doc_values_uniq') then
    alter table public.doc_values add constraint doc_values_uniq
      unique (document_id, category_id, set_by, layer);
  end if;
end $$;

create table if not exists public.codes (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  parent_id   uuid references public.codes(id) on delete cascade,
  name        text not null,
  hue         int  not null default 0,
  depth       int  not null default 0,
  position    int  not null default 0,
  is_redaction boolean not null default false,
  pos_x       double precision,
  pos_y       double precision
);
alter table public.codes add column if not exists is_redaction boolean not null default false;
-- posicao no "quadro branco espacial" do Esquema (aba Codigos -> Mapa). null = nao posicionado
-- (nao destrutivo: projeto antigo abre normal e recebe placement automatico por familia).
alter table public.codes add column if not exists pos_x double precision;
alter table public.codes add column if not exists pos_y double precision;

create table if not exists public.codings (
  id           uuid primary key default gen_random_uuid(),
  project_id   uuid not null references public.projects(id) on delete cascade,
  document_id  uuid not null references public.documents(id) on delete cascade,
  code_id      uuid not null references public.codes(id) on delete cascade,
  span_start   int  not null,
  span_end     int  not null,
  quote        text not null default '',
  layer        text not null default 'individual',  -- individual | final (consolidada)
  created_by   uuid,
  author_name  text not null default 'anonimo',
  created_at   timestamptz not null default now(),
  pdf_region   jsonb   -- PDF-BLOCK: geometria do retângulo do OCR de área {page,x,y,w,h} (0..1); null = codificação de texto comum
);
alter table public.codings add column if not exists layer text not null default 'individual';
alter table public.codings add column if not exists pdf_region jsonb;   -- PDF-BLOCK (idempotente p/ bancos já criados)
-- S8: PROVENIENCIA — de onde veio o julgamento que criou a linha. 'manual' (default) | 'ai'
-- (sugerido por modelo e aprovado item a item) | 'agreement' (concordancia registrada na
-- Reconciliacao, com a resposta alheia ja visivel). Vocabulario reusado da ia_memory.source.
-- SEM check constraint, seguindo o precedente da ia_memory: valor novo nesta familia e esperado
-- (a propria S8 preve), e um check obrigaria migracao nos dois projetos a cada valor novo.
alter table public.codings add column if not exists source text not null default 'manual';

-- ---------- indices de performance (ago/2026) ----------
-- codings/doc_values sem indice nas FKs mais filtradas causava sequential
-- scan -> timeout no PostgREST ("Thread killed by timeout manager") ->
-- retry do cliente -> estouro de egress no Free Plan. Ver migrations/2026-08-indices-performance.sql.
create index if not exists codings_document_id_idx    on public.codings (document_id);
-- (dec/2026) (project_id, id) and not (project_id) alone: the project-wide reads page by key
-- (`where project_id = $1 and id > $2 order by id limit 1000`, pageAllByKey), and this is the
-- index that query wants; the one-column index it replaces is its prefix, so nothing loses.
create index if not exists codings_project_id_id_idx  on public.codings (project_id, id);
drop index if exists public.codings_project_id_idx;
create index if not exists codings_code_id_idx        on public.codings (code_id);
create index if not exists doc_values_project_id_id_idx on public.doc_values (project_id, id);
drop index if exists public.doc_values_project_id_idx;
create index if not exists doc_values_category_id_idx on public.doc_values (category_id);
create index if not exists documents_project_id_idx   on public.documents (project_id);

-- ---------- distribuicao: quem codifica o que (jul/2026) ----------
-- Uma linha por (documento, pesquisador). Sozinha e so um PLANO de trabalho; vira restricao
-- de verdade quando projects.restrict_docs esta ligado (ver can_see_doc). Serve aos dois
-- caminhos que o autor pediu: divisao de trabalho (1 pessoa por doc) e true blind (o MESMO
-- doc para 2+ pessoas, com projects.blind ligado).
create table if not exists public.assignments (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  document_id uuid not null references public.documents(id) on delete cascade,
  user_id     uuid not null,
  assigned_at timestamptz not null default now(),
  assigned_by uuid,
  unique (document_id, user_id)
);
-- SEG-4 (integridade, o par da condicao em can_see_doc): sem a FK composta nada impede uma
-- atribuicao cujo documento pertence a OUTRO projeto. A condicao na funcao ja fecha o ACESSO;
-- esta aqui impede a linha inconsistente de existir. Exige a unique (id, project_id) em
-- documents, redundante com a PK e util so como alvo da FK. Idempotentes. Aplicar num banco
-- com linha violadora FALHA -- e isso e informacao, nao acidente.
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'documents_id_project_key') then
    alter table public.documents add constraint documents_id_project_key unique (id, project_id);
  end if;
  if not exists (select 1 from pg_constraint where conname = 'assignments_doc_project_fkey') then
    alter table public.assignments add constraint assignments_doc_project_fkey
      foreign key (document_id, project_id) references public.documents (id, project_id) on delete cascade;
  end if;
end $$;
-- (dec/2026) assignments_doc_idx was (document_id, user_id), the same columns as the table's unique
-- constraint, whose index already serves every lookup: one more index to write, nothing to gain
drop index if exists public.assignments_doc_idx;
create index if not exists assignments_user_idx    on public.assignments (user_id);
create index if not exists assignments_project_idx on public.assignments (project_id);

-- SAME PROJECT, AS A CONSTRAINT (audits of 31/out/2026). The insert policies authorize the project a
-- row DECLARES, and the single-column foreign keys only say that the referenced row EXISTS, so the
-- admin of one project could write rows there pointing at the documents, codes and attributes of
-- another: can_see_doc answers true as soon as distribution is off, without asking whose document
-- that is. The pgTAP 012 measured it, "caught: no exception". What knows the answer is a composite
-- foreign key, the lesson of SEG-4 again. The single-column ones stay: they do no harm, and dropping
-- them would be one more thing to get wrong in a live migration.
-- `codes.parent_id` needs none: codes_acyclic_guard already refuses a parent from another project.
-- Applying this on a database with a violating row FAILS, and that is information, not an accident
-- (the migration lists the query that finds them).
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'codes_id_project_key') then
    alter table public.codes add constraint codes_id_project_key unique (id, project_id);
  end if;
  if not exists (select 1 from pg_constraint where conname = 'categories_id_project_key') then
    alter table public.categories add constraint categories_id_project_key unique (id, project_id);
  end if;
  if not exists (select 1 from pg_constraint where conname = 'codings_doc_project_fkey') then
    alter table public.codings add constraint codings_doc_project_fkey
      foreign key (document_id, project_id) references public.documents (id, project_id) on delete cascade;
  end if;
  if not exists (select 1 from pg_constraint where conname = 'codings_code_project_fkey') then
    alter table public.codings add constraint codings_code_project_fkey
      foreign key (code_id, project_id) references public.codes (id, project_id) on delete cascade;
  end if;
  if not exists (select 1 from pg_constraint where conname = 'doc_values_doc_project_fkey') then
    alter table public.doc_values add constraint doc_values_doc_project_fkey
      foreign key (document_id, project_id) references public.documents (id, project_id) on delete cascade;
  end if;
  if not exists (select 1 from pg_constraint where conname = 'doc_values_cat_project_fkey') then
    alter table public.doc_values add constraint doc_values_cat_project_fkey
      foreign key (category_id, project_id) references public.categories (id, project_id) on delete cascade;
  end if;
end $$;

-- ---------- funções de pertencimento ----------
create or replace function public.is_member(p uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select exists (select 1 from public.members where project_id = p and user_id = auth.uid());
$$;

create or replace function public.is_admin(p uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select exists (select 1 from public.members where project_id = p and user_id = auth.uid() and role = 'admin');
$$;

-- PAPEL 'viewer' (somente leitura, ago/2026): le tudo o que um membro le — as MESMAS restricoes
-- de blind e restrict_docs continuam valendo, nao ha caminho de visibilidade novo — e nao muda
-- material nenhum. E o orientador, o parecerista, o colega que le e devolve leitura.
-- can_edit e a fronteira: onde uma policy de ESCRITA dizia is_member, hoje diz can_edit.
create or replace function public.can_edit(p uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select exists (select 1 from public.members
                 where project_id = p and user_id = auth.uid() and role <> 'viewer');
$$;

-- REGRAS DE ACESSO POR PAPEL E POR ITEM (set/2026). Substitui o can_edit tudo-ou-nada nas policies
-- de escrita do MATERIAL: documentos (add_docs), codigos (edit_codes), codificacoes e valores de
-- categoria (code), verbete (edit_code_memos), notas (comment), IA (use_ai) e o bucket pdfs. O que
-- sobra ao can_edit sao os memos de CONFIGURACAO (escopos ai_*, cloud_stopwords). Admin: tudo, fixo.
-- Override em projects.role_caps ({member:{cap:bool}, viewer:{cap:bool}}); sem override, os
-- defaults abaixo sao EXATAMENTE o comportamento anterior (membro faz tudo, leitor le e comenta).
-- A tabela de defaults TEM de casar com CAP_DEFAULTS em src/dados/regras-de-acesso.js.
-- Sem linha em members -> sem linha no select -> NULL -> a policy trata como falso.
-- O `coalesce(..., false)` DE FORA E A CORRECAO DO S02, e ele nao e cosmetico: funcao SQL cujo
-- corpo e um select SEM LINHA devolve NULL, nao false. Em POLICY isso era inofensivo (a RLS trata
-- NULL como falso), mas em plpgsql `if not public.role_can(...) then raise` vira `if NULL`, que
-- NAO entra no ramo de recusa -- e a RPC security definer seguia adiante. Medido: sem sessao e
-- como nao-membro, o `set_memory_active` desligava a memoria. Uma funcao de autorizacao tem de
-- ser TOTAL; deixar o cuidado para cada chamador significa acertar em todos, para sempre.
-- (A outra da familia e a comparacao `p_user <> auth.uid()` do remove_member -- ver SEG-1.)
create or replace function public.role_can(p_project uuid, p_cap text)
returns boolean language sql security definer stable set search_path = public as $$
  select coalesce((
    select case m.role
      when 'admin'  then true
      when 'member' then coalesce((pr.role_caps->'member'->>p_cap)::boolean,
                                  p_cap in ('comment','code','add_docs','edit_codes','edit_code_memos','use_ai'))
      when 'viewer' then coalesce((pr.role_caps->'viewer'->>p_cap)::boolean,
                                  p_cap in ('comment','edit_code_memos'))
      else false end
    from public.members m join public.projects pr on pr.id = m.project_id
    where m.project_id = p_project and m.user_id = auth.uid()
  ), false);
$$;

-- A EXCECAO DO VIEWER E O MEMO — ele COMENTA —, mas a tabela `memos` guarda DUAS coisas
-- diferentes: nota E configuracao do estudo (os seis ai_*, o ai_prompt e o cloud_stopwords).
-- Configuracao nao e comentario: mexer nela muda o que a IA recebe e o que a nuvem de palavras
-- ignora, ou seja decisao metodologica. Esta funcao e a linha entre as duas, e ela e a mesma
-- distincao que o MEMO_PROJECT_SCOPES do cliente ja fazia por outro motivo.
-- ESCOPO NOVO DE NOTA entra aqui; escopo novo de CONFIG nao entra, e fica fechado por default.
create or replace function public.memo_is_note(p_scope text)
returns boolean language sql immutable set search_path = public as $$
  select p_scope in ('project','document','code','coding');
$$;

-- a trava do verbete esta ligada neste projeto? (ver o comentario da coluna restrict_code_memos)
create or replace function public.code_memos_locked(p_project uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select coalesce((select pr.restrict_code_memos from public.projects pr where pr.id = p_project), false);
$$;

-- ---------- RPCs ----------
-- codigo de convite com 10 chars hex (16^10 ~ 1,1 trilhao de combinacoes; os 6 antigos
-- eram enumeraveis, 16,7M). p_mode validado — antes qualquer string era aceita.
-- ---------- helpers de visibilidade (distribuicao / cego) ----------
-- CUIDADO (mesma classe do bug de shadowing que negou o bucket 'pdfs' inteiro): estas funcoes
-- comparam colunas homonimas (documents.id, projects.id, assignments.document_id) dentro de
-- subselects usados em POLICY. Por isso TODO parametro leva prefixo p_ e TODA tabela leva alias.

-- documento visivel? restricao desligada, ou admin, ou atribuido a mim.
-- Com restrict_docs LIGADO, documento SEM nenhuma atribuicao fica so com o admin (senao
-- sobraria um meio-estado ambiguo: corpus recem-importado aberto a todos ate ser distribuido).
create or replace function public.can_see_doc(p_project uuid, p_doc uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select not coalesce((select pr.restrict_docs from public.projects pr where pr.id = p_project), false)
      or public.is_admin(p_project)
      -- SEG-4: `a.project_id = p_project` NAO e redundante. Sem ela, a condicao casa
      -- QUALQUER atribuicao daquele documento para aquele usuario, e escrever atribuicao so
      -- exige ser admin de ALGUM projeto (assignments_write olha o project_id da LINHA) --
      -- entao um membro criava o projeto dele, se declarava admin la, gravava uma atribuicao
      -- apontando o documento alheio, e o restrict_docs do projeto de origem caia. A FK
      -- composta (document_id, project_id) fecha o mesmo buraco pelo lado do DADO.
      or exists (select 1 from public.assignments a
                  where a.document_id = p_doc and a.user_id = auth.uid()
                    and a.project_id = p_project);
$$;

-- linha autoral visivel? cego desligado, ou admin, ou a linha e minha.
-- Vale para codings.created_by e doc_values.set_by. No cego a camada 'final' (gabarito, que o
-- admin carimba) TAMBEM sai da vista do membro, de proposito: revelar o gabarito no meio de um
-- estudo cego contamina a codificacao. Desligue o cego para liberar.
create or replace function public.can_see_authored(p_project uuid, p_owner uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select not coalesce((select pr.blind from public.projects pr where pr.id = p_project), false)
      or public.is_admin(p_project)
      or p_owner = auth.uid();
$$;

-- valor de CATEGORIA visivel? E o can_see_authored MAIS a excecao que o projeto declara com
-- cats_are_metadata (ver o comentario da coluna). PREDICADO PROPRIO, consumido SO pela policy
-- doc_values_select, de proposito: o can_see_authored tem quatro consumidores (codings_select,
-- memo_visible no escopo 'coding', activity_select e esta policy), e mexer NELE liberaria ao membro
-- cego o gabarito da CODIFICACAO e a nota analitica alheia — o estudo cego acabaria, calado.
create or replace function public.can_see_value(p_project uuid, p_owner uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select public.can_see_authored(p_project, p_owner)
      or coalesce((select pr.cats_are_metadata from public.projects pr where pr.id = p_project), false);
$$;

-- memo visivel? os escopos que apontam para um documento ('document') ou para um trecho
-- ('coding', via a coding) herdam a visibilidade do ALVO; os demais (project, code, ai_*)
-- seguem abertos ao membro.
--
-- CORRIGIDO 29/jul: o escopo 'coding' herdava so o can_see_doc, e faltava o can_see_authored —
-- ou seja, sob CODIFICACAO CEGA o servidor escondia a coding alheia e MANDAVA a nota dela. A
-- nota analitica e o raciocinio do codificador, o dado que mais contamina um estudo cego, e o
-- cliente ainda a exibia: o MemoNav caia num fallback "(trecho removido)" que mostrava o inicio
-- do CONTEUDO como preview. Nao era vazamento silencioso, era vazamento legivel.
-- A regra agora e a MESMA da policy codings_select (documento E autor), que e o unico jeito de
-- os dois nao divergirem de novo: memo de trecho segue exatamente a visibilidade do trecho.
-- Efeito colateral aceito: memo ORFAO (coding inexistente) deixa de ser servido a qualquer um,
-- porque o `exists` da false quando nao ha linha. Orfao nao deveria existir (os triggers
-- memos_gc limpam nos cascades) e servir memo cujo alvo sumiu era justamente o que alimentava
-- aquele fallback do MemoNav.
create or replace function public.memo_visible(p_project uuid, p_scope text, p_target uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select case
    when p_scope = 'document' then public.can_see_doc(p_project, p_target)
    when p_scope = 'coding'   then exists (
      select 1 from public.codings c
       where c.id = p_target
         and c.project_id = p_project
         and public.can_see_doc(p_project, c.document_id)
         and public.can_see_authored(p_project, c.created_by))
    else true
  end;
$$;

-- ---------- TRILHA DE AUDITORIA (S4, set/2026) ----------
-- Uma linha por OPERACAO que alterou o projeto (import, mesclagem, exclusao, aplicacao em lote,
-- consolidacao, mudanca de configuracao, export), nunca por linha de dado. A spec e a
-- to-do/spec-trilha-auditoria.md; o levantamento do campo esta no S9 do to-do (o NVivo manda
-- LIMPAR o log dele por desempenho, que e o preco de logar linha; o OpenQDA grava o texto do
-- trecho em old/new_values, que e um segundo canal do corpus).
-- APPEND-ONLY: sem policy de UPDATE nem de DELETE, e o grant e SO select+insert — o revoke abaixo
-- desfaz o que o ALTER DEFAULT PRIVILEGES do fim do arquivo (ou o do bootstrap do Supabase) deu a
-- tabela ao ser criada num banco que ja existia. Nao e prova forense: o operador do servidor
-- sempre pode. A trilha RELATA.
-- FORA da publicacao supabase_realtime de proposito (regra de ouro #11): evento nao e dado de
-- tela quente, e cada import dispararia recarga em todo mundo.
-- `detail` e jsonb com nomes e contagens, NUNCA texto do corpus (o cliente proibe `quote` e afins
-- antes de gravar — src/dados/trilha-de-auditoria.js); `target_name` e o nome CONGELADO no momento
-- do evento, para sobreviver a exclusao do alvo; `at` e o relogio do cliente (o que se exibe),
-- `created_at` o do servidor (o que ordena). `id` vem do cliente (replay idempotente na fila e
-- dedup por id na viagem pelo .qualilab); o default so serve ao log_activity.
create table if not exists public.activity (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  op          text not null,
  target_kind text,
  target_id   uuid,
  target_name text,
  layer       text,
  detail      jsonb not null default '{}'::jsonb,
  actor       uuid,
  actor_name  text not null default 'anonimo',
  at          timestamptz not null default now(),
  created_at  timestamptz not null default now()
);
alter table public.activity add column if not exists server_verified boolean not null default false;
create index if not exists activity_project_idx on public.activity (project_id, created_at);
alter table public.activity enable row level security;
revoke all on public.activity from anon, authenticated;
grant select, insert on public.activity to authenticated;
-- VISIBILIDADE POR REUSO, sem predicado novo (spec §4): evento que aponta um documento passa pelo
-- can_see_doc (distribuicao restrita), e o AUTOR do evento passa pelo can_see_authored (cego) — os
-- dois eixos que os memos ja pagaram para aprender (gotcha 1b). Consequencia aceita: sob cego o
-- membro ve quase so os proprios eventos e o admin ve tudo; levantar o cego revela a trilha inteira,
-- porque a policy e lida em tempo de leitura sobre as flags atuais, como as codificacoes. Evento
-- IMPORTADO (actor null) segue o MESMO tratamento da codificacao importada sob cego (fica com o
-- admin) — e por isso nao ha clausula propria para layer='final': o can_see_authored ja a cobre.
-- Evento de EQUIPE (target_kind 'member') e visivel a todo membro sempre (decisao ⚑4 da spec):
-- quem entrou e saiu nao revela codificacao de ninguem.
drop policy if exists activity_select on public.activity;
create policy activity_select on public.activity for select using (
  public.is_member(project_id)
  and (
    (target_kind = 'member' and server_verified)
    or (
      (target_kind is distinct from 'document' or target_id is null or public.can_see_doc(project_id, target_id))
      and public.can_see_authored(project_id, actor)
    )
  )
);
-- INSERT: cada um grava so como si mesmo; admin pode gravar ator livre (a trilha que vem num
-- .qualilab chega com actor null — a mesma excecao do created_by das codificacoes importadas).
-- is_member, e nao can_edit, de proposito: o viewer EXPORTA, e "dado saiu do projeto" e justamente o
-- evento que um comite de etica pergunta.
drop policy if exists activity_insert on public.activity;
create policy activity_insert on public.activity for insert with check (
  public.is_member(project_id) and not server_verified
  and (actor = auth.uid() or (actor is null and public.is_admin(project_id)))
);
-- O que os RPCs de gestao gravam, dentro da PROPRIA transacao (cliente velho em cache, ou chamada
-- direta ao RPC, nao tem como pular). `trail_started` PREGUICOSO, o mesmo que o cliente faz: nasce
-- no primeiro evento de cada projeto, sem backfill (honestidade > completude retroativa).
-- NAO e chamavel por anon/authenticated (revoke abaixo): roda so de dentro dos RPCs security
-- definer, que executam como o dono do banco — a mesma regra das funcoes de trigger.
create or replace function public.log_activity(p_project uuid, p_op text, p_kind text, p_target uuid, p_name text, p_layer text, p_detail jsonb)
returns void language plpgsql security definer set search_path = public as $$
declare v_actor_name text;
begin
  select m.display_name into v_actor_name from public.members m where m.project_id = p_project and m.user_id = auth.uid();
  v_actor_name := coalesce(v_actor_name, 'anonimo');
  if p_op <> 'trail_started' and not exists (select 1 from public.activity a where a.project_id = p_project) then
    insert into public.activity (project_id, op, actor, actor_name) values (p_project, 'trail_started', auth.uid(), v_actor_name);
  end if;
  insert into public.activity (project_id, op, target_kind, target_id, target_name, layer, detail, actor, actor_name, server_verified)
    values (p_project, p_op, p_kind, p_target, p_name, p_layer, coalesce(p_detail, '{}'::jsonb), auth.uid(), v_actor_name, true);
end; $$;
revoke execute on function public.log_activity(uuid,text,text,uuid,text,text,jsonb) from public, anon, authenticated;

-- ---------- ESPELHAR BASE (ponto de restauracao, set/2026) ----------
-- Um ESPELHO e o projeto inteiro num instante (o buildQualilabDb menos a trilha), que se pode
-- restaurar. Spec: to-do/spec-espelhar-base.md. O METADADO mora nesta tabela (listar sem baixar o
-- bucket); o RETRATO mora no bucket `snapshots`, objeto `<project_id>/<id>.json`. Membro le a lista;
-- so ADMIN cria e apaga (restaurar e destrutivo, e criar escreve no bucket). Sem UPDATE: um espelho
-- nao se edita, se apaga. As linhas cascateiam com o projeto; os objetos do bucket nao (o cliente
-- os remove best-effort antes do delete_project). FORA do realtime.
create table if not exists public.snapshots (
  id          uuid primary key,
  project_id  uuid not null references public.projects(id) on delete cascade,
  at          timestamptz not null default now(),
  reason      text not null default 'manual' check (reason in ('manual','auto')),
  before      text,
  label       text,
  size        bigint not null default 0,
  counts      jsonb not null default '{}'::jsonb,
  created_by  uuid,
  actor_name  text not null default 'anonimo',
  created_at  timestamptz not null default now()
);
create index if not exists snapshots_project_idx on public.snapshots (project_id, at desc);
alter table public.snapshots enable row level security;
revoke all on public.snapshots from anon, authenticated;
grant select, insert, delete on public.snapshots to authenticated;
drop policy if exists snapshots_select on public.snapshots;
create policy snapshots_select on public.snapshots for select using ( public.is_member(project_id) );
drop policy if exists snapshots_insert on public.snapshots;
create policy snapshots_insert on public.snapshots for insert with check ( public.is_admin(project_id) and created_by = auth.uid() );
drop policy if exists snapshots_delete on public.snapshots;
create policy snapshots_delete on public.snapshots for delete using ( public.is_admin(project_id) );
-- Retrato montado no servidor (dez/2026): tabela irma para preservar S01 (membro lista metadados em
-- `snapshots`, mas so ADMIN le o retrato inteiro) e evitar o vai-e-volta de rede e Storage.
-- Escrita apenas pela RPC create_project_snapshot; exclusao cascateia com `snapshots` e `projects`.
create table if not exists public.snapshot_payloads (
  snapshot_id uuid primary key references public.snapshots(id) on delete cascade,
  project_id  uuid not null references public.projects(id) on delete cascade,
  payload     jsonb not null
);
create index if not exists snapshot_payloads_project_idx on public.snapshot_payloads (project_id);
alter table public.snapshot_payloads enable row level security;
revoke all on public.snapshot_payloads from anon, authenticated;
grant select on public.snapshot_payloads to authenticated;
drop policy if exists snapshot_payloads_select on public.snapshot_payloads;
create policy snapshot_payloads_select on public.snapshot_payloads
  for select using ( public.is_admin(project_id) );
-- o bucket: privado; o primeiro segmento do nome e o project_id. Qualifique storage.objects.name
-- (gotcha #8 — 'name' cru dentro de um subselect com outra tabela liga na coluna errada).
insert into storage.buckets (id, name, public) values ('snapshots','snapshots',false) on conflict (id) do nothing;
-- S01: BAIXAR o retrato e de ADMIN; LISTAR os metadados (a tabela `snapshots`, acima) segue de
-- membro. O objeto e o projeto INTEIRO num JSON -- documentos, codificacoes de todo mundo, memos
-- e gabarito -- e uma autorizacao de Storage NAO reaplica a RLS de cada registro serializado la
-- dentro: num estudo com `blind` ou `restrict_docs` ligado o membro baixava exatamente o que as
-- consultas recusam, inclusive o estado ANTERIOR a uma mudanca de distribuicao.
-- POR QUE NAO FILTRAR O RETRATO POR LEITOR: espelho filtrado deixa de ser ponto de restauracao --
-- restaurar a partir dele apagaria o que aquele leitor nao via. O retrato e integral por
-- definicao, entao quem nao pode ver o todo nao pode baixa-lo. Nao ha perda de fluxo: o
-- `restoreSnapshot` ja e admin e e o unico consumidor do getSnapshot.
drop policy if exists "snapshots_select" on storage.objects;
create policy "snapshots_select" on storage.objects for select to authenticated
  using ( bucket_id='snapshots' and public.is_admin(split_part(storage.objects.name,'/',1)::uuid) );
drop policy if exists "snapshots_insert" on storage.objects;
create policy "snapshots_insert" on storage.objects for insert to authenticated
  with check ( bucket_id='snapshots' and public.is_admin(split_part(storage.objects.name,'/',1)::uuid) );
drop policy if exists "snapshots_update" on storage.objects;
create policy "snapshots_update" on storage.objects for update to authenticated
  using ( bucket_id='snapshots' and public.is_admin(split_part(storage.objects.name,'/',1)::uuid) );
drop policy if exists "snapshots_delete" on storage.objects;
create policy "snapshots_delete" on storage.objects for delete to authenticated
  using ( bucket_id='snapshots' and public.is_admin(split_part(storage.objects.name,'/',1)::uuid) );

-- ASSINATURA MUDOU (S7): parametro com default cria SOBRECARGA, nao substituicao — dai o drop.
-- O DEFAULT 'none' SERVE O CLIENTE VELHO, nao o novo. Cliente em cache nao tem a pergunta do t0,
-- e a UI dele mostra os paineis de IA: nascer 'all' ali pareceria app quebrado. O cliente novo
-- SEMPRE passa o valor escolhido — mesmo cuidado do p_mode, que quando faltava fazia projeto
-- individual nascer coletivo, calado.
drop function if exists public.create_project(text, text, text);
create or replace function public.create_project(p_name text, p_display text, p_mode text default 'collective', p_restrict_ai text default 'none')
returns public.projects language plpgsql security definer set search_path = public as $$
declare v_code text; v_proj public.projects;
begin
  v_code := upper(substr(replace(gen_random_uuid()::text,'-',''),1,10));
  insert into public.projects (name, code, mode, restrict_ai, created_by)
    values (coalesce(nullif(p_name,''),'Projeto'),
            v_code,
            case when p_mode in ('individual','collective') then p_mode else 'collective' end,
            case when p_restrict_ai in ('none','members','all') then p_restrict_ai else 'none' end,
            auth.uid())
    returning * into v_proj;
  insert into public.members (project_id, user_id, display_name, role)
    values (v_proj.id, auth.uid(), coalesce(nullif(p_display,''),'anonimo'), 'admin');
  return v_proj;
end; $$;

-- registro de tentativas de join com codigo invalido (throttle de enumeracao).
-- RLS ligada SEM policies: so as funcoes security definer escrevem/leem aqui.
create table if not exists public.join_attempts (
  user_id      uuid not null,
  attempted_at timestamptz not null default now()
);
create index if not exists join_attempts_user_idx on public.join_attempts (user_id, attempted_at);
alter table public.join_attempts enable row level security;
-- REVOGA o grant que o Supabase da por DEFAULT a toda tabela nova em public. A RLS ja nega
-- (esta ligada e sem policy nenhuma), entao isto e defesa em profundidade — e GRANT e RLS sao
-- camadas ORTOGONAIS, como o cabecalho do pgTAP 003 explica. Achado ao rodar a suite pela
-- primeira vez, em ago/2026: a assercao "join_attempts continua sem grant direto" era FALSA
-- no banco, e passava despercebida porque o arquivo nunca tinha chegado a executar.
revoke all on public.join_attempts from anon, authenticated;

-- ---------- CONVITES (papel fixado ANTES de entrar) ----------
-- Resolve "o admin quer travar o papel do convidado antes dele entrar" sem acrescentar
-- envio de e-mail pelo SERVIDOR: o convite e so um CODIGO — como o codigo generico do
-- projeto (linha acima, que ja funciona sem SMTP nenhum) — so que carrega um PAPEL, e
-- opcionalmente um E-MAIL, que trava quem pode resgatar. A entrega do codigo/link fica
-- por conta do admin (compartilha por fora do app; a UI oferece um mailto: que abre a
-- CAIXA DELE, nunca um envio pelo servidor — ver src/telas/hub-do-projeto.js).
create table if not exists public.project_invites (
  id           uuid primary key default gen_random_uuid(),
  project_id   uuid not null references public.projects(id) on delete cascade,
  code         text not null unique,
  role         text not null default 'member',   -- admin | member | viewer (mesma lista do set_member_role)
  email        text,                              -- null = convite generico (qualquer um com o codigo); preenchido = nominal
  created_by   uuid not null,
  created_at   timestamptz not null default now(),
  expires_at   timestamptz,
  max_uses     int not null default 1,
  use_count    int not null default 0,
  revoked_at   timestamptz
);
create index if not exists project_invites_project_idx on public.project_invites (project_id);
alter table public.project_invites enable row level security;
-- mesma defesa em profundidade do join_attempts, logo acima: RLS ligada SEM policy
-- nenhuma, e o grant que o Supabase da por padrao a toda tabela nova em public e revogado
-- explicitamente — so as RPCs security definer abaixo tocam esta tabela.
revoke all on public.project_invites from anon, authenticated;

-- ---------- WHO LEFT, AND HOW THEY COME BACK (Dec 2026) ----------
-- An invite kept from before, or the code of the project, let back in whoever had been removed, with the role
-- they used to have. The database now remembers the last way out of each account, and `admission_role` decides:
--   * REMOVED by someone else: neither the code of the project nor an invite made before the removal works for
--     that account, and the answer is the one of a wrong code. A NEW invite brings them back.
--   * LEFT by themselves: the code works, and never gives more than member nor more than what they had.
--   * an invite made before the way out never gives more than what they had when they left.
-- Another ACCOUNT of the same person is nobody the database knows: for that there is rotate_project_code.
-- Written by a trigger on `members`, so that no door escapes it. RLS on and no policy: only definer functions.
create table if not exists public.member_exits (
  project_id  uuid not null references public.projects(id) on delete cascade,
  user_id     uuid not null,
  last_role   text not null default 'viewer',
  removed     boolean not null default false,   -- the LAST way out: removed by someone else, or left
  left_at     timestamptz not null default now(),
  removed_at  timestamptz,                      -- the last REMOVAL, which outlives a later, voluntary way out
  primary key (project_id, user_id)
);
alter table public.member_exits enable row level security;
revoke all on public.member_exits from anon, authenticated;

create or replace function public.member_exits_note()
returns trigger language plpgsql security definer set search_path = public as $$
declare v_removed boolean := old.user_id is distinct from auth.uid();
begin
  if tg_op = 'UPDATE' and (old.role <> 'admin' or new.role = 'admin') then return new; end if;
  -- the invites an admin made are worth as long as they are one
  if old.role = 'admin' then
    update public.project_invites set revoked_at = now()
      where project_id = old.project_id and created_by = old.user_id and revoked_at is null;
  end if;
  if tg_op = 'UPDATE' then return new; end if;
  -- deleting the project takes its members in cascade, and there is nothing left to remember
  if exists (select 1 from public.projects p where p.id = old.project_id) then
    insert into public.member_exits as e (project_id, user_id, last_role, removed, left_at, removed_at)
      values (old.project_id, old.user_id, old.role, v_removed, clock_timestamp(), case when v_removed then clock_timestamp() end)
      on conflict (project_id, user_id) do update set last_role = excluded.last_role, removed = excluded.removed,
        left_at = excluded.left_at, removed_at = coalesce(excluded.removed_at, e.removed_at);
  end if;
  return old;
end; $$;
revoke execute on function public.member_exits_note() from public, anon, authenticated;
drop trigger if exists trg_member_exits_note on public.members;
create trigger trg_member_exits_note after delete or update of role on public.members
  for each row execute function public.member_exits_note();

-- Whoever was removed BEFORE this existed: the trail knows (`actor` null is an event that came in a file, from
-- another project). Only who is out today. A removal counts even when the person came back through the old door and
-- then left by themselves: removed_at outlives the voluntary way out, here as in the trigger.
insert into public.member_exits (project_id, user_id, last_role, removed, left_at, removed_at)
  select x.project_id, x.target_id, case when x.left_at = x.removed_at then 'viewer' else 'member' end,
         x.left_at = x.removed_at, x.left_at, x.removed_at from (
    select a.project_id, a.target_id, max(a.created_at) as left_at,
           max(a.created_at) filter (where a.detail->>'self' is distinct from 'true') as removed_at
      from public.activity a
      where a.op = 'member_removed' and a.target_id is not null and a.actor is not null
      group by a.project_id, a.target_id) x
  where x.removed_at is not null
    and not exists (select 1 from public.members m where m.project_id = x.project_id and m.user_id = x.target_id)
  on conflict (project_id, user_id) do nothing;

-- The invites of whoever is no longer an admin: the trigger revokes them from now on, and this does it for the past.
update public.project_invites i set revoked_at = now()
  where i.revoked_at is null
    and not exists (select 1 from public.members m
                     where m.project_id = i.project_id and m.user_id = i.created_by and m.role = 'admin');

-- The invites that never expired: the ones that make an ADMIN get 7 days. The others stay as they are, because
-- the teams have already sent those links around.
update public.project_invites set expires_at = now() + interval '7 days'
  where role = 'admin' and expires_at is null and revoked_at is null;

-- The role the calling account may come in with, or NULL when it may not. p_made: when the invite was made; null
-- for the code of the project.
create or replace function public.admission_role(p_project uuid, p_role text, p_made timestamptz)
returns text language plpgsql stable security definer set search_path = public as $$
declare v public.member_exits;
begin
  select * into v from public.member_exits where project_id = p_project and user_id = auth.uid();
  if not found then return p_role; end if;
  if p_made is null and v.removed then return null; end if;
  if p_made <= v.removed_at then return null; end if;
  if p_made > v.left_at then return p_role; end if;
  return case when 'viewer' in (p_role, v.last_role) then 'viewer'
              when 'member' in (p_role, v.last_role) then 'member' else p_role end;
end; $$;
revoke execute on function public.admission_role(uuid, text, timestamptz) from public, anon, authenticated;

-- THE CODE OF THE PROJECT LETS PEOPLE IN, and only the admin receives it: anyone else on the team, a viewer included,
-- could take it to a second account and come in as a member. What the others receive in its place is the ID of the
-- project, which join_project takes from whoever is already on the team and from nobody else: that is how the app, an
-- older one included, opens again a project it was already in. The column itself is closed in the GRANTS, at the end.
create or replace function public.without_join_code(p public.projects)
returns public.projects language plpgsql stable security definer set search_path = public as $$
begin
  if not public.is_admin(p.id) then p.code := p.id::text; end if;
  return p;
end; $$;
revoke execute on function public.without_join_code(public.projects) from public, anon, authenticated;

-- IMPORTANTE (contrato com o front): codigo inexistente agora retorna NULL em vez de
-- raise — um raise desfaria a transacao inteira e apagaria o registro da tentativa,
-- inutilizando o throttle. O SupabaseStore.joinProject checa o null e monta a mensagem.
create or replace function public.join_project(p_code text, p_display text)
returns public.projects language plpgsql security definer set search_path = public as $$
declare v_proj public.projects; v_recent int; v_inv public.project_invites; v_who text; v_role text; v_res uuid;
begin
  -- Without a session auth.uid() is NULL, and the two outcomes broke a not-null column on DIFFERENT
  -- tables (join_attempts for an unknown code, members for a valid one): the table named in the error
  -- answered "does this code exist?" to anyone holding the public key, and the throttle never
  -- recorded. Same class as SEG-1 (remove_member) and S02 (set_memory_active); one message for all.
  if auth.uid() is null then raise exception 'E preciso estar autenticado para entrar num projeto'; end if;
  v_who := coalesce(nullif(p_display,''),'anonimo');
  delete from public.join_attempts where attempted_at < now() - interval '1 day';
  select count(*) into v_recent from public.join_attempts
    where user_id = auth.uid() and attempted_at > now() - interval '1 hour';
  if v_recent >= 20 then
    raise exception 'Muitas tentativas com código inválido — aguarde e tente novamente mais tarde';
  end if;

  -- whoever is IN comes back by the id (see without_join_code)
  select p.* into v_proj from public.projects p join public.members m on m.project_id = p.id and m.user_id = auth.uid()
    where p.id::text = lower(trim(p_code));
  if v_proj.id is not null then
    update public.members set display_name = v_who where project_id = v_proj.id and user_id = auth.uid();
    if found then return public.without_join_code(v_proj); end if;
  end if;

  -- CONVITE tem PRECEDENCIA sobre o codigo generico do projeto: os codigos vivem em
  -- namespaces (tabelas) diferentes, entao testar os dois nao muda nada pra quem usa o
  -- codigo velho — so passa a reconhecer TAMBEM um codigo de convite.
  select * into v_inv from public.project_invites
    where code = upper(trim(p_code))
      and revoked_at is null
      and (expires_at is null or expires_at > now())
      and use_count < max_uses;
  if v_inv.id is not null then
    -- convite NOMINAL: so o e-mail declarado resgata. Quem tenta com outro e-mail recebe o
    -- MESMO contrato de "codigo invalido" do resto da funcao — nunca "existe um convite pra
    -- outro e-mail", que vazaria quem a pesquisa esta tentando recrutar.
    if v_inv.email is not null and lower(coalesce(auth.email(),'')) <> lower(v_inv.email) then
      insert into public.join_attempts (user_id) values (auth.uid());
      return null;
    end if;
    select * into v_proj from public.projects where id = v_inv.project_id;
    -- WHO IS ALREADY IN only has the name updated. An UPDATE, and not the old upsert: if a removal commits in
    -- between, no row answers and the account goes through the door like anyone else.
    update public.members set display_name = v_who where project_id = v_proj.id and user_id = auth.uid();
    if found then return public.without_join_code(v_proj); end if;
    v_role := public.admission_role(v_proj.id, v_inv.role, v_inv.created_at);
    if v_role is null then
      insert into public.join_attempts (user_id) values (auth.uid());
      return null;
    end if;
    /* S10: A RESERVA VEM ANTES DA ADMISSAO. A ordem era selecionar o convite com
       `use_count < max_uses`, INSERIR o membro e so entao incrementar: duas sessoes liam 0 ao
       mesmo tempo, o incremento serializava depois, e as DUAS ja tinham entrado -- convite de uso
       unico admitindo dois. O update condicional revalida revogacao, expiracao e quantidade na
       MESMA instrucao: o Postgres trava a linha e a segunda sessao reavalia o predicado sobre o
       valor ja incrementado. Sem linha reservada, o contrato e o de codigo invalido (NULL +
       tentativa registrada) -- nunca "este convite acabou", que confirmaria a quem tentou que ele
       existe.
       SO RESERVA QUANDO A PESSOA AINDA NAO E MEMBRO: este RPC roda a cada abertura do projeto,
       entao contar toda chamada queimaria o convite de quem apenas reabre o estudo. */
    update public.project_invites set use_count = use_count + 1
      where id = v_inv.id
        and revoked_at is null
        and (expires_at is null or expires_at > now())
        and use_count < max_uses
      returning id into v_res;
    if v_res is null then
      insert into public.join_attempts (user_id) values (auth.uid());
      return null;
    end if;
    insert into public.members (project_id, user_id, display_name, role)
      values (v_proj.id, auth.uid(), v_who, v_role)
      on conflict (project_id, user_id) do update set display_name = excluded.display_name;
    -- TRILHA (S4): so quando a linha de members NASCE — este RPC roda a cada abertura do projeto
    perform public.log_activity(v_proj.id, 'member_joined', 'member', auth.uid(), v_who, null, jsonb_build_object('who', v_who, 'role', v_role));
    return public.without_join_code(v_proj);
  end if;

  select * into v_proj from public.projects where code = upper(trim(p_code));
  if v_proj.id is null then
    insert into public.join_attempts (user_id) values (auth.uid());
    return null;
  end if;
  update public.members set display_name = v_who where project_id = v_proj.id and user_id = auth.uid();
  if found then return public.without_join_code(v_proj); end if;
  v_role := public.admission_role(v_proj.id, 'member', null);
  if v_role is null then
    insert into public.join_attempts (user_id) values (auth.uid());
    return null;
  end if;
  insert into public.members (project_id, user_id, display_name, role)
    values (v_proj.id, auth.uid(), v_who, v_role)
    on conflict (project_id, user_id) do update set display_name = excluded.display_name;
  perform public.log_activity(v_proj.id, 'member_joined', 'member', auth.uid(), v_who, null, jsonb_build_object('who', v_who, 'role', v_role));
  return public.without_join_code(v_proj);
end; $$;

create or replace function public.create_invite(p_project uuid, p_role text, p_email text default null, p_max_uses int default 1, p_expires_hours int default null)
returns public.project_invites language plpgsql security definer set search_path = public as $$
declare v_code text; v_inv public.project_invites;
begin
  -- the row is LOCKED: a removal happening at the same time either waits, and then revokes this invite too, or has
  -- already happened, and there is no row
  perform 1 from public.members where project_id = p_project and user_id = auth.uid() and role = 'admin' for share;
  if not found then raise exception 'Apenas administradores podem criar convites'; end if;
  if p_role not in ('admin','member','viewer') then raise exception 'Papel inválido'; end if;
  v_code := upper(substr(replace(gen_random_uuid()::text,'-',''),1,10));
  -- EVERY INVITE EXPIRES: 7 days when it makes an admin, 30 for the others, unless the caller says otherwise.
  -- created_at from the clock: admission_role compares it with the moment of a removal.
  insert into public.project_invites (project_id, code, role, email, created_by, created_at, max_uses, expires_at)
    values (p_project, v_code, p_role, nullif(trim(coalesce(p_email,'')),''), auth.uid(), clock_timestamp(),
            greatest(coalesce(p_max_uses,1),1),
            now() + make_interval(hours => coalesce(p_expires_hours, case when p_role = 'admin' then 168 else 720 end)))
    returning * into v_inv;
  return v_inv;
end; $$;

-- so lista pra quem e admin do projeto — nao raise (leitura vazia pra quem nao pode ver
-- e mais barato que exception, e a UI so chama isto com o botao ja escondido de non-admin).
create or replace function public.list_invites(p_project uuid)
returns setof public.project_invites language sql security definer stable set search_path = public as $$
  select * from public.project_invites
    where project_id = p_project and public.is_admin(p_project)
    order by created_at desc;
$$;

create or replace function public.revoke_invite(p_invite uuid)
returns void language plpgsql security definer set search_path = public as $$
declare v_pid uuid;
begin
  select project_id into v_pid from public.project_invites where id = p_invite;
  if v_pid is null or not public.is_admin(v_pid) then
    raise exception 'Apenas administradores podem revogar convites';
  end if;
  update public.project_invites set revoked_at = now() where id = p_invite;
end; $$;

-- A NEW CODE for the project: the old one stops opening the door. Whoever is in stays in (the app finds the
-- project by its id). It is what keeps out someone who was removed and comes back with another account.
create or replace function public.rotate_project_code(p_project uuid)
returns text language plpgsql security definer set search_path = public as $$
declare v_code text;
begin
  if not public.is_admin(p_project) then raise exception 'Apenas administradores podem trocar o código do projeto'; end if;
  v_code := upper(substr(replace(gen_random_uuid()::text,'-',''),1,10));
  update public.projects set code = v_code where id = p_project;
  -- the code itself never goes to the trail, which every member reads and which travels in the file
  perform public.log_activity(p_project, 'join_code_changed', 'project', p_project, null, null, '{}'::jsonb);
  return v_code;
end; $$;
revoke execute on function public.rotate_project_code(uuid) from public, anon;
grant execute on function public.rotate_project_code(uuid) to authenticated;

-- Under blind coding or restrictive assignment the totals go only to the admin: the count of everybody's work is
-- the work of the others too. Null, and the list shows no number.
drop function if exists public.my_projects();
create or replace function public.my_projects()
returns table (id uuid, name text, code text, mode text, role text,
               created_at timestamptz, n_documents bigint, n_codings bigint,
               blind boolean, restrict_docs boolean,
               restrict_ai text, ai_ever_enabled boolean)
language sql security definer stable set search_path = public as $$
  select p.id, p.name, case when m.role = 'admin' then p.code else p.id::text end, p.mode, m.role, p.created_at,
    case when m.role = 'admin' or not (p.blind or p.restrict_docs)
      then (select count(*) from public.documents d where d.project_id = p.id) end,
    case when m.role = 'admin' or not (p.blind or p.restrict_docs)
      then (select count(*) from public.codings  c where c.project_id = p.id) end,
    p.blind, p.restrict_docs, p.restrict_ai, p.ai_ever_enabled
  from public.projects p join public.members m on m.project_id = p.id and m.user_id = auth.uid()
  order by p.created_at desc;
$$;

create or replace function public.set_member_role(p_project uuid, p_user uuid, p_role text)
returns void language plpgsql security definer set search_path = public as $$
declare v_old text; v_who text;
begin
  if not public.is_admin(p_project) then raise exception 'Apenas administradores podem alterar papéis'; end if;
  -- Bloqueia os administradores em ordem estável. Depois de esperar, revalida o papel e
  -- conta de novo, já com as alterações da outra transação visíveis.
  perform m.id from public.members m where m.project_id = p_project and m.role = 'admin'
    order by m.user_id for update;
  if not public.is_admin(p_project) then raise exception 'Apenas administradores podem alterar papéis'; end if;
  if p_role not in ('admin','member','viewer') then raise exception 'Papel inválido'; end if;
  -- a guarda do ULTIMO ADMIN olha "deixa de ser admin", nao "vira member": presa ao literal
  -- 'member' ela deixaria promover o unico admin a viewer, e o projeto ficaria sem ninguem.
  if p_role <> 'admin'
     and exists (select 1 from public.members where project_id = p_project and user_id = p_user and role = 'admin')
     and (select count(*) from public.members where project_id = p_project and role = 'admin') <= 1
  then raise exception 'O projeto precisa de ao menos um administrador'; end if;
  select role, display_name into v_old, v_who from public.members where project_id = p_project and user_id = p_user;
  update public.members set role = p_role where project_id = p_project and user_id = p_user;
  -- TRILHA (S4): na mesma transacao, so quando mudou
  if v_old is not null and v_old is distinct from p_role then
    perform public.log_activity(p_project, 'role_changed', 'member', p_user, v_who, null, jsonb_build_object('who', v_who, 'from', v_old, 'to', p_role));
  end if;
end; $$;

create or replace function public.remove_member(p_project uuid, p_user uuid)
returns void language plpgsql security definer set search_path = public as $$
declare v_who text;
begin
  -- SEG-1: sem sessao, auth.uid() e NULL, `p_user <> NULL` da UNKNOWN, o `if` nao dispara
  -- e o delete definer-rights acontecia. Duas defesas: recusar a chamada sem sessao, e
  -- `is distinct from`, que devolve booleano em vez de UNKNOWN. O grant a anon tambem foi
  -- revogado (e `from public` junto -- ver a nota do revoke, abaixo).
  -- ⚠️ NAO E A UNICA DA FAMILIA, ao contrario do que o item SEG-1 do to-do afirmava: a
  -- auditoria de 06/set achou a SEGUNDA, o `set_memory_active`, onde o NULL vem do
  -- `role_can` e nao de uma comparacao (S02, corrigido junto). As duas sao a mesma coisa --
  -- logica de TRES VALORES dentro de uma guarda de autorizacao, num definer aberto a anon.
  -- Ao escrever guarda nova: `if not <fn>` so e seguro se <fn> for TOTAL.
  if auth.uid() is null then
    raise exception 'E preciso estar autenticado para remover um membro';
  end if;
  if p_user is distinct from auth.uid() and not public.is_admin(p_project) then
    raise exception 'Apenas administradores podem remover outros membros';
  end if;
  if not public.is_member(p_project) then return; end if;
  -- Bloqueia os administradores em ordem estável. Depois de esperar, revalida o papel e
  -- conta de novo, já com as alterações da outra transação visíveis.
  perform m.id from public.members m where m.project_id = p_project and m.role = 'admin'
    order by m.user_id for update;
  if p_user is distinct from auth.uid() and not public.is_admin(p_project) then
    raise exception 'Apenas administradores podem remover outros membros';
  end if;
  if exists (select 1 from public.members where project_id = p_project and user_id = p_user and role = 'admin')
     and (select count(*) from public.members where project_id = p_project and role = 'admin') <= 1 then
    raise exception 'O projeto precisa de ao menos um administrador';
  end if;
  -- TRILHA (S4): antes do delete, porque o display_name mora na linha que vai sumir
  select display_name into v_who from public.members where project_id = p_project and user_id = p_user;
  if v_who is not null then
    perform public.log_activity(p_project, 'member_removed', 'member', p_user, v_who, null, jsonb_build_object('who', v_who, 'self', p_user = auth.uid()));
  end if;
  delete from public.members where project_id = p_project and user_id = p_user;
end; $$;

create or replace function public.rename_project(p_project uuid, p_name text)
returns void language plpgsql security definer set search_path = public as $$
declare v_old text;
begin
  if not public.is_admin(p_project) then raise exception 'Apenas administradores podem renomear o projeto'; end if;
  select name into v_old from public.projects where id = p_project;
  update public.projects set name = coalesce(nullif(p_name,''), name) where id = p_project;
  -- TRILHA (S4): na mesma transacao, so quando o nome de fato mudou
  if nullif(p_name,'') is not null and p_name is distinct from v_old then
    perform public.log_activity(p_project, 'project_renamed', 'project', p_project, p_name, null, jsonb_build_object('from', v_old, 'to', p_name));
  end if;
end; $$;

create or replace function public.delete_project(p_project uuid)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin(p_project) then raise exception 'Apenas administradores podem excluir o projeto'; end if;
  delete from public.projects where id = p_project;
end; $$;

-- alterar o tipo do projeto (admin). Coletivo -> Individual colapsa tudo num único
-- codificador (camada final) e mantém só o gabarito das categorias.
create or replace function public.set_project_mode(p_project uuid, p_mode text, p_author text default 'pesquisador')
returns void language plpgsql security definer set search_path = public as $$
declare v_old text;
begin
  if not public.is_admin(p_project) then raise exception 'Apenas administradores podem alterar o tipo do projeto'; end if;
  if p_mode not in ('individual','collective') then raise exception 'Tipo inválido'; end if;
  select mode into v_old from public.projects where id = p_project;
  if p_mode = 'individual' then
    delete from public.codings c using public.codings keep
      where c.project_id = p_project and keep.project_id = p_project
        and c.document_id = keep.document_id and c.code_id = keep.code_id
        and c.span_start = keep.span_start and c.span_end = keep.span_end
        and c.ctid > keep.ctid;
    update public.codings set layer = 'final', created_by = auth.uid(), author_name = p_author
      where project_id = p_project;
    delete from public.doc_values where project_id = p_project and layer = 'individual';
    delete from public.doc_values d using public.doc_values keep
      where d.project_id = p_project and keep.project_id = p_project
        and d.layer = 'final' and keep.layer = 'final'
        and d.document_id = keep.document_id and d.category_id = keep.category_id
        and d.ctid > keep.ctid;
    update public.doc_values set set_by = auth.uid(), author_name = p_author
      where project_id = p_project and layer = 'final';
  end if;
  update public.projects set mode = p_mode where id = p_project;
  -- TRILHA (S4): na mesma transacao da conversao (que e destrutiva no sentido coletivo -> individual)
  if v_old is distinct from p_mode then
    perform public.log_activity(p_project, 'mode_changed', 'project', p_project, null, null, jsonb_build_object('from', v_old, 'to', p_mode));
  end if;
end; $$;

-- ligar/desligar distribuicao restritiva e cego (admin). Precisa de RPC porque projects
-- nao tem policy de UPDATE nenhuma -- so o select.
-- ASSINATURA MUDOU (S7) — drop antes, senao ficam DUAS funcoes e o PostgREST pode resolver a
-- ambiguidade para a errada. O grant tambem e por assinatura, e o drop leva o antigo junto.
drop function if exists public.set_project_flags(uuid,boolean,boolean);
-- ASSINATURA MUDOU DE NOVO (espelhar base, set/2026): + p_snapshots_auto. Cliente velho chama com os
-- quatro nomes e o quinto cai no default (null = nao mexe), entao nada quebra em cache.
drop function if exists public.set_project_flags(uuid,boolean,boolean,text);
-- ASSINATURA MUDOU DE NOVO (trava do verbete, set/2026): + p_restrict_code_memos. Cliente velho
-- chama com os cinco nomes e o sexto cai no default (null = nao mexe).
drop function if exists public.set_project_flags(uuid,boolean,boolean,text,boolean);
-- ASSINATURA MUDOU DE NOVO (gabarito de categoria sob cego, set/2026): + p_cats_are_metadata. Cliente
-- velho chama com os seis nomes e o setimo cai no default (null = nao mexe).
drop function if exists public.set_project_flags(uuid,boolean,boolean,text,boolean,boolean);
create or replace function public.set_project_flags(p_project uuid, p_blind boolean default null, p_restrict boolean default null, p_restrict_ai text default null, p_snapshots_auto boolean default null, p_restrict_code_memos boolean default null, p_cats_are_metadata boolean default null)
returns public.projects language plpgsql security definer set search_path = public as $$
declare v_proj public.projects; v_old public.projects; v_detail jsonb := '{}'::jsonb;
begin
  if not public.is_admin(p_project) then
    raise exception 'Apenas administradores alteram a distribuicao, o modo cego e o acesso a IA';
  end if;
  select * into v_old from public.projects where id = p_project;
  update public.projects
     set blind         = coalesce(p_blind, blind),
         restrict_docs = coalesce(p_restrict, restrict_docs),
         -- null = nao mexe; valor fora da lista tambem nao (o check ja barraria, mas aqui a
         -- chamada parcial de blind/restrict nao pode falhar por causa de um terceiro campo)
         restrict_ai   = case when p_restrict_ai in ('none','members','all') then p_restrict_ai
                              else restrict_ai end,
         snapshots_auto = coalesce(p_snapshots_auto, snapshots_auto),
         restrict_code_memos = coalesce(p_restrict_code_memos, restrict_code_memos),
         cats_are_metadata = coalesce(p_cats_are_metadata, cats_are_metadata)
   where id = p_project
   returning * into v_proj;
  -- TRILHA (S4): so as chaves que MUDARAM, cada uma com de/para (aviso que nao corresponde a
  -- mudanca ensina a ignorar aviso — o mesmo criterio do resumo do import)
  if v_proj.blind is distinct from v_old.blind then
    v_detail := v_detail || jsonb_build_object('blind', jsonb_build_object('from', v_old.blind, 'to', v_proj.blind));
  end if;
  if v_proj.restrict_docs is distinct from v_old.restrict_docs then
    v_detail := v_detail || jsonb_build_object('restrict_docs', jsonb_build_object('from', v_old.restrict_docs, 'to', v_proj.restrict_docs));
  end if;
  if v_proj.restrict_ai is distinct from v_old.restrict_ai then
    v_detail := v_detail || jsonb_build_object('restrict_ai', jsonb_build_object('from', v_old.restrict_ai, 'to', v_proj.restrict_ai));
  end if;
  if v_proj.snapshots_auto is distinct from v_old.snapshots_auto then
    v_detail := v_detail || jsonb_build_object('snapshots_auto', jsonb_build_object('from', v_old.snapshots_auto, 'to', v_proj.snapshots_auto));
  end if;
  if v_proj.restrict_code_memos is distinct from v_old.restrict_code_memos then
    v_detail := v_detail || jsonb_build_object('restrict_code_memos', jsonb_build_object('from', v_old.restrict_code_memos, 'to', v_proj.restrict_code_memos));
  end if;
  if v_proj.cats_are_metadata is distinct from v_old.cats_are_metadata then
    v_detail := v_detail || jsonb_build_object('cats_are_metadata', jsonb_build_object('from', v_old.cats_are_metadata, 'to', v_proj.cats_are_metadata));
  end if;
  if v_detail <> '{}'::jsonb then
    perform public.log_activity(p_project, 'flags_changed', 'project', p_project, null, null, v_detail);
  end if;
  return v_proj;
end; $$;

grant execute on function public.create_project(text, text, text, text) to anon, authenticated;
grant execute on function public.join_project(text, text)         to anon, authenticated;
grant execute on function public.my_projects()                    to anon, authenticated;
grant execute on function public.is_admin(uuid)                   to anon, authenticated;
grant execute on function public.set_member_role(uuid,uuid,text)  to anon, authenticated;
-- SEG-1: `revoke from anon` NAO BASTA, e a sonda pegou isto na propria correcao --
-- CREATE FUNCTION concede EXECUTE a PUBLIC por padrao, e e de PUBLIC que o anon herda
-- (medido: depois de revogar so de anon, has_function_privilege('anon', ...) continuava
-- true). E o mesmo cuidado que as funcoes de trigger daqui ja tomam, com as tres
-- palavras: `from public, anon, authenticated`. Vale para qualquer RPC que um dia
-- precise sair do alcance de quem nao tem sessao.
revoke execute on function public.remove_member(uuid,uuid) from public, anon;
grant  execute on function public.remove_member(uuid,uuid) to authenticated;
grant execute on function public.rename_project(uuid,text)        to anon, authenticated;
grant execute on function public.delete_project(uuid)             to anon, authenticated;
grant execute on function public.set_project_mode(uuid,text,text) to anon, authenticated;
grant execute on function public.set_project_flags(uuid,boolean,boolean,text,boolean,boolean,boolean) to anon, authenticated;

-- REGRAS DE ACESSO POR PAPEL: valida (so member/viewer, so as seis capacidades, so booleanos),
-- grava o jsonb inteiro (substitui, nao mescla — o cliente manda a matriz completa) e leva a
-- trilha como flags_changed com role_caps {from,to}. E RPC porque projects nao tem policy de UPDATE.
create or replace function public.set_role_caps(p_project uuid, p_caps jsonb)
returns public.projects language plpgsql security definer set search_path = public as $$
declare v_old jsonb; v_proj public.projects; v_role text; v_cap text; v_val jsonb; v_roleobj jsonb; v_clean jsonb := '{}'::jsonb;
begin
  if not public.is_admin(p_project) then raise exception 'Apenas administradores alteram as regras de acesso'; end if;
  if p_caps is null or jsonb_typeof(p_caps) <> 'object' then raise exception 'regras de acesso invalidas'; end if;
  for v_role, v_roleobj in select * from jsonb_each(p_caps) loop
    if v_role not in ('member','viewer') then raise exception 'papel desconhecido nas regras de acesso: %', v_role; end if;
    if jsonb_typeof(v_roleobj) <> 'object' then raise exception 'regras de acesso invalidas para %', v_role; end if;
    for v_cap, v_val in select * from jsonb_each(v_roleobj) loop
      if v_cap not in ('comment','code','add_docs','edit_codes','edit_code_memos','use_ai') then raise exception 'capacidade desconhecida: %', v_cap; end if;
      if jsonb_typeof(v_val) <> 'boolean' then raise exception 'valor invalido para %', v_cap; end if;
    end loop;
    v_clean := v_clean || jsonb_build_object(v_role, v_roleobj);
  end loop;
  select role_caps into v_old from public.projects where id = p_project;
  update public.projects set role_caps = v_clean where id = p_project returning * into v_proj;
  if v_proj.role_caps is distinct from v_old then
    perform public.log_activity(p_project, 'flags_changed', 'project', p_project, null, null,
      jsonb_build_object('role_caps', jsonb_build_object('from', v_old, 'to', v_proj.role_caps)));
  end if;
  return v_proj;
end; $$;
grant execute on function public.set_role_caps(uuid, jsonb) to anon, authenticated;
grant execute on function public.create_invite(uuid,text,text,int,int) to anon, authenticated;
grant execute on function public.list_invites(uuid)                   to anon, authenticated;
grant execute on function public.revoke_invite(uuid)                  to anon, authenticated;
-- (issue #7) Os GRANTs de tabela ficam no FIM do arquivo, depois de TODAS as tabelas —
-- ver o bloco "GRANTS de tabela" no final.

-- ---------- RLS ----------
alter table public.projects   enable row level security;
alter table public.members    enable row level security;
alter table public.documents  enable row level security;
alter table public.categories enable row level security;
alter table public.doc_values enable row level security;
alter table public.codes      enable row level security;
alter table public.codings    enable row level security;
alter table public.assignments enable row level security;

drop policy if exists projects_select on public.projects;
create policy projects_select on public.projects for select using (public.is_member(id));

drop policy if exists members_select on public.members;
create policy members_select on public.members for select using (public.is_member(project_id));

-- documents: membro cria/le/renomeia; alterar o TEXTO e excluir sao admin. UPDATE fica
-- aberto (pro rename via Memos), mas o trigger documents_guard barra a troca de CONTEUDO
-- por nao-admin (editar o texto desloca os grifos de todos os codificadores — mesma regra
-- do gate canEditText). DELETE cascateia codings -> admin. (Antes: for all a qualquer membro.)
drop policy if exists documents_all    on public.documents;
drop policy if exists documents_select on public.documents;
drop policy if exists documents_insert on public.documents;
drop policy if exists documents_update on public.documents;
drop policy if exists documents_delete on public.documents;
create policy documents_select on public.documents for select
  using (public.is_member(project_id) and public.can_see_doc(project_id, id));
-- Com restrict_docs LIGADO, criar documento passa a ser ADMIN. Motivo (descoberto em teste):
-- addDocument faz INSERT ... RETURNING, e o Postgres aplica a policy de SELECT a linha
-- retornada. Documento nasce SEM atribuicao -> o proprio criador nao-admin nao passaria no
-- can_see_doc e o insert falharia ("new row violates row-level security policy"); e, se
-- passasse, o documento sumiria da tela dele no ato. Nao da pra consertar por trigger:
-- AFTER INSERT roda DEPOIS da projecao do RETURNING e BEFORE INSERT violaria a FK.
-- Sob distribuicao restritiva o corpus e do admin -- que e o fluxo que a restricao sustenta.
-- Projeto SEM restricao segue igual: qualquer membro adiciona documento.
create policy documents_insert on public.documents for insert with check (
  public.role_can(project_id, 'add_docs')
  and (public.is_admin(project_id)
       or not coalesce((select pr.restrict_docs from public.projects pr where pr.id = project_id), false))
);
create policy documents_update on public.documents for update
  using (public.role_can(project_id, 'add_docs') and public.can_see_doc(project_id, id))
  with check (public.role_can(project_id, 'add_docs') and public.can_see_doc(project_id, id));
create policy documents_delete on public.documents for delete using (public.is_admin(project_id));

create or replace function public.documents_guard()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if TG_OP = 'UPDATE' and new.content is distinct from old.content
     and not public.is_admin(new.project_id) then
    raise exception 'Apenas administradores podem alterar o texto de um documento compartilhado';
  end if;
  return new;
end; $$;
revoke execute on function public.documents_guard() from public, anon, authenticated;
drop trigger if exists trg_documents_guard on public.documents;
create trigger trg_documents_guard before update on public.documents
  for each row execute function public.documents_guard();

-- content_updated_at is set HERE, never by the client (see the column, next to has_pdf).
-- clock_timestamp() and not now(): now() is the start of the TRANSACTION, so an insert and a later
-- update of the same text inside one transaction (a restore, a test) would share the stamp and the
-- change would not show. Clients compare stamps by equality, so any distinct value is enough.
create or replace function public.documents_content_stamp()
returns trigger language plpgsql set search_path = public as $$
begin
  if TG_OP = 'INSERT' or new.content is distinct from old.content then
    new.content_updated_at := clock_timestamp();
  else
    new.content_updated_at := old.content_updated_at;
  end if;
  return new;
end; $$;
revoke execute on function public.documents_content_stamp() from public, anon, authenticated;
drop trigger if exists trg_documents_content_stamp on public.documents;
create trigger trg_documents_content_stamp before insert or update on public.documents
  for each row execute function public.documents_content_stamp();

-- codes: membro cria/edita (codificacao aberta renomeia/recolore o tempo todo); EXCLUIR e
-- admin (delete cascateia codings de todos). is_redaction protegido no trigger codes_color_guard.
drop policy if exists codes_all    on public.codes;
drop policy if exists codes_select on public.codes;
drop policy if exists codes_insert on public.codes;
drop policy if exists codes_update on public.codes;
drop policy if exists codes_delete on public.codes;
create policy codes_select on public.codes for select using (public.is_member(project_id));
create policy codes_insert on public.codes for insert with check (public.role_can(project_id, 'edit_codes'));
create policy codes_update on public.codes for update
  using (public.role_can(project_id, 'edit_codes')) with check (public.role_can(project_id, 'edit_codes'));
create policy codes_delete on public.codes for delete using (public.is_admin(project_id));

-- codings: o servidor passa a ser a autoridade (antes uma unica policy for all deixava
-- qualquer membro forjar created_by, apagar codificacao alheia e escrever no gabarito).
--   - insert: cada um grava so como si mesmo (created_by = auth.uid()); admin pode inserir
--     com qualquer created_by (necessario pro import e pro merge de codigos, que recriam
--     codificacoes preservando o autor). Import e merge sao, portanto, admin em coletivo.
--   - camada 'final' (gabarito da Reconciliacao): so admin (removida a excecao created_by
--     null antiga, que deixava um membro forjar o gabarito por chamada direta).
--   - update/delete: dono da linha ou admin.
drop policy if exists codings_all    on public.codings;
drop policy if exists codings_select on public.codings;
drop policy if exists codings_insert on public.codings;
drop policy if exists codings_update on public.codings;
drop policy if exists codings_delete on public.codings;
-- DISTRIBUICAO/CEGO: esconder so o DOCUMENTO nao bastaria -- codings.quote carrega o TEXTO
-- do trecho, entao sem can_see_doc aqui o membro puxaria os trechos de um documento que nao
-- e dele direto pela API, sem nunca abrir o documento. A restricao vale tambem na ESCRITA
-- (nao adianta impedir de ler e deixar codificar).
/* P01 (2a metade) — O CUSTO DA RLS E CHAMADA DE FUNCAO, NAO ACESSO A DADO, e por isso a
   leitura por projeto passa por UM helper em vez de tres.
   MEDIDO no ai-lab, projeto real de 4.971 codificacoes, em transacao revertida: sem RLS 0,7 ms;
   com RLS e sem flags 221 ms; so cego 830; so distribuicao 828; cego+distribuicao 1.390 -- e,
   a linha que entrega o diagnostico, cego+distribuicao COMO ADMIN 1.394. Se o custo fosse a
   consulta a `assignments`, o admin (que curto-circuita antes dela) sairia barato; ele nao sai.
   O custo e a INVOCACAO por linha de funcao `security definer`, que o Postgres NAO INLINEIA --
   a policy chamava tres, e duas delas chamam `is_admin` por dentro: ate cinco por linha.
   Reduzindo a UMA: 1.423 -> 141 ms, 10x.
   MEDIDO O QUE NAO ADIANTOU, para ninguem refazer: `(select auth.uid())` dentro dos helpers (o
   truque de InitPlan da doc do Supabase) rendeu ~5%; indice composto (project_id, document_id)
   nao mudou nada. O gargalo nao e onde parece.
   EQUIVALENCIA PROVADA, nao argumentada: as duas formas rodaram lado a lado contando linhas --
   `codings` em 12 combinacoes (4 pares de flags x admin/membro/nao-membro) e `doc_values` em 24
   (mais o `cats_are_metadata` e o gabarito com `set_by` NULO), ZERO divergencia, com o recorte
   mudando como deve. A algebra e a fatoracao do `admin` para fora da conjuncao:
     is_member ∧ (¬restrict ∨ admin ∨ atribuido) ∧ (¬blind ∨ admin ∨ meu)
     ≡ is_member ∧ ( admin ∨ ((¬restrict ∨ atribuido) ∧ (¬blind ∨ meu)) )
   OS HELPERS ANTIGOS FICAM: `is_member`/`can_see_doc`/`can_see_authored`/`can_see_value` seguem
   servindo `memo_visible`, `activity_select`, `documents_*` e o bucket `pdfs`. So estas DUAS
   policies mudam -- as unicas em que a mesma expressao roda dezenas de milhares de vezes. */
/* REDACTION UNDER BLIND CODING (out/2026). The mask of every output (AI prompt, ATI, W3C, MCP) is
   built from the redaction rows of `codings`, and the blind clause hid them like any colleague's
   work: the member's client had no span to mask, and the text went out raw. No anchor check could
   fire, because there was no row to check. So whoever reads the document reads its redaction rows,
   under blind too: marking what must not leave the project is not an analytic judgement, and the
   blind design has nothing to protect there. What stays hidden: the analytic codings of others and
   the notes (memo_visible still goes through can_see_authored, so a note ON a redacted span too).
   Seeing a row gives no right over it (the write policies were not touched).
   One function, on purpose (the cost of RLS is the call, see above): the extra lookup runs only for
   a row that is not the reader's, under blind.
   Discarded: an RPC that hands out only the spans. It would hide who marked them, at the price of a
   second source of rows in every output; this way the mask works by construction, in every output
   that exists and in the next one.
   can_read_coding is the same rule with no exception (p_code null), for the disagreements policy. */
-- A subcode of a redaction family IS redaction even without the mark (a file from outside, an older app): the outputs
-- mask it by the family (redactionSubtreeIds), so its rows have to arrive. The 64 stops a cycle. A loop, and not a
-- recursive query: over 15 thousand codings it costs 0.45 s instead of 0.77 s (0.36 s looking only at the code itself).
create or replace function public.is_redaction_code(p_project uuid, p_code uuid)
returns boolean language plpgsql security definer stable set search_path = public as $$
declare v_code uuid := p_code; v_red boolean;
begin
  for i in 1..64 loop
    exit when v_code is null;
    select k.is_redaction, k.parent_id into v_red, v_code from public.codes k where k.id = v_code and k.project_id = p_project;
    if v_red then return true; end if;
  end loop;
  return false;
end; $$;
-- read only from inside can_read_coding_span: called by hand it would tell anyone which code is redaction
revoke execute on function public.is_redaction_code(uuid,uuid) from public, anon, authenticated;
create or replace function public.can_read_coding_span(p_project uuid, p_doc uuid, p_owner uuid, p_code uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select exists (
    select 1 from public.members m join public.projects pr on pr.id = m.project_id
    where m.project_id = p_project and m.user_id = auth.uid()
      and (m.role = 'admin'
           or ((not coalesce(pr.restrict_docs,false)
                or exists (select 1 from public.assignments a
                            where a.project_id = p_project and a.document_id = p_doc
                              and a.user_id = auth.uid()))
               and (not coalesce(pr.blind,false) or p_owner = auth.uid()
                    or public.is_redaction_code(p_project, p_code))))
  );
$$;
create or replace function public.can_read_coding(p_project uuid, p_doc uuid, p_owner uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select public.can_read_coding_span(p_project, p_doc, p_owner, null);
$$;
-- a diferenca para a de cima e o `cats_are_metadata`, a excecao declarada do projeto: o gabarito
-- de CATEGORIA pode ficar visivel sob cego quando as categorias sao configuracao do estudo, e nao
-- juizo de ninguem. Ela NAO existe do lado das codificacoes, de proposito.
create or replace function public.can_read_doc_value(p_project uuid, p_doc uuid, p_set_by uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select exists (
    select 1 from public.members m join public.projects pr on pr.id = m.project_id
    where m.project_id = p_project and m.user_id = auth.uid()
      and (m.role = 'admin'
           or ((not coalesce(pr.restrict_docs,false)
                or exists (select 1 from public.assignments a
                            where a.project_id = p_project and a.document_id = p_doc
                              and a.user_id = auth.uid()))
               and (not coalesce(pr.blind,false) or p_set_by = auth.uid()
                    or coalesce(pr.cats_are_metadata,false))))
  );
$$;
create policy codings_select on public.codings for select using (
  public.can_read_coding_span(project_id, document_id, created_by, code_id)
);
create policy codings_insert on public.codings for insert with check (
  public.role_can(project_id, 'code')
  and public.can_see_doc(project_id, document_id)
  and (created_by = auth.uid() or public.is_admin(project_id))
  and (layer <> 'final' or public.is_admin(project_id))
);
-- SEG-3: o insert ja exigia admin para layer='final', o update NAO checava camada nenhuma --
-- entao o membro escrevia no gabarito em dois passos (insert individual, update para final),
-- que e exatamente o que a Reconciliacao existe para impedir. USING olha o OLD (mexer numa
-- linha final que ja existe) e WITH CHECK olha o NEW (promover a propria); as duas pontas
-- precisam da condicao. O delete leva a mesma: com created_by de membro numa linha 'final'
-- (possivel via import feito por admin), ele apagaria o gabarito sem ser admin.
create policy codings_update on public.codings for update
  using (public.role_can(project_id, 'code') and public.can_see_doc(project_id, document_id)
         and (created_by = auth.uid() or public.is_admin(project_id))
         and (layer <> 'final' or public.is_admin(project_id)))
  with check (public.role_can(project_id, 'code') and public.can_see_doc(project_id, document_id)
         and (created_by = auth.uid() or public.is_admin(project_id))
         and (layer <> 'final' or public.is_admin(project_id)));
create policy codings_delete on public.codings for delete
  using (public.role_can(project_id, 'code') and public.can_see_doc(project_id, document_id)
         and (created_by = auth.uid() or public.is_admin(project_id))
         and (layer <> 'final' or public.is_admin(project_id)));

-- categorias: membros leem; apenas admins escrevem
drop policy if exists categories_all    on public.categories;
drop policy if exists categories_select on public.categories;
-- WRITE POLICIES ARE PER COMMAND, NEVER `for all` (dec/2026). A permissive `for all` policy also
-- applies to SELECT, and Postgres ORs every permissive SELECT policy, so each write policy's USING ran
-- on every row READ: a few more security definer calls per row on top of the one call of the select
-- policy (the 10x of sep/2026 never reached doc_values or memos, and on doc_values the write policies
-- even come first, by name). Nothing changes in what anyone may do: every USING below was already
-- contained in the table's select policy (no row was visible through a write policy that the select
-- policy hid), so SELECT returns the same rows, and INSERT, UPDATE and DELETE keep their exact
-- predicates. pgTAP 002 asserts that no `for all` policy is left.
drop policy if exists categories_write  on public.categories;
drop policy if exists categories_insert on public.categories;
drop policy if exists categories_update on public.categories;
drop policy if exists categories_delete on public.categories;
create policy categories_select on public.categories for select using (public.is_member(project_id));
create policy categories_insert on public.categories for insert with check (public.is_admin(project_id));
create policy categories_update on public.categories for update
  using (public.is_admin(project_id)) with check (public.is_admin(project_id));
create policy categories_delete on public.categories for delete using (public.is_admin(project_id));

-- valores de categoria: membros leem; cada um escreve o seu; admin escreve o gabarito;
-- linhas importadas (set_by null) sao tratadas como um "pesquisador" separado, igual created_by
-- null em codings — o autor de fato fica em author_name, nao em set_by.
drop policy if exists doc_values_all      on public.doc_values;
drop policy if exists doc_values_select   on public.doc_values;
drop policy if exists doc_values_own      on public.doc_values;
drop policy if exists doc_values_final    on public.doc_values;
drop policy if exists doc_values_imported on public.doc_values;
-- can_see_value, e nao can_see_authored: e a UNICA policy em que o gabarito pode ficar visivel sob
-- cego, por declaracao do projeto (cats_are_metadata). Ver o comentario da coluna.
create policy doc_values_select on public.doc_values for select using (
  public.can_read_doc_value(project_id, document_id, set_by)
);
-- per command, never `for all`: see the note above categories_select
drop policy if exists doc_values_own_insert   on public.doc_values;
drop policy if exists doc_values_own_update   on public.doc_values;
drop policy if exists doc_values_own_delete   on public.doc_values;
drop policy if exists doc_values_final_insert on public.doc_values;
drop policy if exists doc_values_final_update on public.doc_values;
drop policy if exists doc_values_final_delete on public.doc_values;
create policy doc_values_own_insert on public.doc_values for insert
  with check (public.role_can(project_id, 'code') and public.can_see_doc(project_id, document_id)
         and set_by = auth.uid() and layer = 'individual');
create policy doc_values_own_update on public.doc_values for update
  using (public.role_can(project_id, 'code') and public.can_see_doc(project_id, document_id)
         and set_by = auth.uid() and layer = 'individual')
  with check (public.role_can(project_id, 'code') and public.can_see_doc(project_id, document_id)
         and set_by = auth.uid() and layer = 'individual');
create policy doc_values_own_delete on public.doc_values for delete
  using (public.role_can(project_id, 'code') and public.can_see_doc(project_id, document_id)
         and set_by = auth.uid() and layer = 'individual');
create policy doc_values_final_insert on public.doc_values for insert
  with check (public.is_admin(project_id) and layer = 'final');
create policy doc_values_final_update on public.doc_values for update
  using (public.is_admin(project_id) and layer = 'final')
  with check (public.is_admin(project_id) and layer = 'final');
create policy doc_values_final_delete on public.doc_values for delete
  using (public.is_admin(project_id) and layer = 'final');
-- linhas importadas (set_by null): so admin insere/altera/apaga. O import passou a ser
-- admin em coletivo — antes qualquer membro inseria set_by null + author_name livre,
-- forjando a proveniencia de respostas "importadas".
drop policy if exists doc_values_imported_insert on public.doc_values;
drop policy if exists doc_values_imported_admin  on public.doc_values;
drop policy if exists doc_values_imported_insert on public.doc_values;
drop policy if exists doc_values_imported_update on public.doc_values;
drop policy if exists doc_values_imported_delete on public.doc_values;
create policy doc_values_imported_insert on public.doc_values for insert
  with check (public.is_admin(project_id) and set_by is null and layer = 'individual');
create policy doc_values_imported_update on public.doc_values for update
  using (public.is_admin(project_id) and set_by is null and layer = 'individual')
  with check (public.is_admin(project_id) and set_by is null and layer = 'individual');
create policy doc_values_imported_delete on public.doc_values for delete
  using (public.is_admin(project_id) and set_by is null and layer = 'individual');

-- ---------- RLS: assignments (o plano de distribuicao) ----------
-- membro ve so a PROPRIA distribuicao (nao o plano inteiro do projeto); admin ve e escreve tudo.
drop policy if exists assignments_select on public.assignments;
drop policy if exists assignments_write  on public.assignments;
create policy assignments_select on public.assignments for select
  using (public.is_member(project_id) and (public.is_admin(project_id) or user_id = auth.uid()));
-- per command, never `for all`: see the note above categories_select
drop policy if exists assignments_insert on public.assignments;
drop policy if exists assignments_update on public.assignments;
drop policy if exists assignments_delete on public.assignments;
create policy assignments_insert on public.assignments for insert with check (public.is_admin(project_id));
create policy assignments_update on public.assignments for update
  using (public.is_admin(project_id)) with check (public.is_admin(project_id));
create policy assignments_delete on public.assignments for delete using (public.is_admin(project_id));

-- ---------- RLS: storage (PDF original) ----------
-- Este bloco MOROU no topo (junto do create do bucket) ate jul/2026; desceu para ca porque
-- passou a depender de can_see_doc(). O PDF e a FONTE do texto: esconder o documento e deixar
-- o PDF acessivel vazaria o conteudo inteiro por outro caminho.
-- IMPORTANTE: qualifique storage.objects.name -- 'name' cru, dentro do subselect "from documents d",
-- liga em documents.name (o TITULO do doc), nao no nome do objeto -> a checagem nunca casava e a
-- RLS negava TODO upload/select do bucket (bug de shadowing, corrigido jul/2026; 0 objetos ate entao).
-- SEG-5, duas correcoes independentes.
-- (a) NOME EXATO. `split_part(name,'.',1)` confere so ate o primeiro ponto, entao
--     `<uuid>.qualquercoisa` passava: qualquer objeto do bucket ficava legivel/gravavel desde
--     que o prefixo casasse com um documento visivel. Sao DOIS nomes legitimos, e o segundo
--     nao pode ser esquecido: `<id>.pdf` (o original) e `<id>.idx.json` (o indice reversivel,
--     que mora no MESMO bucket de proposito -- ver PDF-BLOCK/§4). O join por split_part FICA,
--     porque e ele que casa a linha; a condicao nova e o que torna o nome exato. Conferido
--     antes de escrever: nos dois projetos vivos, 100% dos objetos ja seguem esses dois nomes.
-- (b) SOBRESCREVER E APAGAR O ORIGINAL VIRAM ADMIN. O `.pdf` e a FONTE do texto: um membro
--     que troca os bytes troca o que todo mundo esta codificando, sem passar pelo
--     documents_guard (que so protege documents.content) e sem deixar rastro. Espelha o
--     documents_delete, que ja e admin.
--     O INSERT continua em `add_docs` DE PROPOSITO -- e o fluxo normal de um membro
--     acrescentar documento com PDF, e ali o objeto ainda nao existe. E o `.idx.json` continua
--     gravavel/apagavel por membro: e DERIVADO e reconstruivel a partir dos bytes, ao
--     contrario do original. A prescricao original do SEG-5 ("escrita e exclusao de admin")
--     teria quebrado esses dois fluxos -- ela foi escrita por inspecao, sem conferir quem
--     chama setPdfBlob/setPdfIndex.
-- A DUVIDA DO `upsert` ESTA RESPONDIDA (doc oficial de Storage Access Control, 06/set/2026):
-- "the only RLS policy required for uploading objects is to grant the INSERT permission. To
-- allow OVERWRITING files using the upsert functionality you will need to ADDITIONALLY grant
-- SELECT and UPDATE permissions." Ou seja objeto NOVO passa so pelo INSERT -- que continua em
-- `add_docs` -- e o UPDATE so entra quando ja existe objeto naquele nome, que e exatamente o
-- caso que (b) quer travar. O fluxo do membro nao quebra:
--   · `onUpload` e os importadores criam documento com id NOVO -> objeto novo -> INSERT;
--   · `setPdfIndex` do OCR regrava o `.idx.json`, e o `.idx.json` continua em `add_docs`;
--   · `deletePdfBlob` so e chamado pelo `doDeleteDocument`, que ja e admin.
-- O `pdfs_select` PRECISA cobrir o objeto recem-criado: a Storage API faz `INSERT ... RETURNING *`
-- e, sem SELECT, o upload volta 403 "new row violates row-level security policy" com a policy de
-- INSERT correta (e a mesma armadilha do `documents_insert` sob restrict_docs, por outra porta).
-- Aqui ele cobre, porque sob restrict_docs quem cria documento ja e admin.
do $$ begin
  drop policy if exists "pdfs_select" on storage.objects;
  create policy "pdfs_select" on storage.objects for select to authenticated
    using ( bucket_id='pdfs' and exists (select 1 from public.documents d
      where d.id::text = split_part(storage.objects.name,'.',1)
        and storage.objects.name in (d.id::text || '.pdf', d.id::text || '.idx.json')
        and public.is_member(d.project_id) and public.can_see_doc(d.project_id, d.id)) );
  drop policy if exists "pdfs_insert" on storage.objects;
  create policy "pdfs_insert" on storage.objects for insert to authenticated
    with check ( bucket_id='pdfs' and exists (select 1 from public.documents d
      where d.id::text = split_part(storage.objects.name,'.',1)
        and storage.objects.name in (d.id::text || '.pdf', d.id::text || '.idx.json')
        and public.role_can(d.project_id, 'add_docs') and public.can_see_doc(d.project_id, d.id)) );
  drop policy if exists "pdfs_update" on storage.objects;
  create policy "pdfs_update" on storage.objects for update to authenticated
    using ( bucket_id='pdfs' and exists (select 1 from public.documents d
      where d.id::text = split_part(storage.objects.name,'.',1)
        and public.can_see_doc(d.project_id, d.id)
        and ( (storage.objects.name = d.id::text || '.pdf'      and public.is_admin(d.project_id))
           or (storage.objects.name = d.id::text || '.idx.json' and public.role_can(d.project_id, 'add_docs')) )) );
  drop policy if exists "pdfs_delete" on storage.objects;
  create policy "pdfs_delete" on storage.objects for delete to authenticated
    using ( bucket_id='pdfs' and exists (select 1 from public.documents d
      where d.id::text = split_part(storage.objects.name,'.',1)
        and public.can_see_doc(d.project_id, d.id)
        and ( (storage.objects.name = d.id::text || '.pdf'      and public.is_admin(d.project_id))
           or (storage.objects.name = d.id::text || '.idx.json' and public.role_can(d.project_id, 'add_docs')) )) );
end $$;

-- ---------- realtime ----------
do $$
declare t text;
begin
  foreach t in array array['codings','doc_values'] loop
    if not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = t
    ) then
      execute format('alter publication supabase_realtime add table public.%I;', t);
    end if;
  end loop;
end $$;

-- ---------- memos (nota unica compartilhada: projeto, documento, codigo ou trecho/coding) ----------
create table if not exists public.memos (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  scope       text not null check (scope in ('project','document','code','coding','ai_context','ai_instructions','ai_stance','ai_stance_text','ai_prompt','ai_include_cats','ai_inject','cloud_stopwords')),
  target_id   uuid not null,  -- = project_id quando scope='project'; document_id/code_id/coding_id nos demais
  content     text not null default '',
  label       text not null default '',  -- nome do prompt salvo (scope='ai_prompt', biblioteca de prompts); '' nos demais
  author_name text not null default 'anonimo',
  updated_by  uuid,
  updated_at  timestamptz not null default now(),
  unique (project_id, scope, target_id)
);
-- migracao p/ bancos existentes: libera o escopo 'coding' (nota analitica por trecho — base da
-- "anotacao por trecho" / transparencia ativa). Idempotente: dropa o check antigo e recria.
-- escopos ai_* (jul/2026): config de IA por projeto (target_id = project_id):
--   ai_context = "Memo para a IA" (contexto do projeto injetado no prompt, opt-in por memo)
--   ai_instructions = instrucoes proprias a IA (entram no Papel e Principios)
--   ai_stance = postura de analise (guarda so o id: padrao|indutivo|dedutivo|abdutivo|personalizado)
--   ai_stance_text = texto da postura PERSONALIZADA (usado quando ai_stance='personalizado')
--   ai_prompt = prompt salvo na "biblioteca de prompts" (varios por projeto: target_id proprio; name em label)
--   ai_include_cats = toggle "Incluir categorias como metadados dos casos" (Analisar): content '1'=ligado, ''=desligado
--   ai_inject = selecao de memos injetados no prompt (Analisar): content = JSON array das chaves selecionadas
-- outros escopos de config por projeto (target_id = project_id):
--   cloud_stopwords = palavras ignoradas na nuvem de palavras (Graficos): content = JSON
--     {pt:bool, words:[...]} (pt = usar a lista padrao do portugues; palavra com '*' no fim e prefixo)
alter table public.memos add column if not exists label text not null default '';
alter table public.memos drop constraint if exists memos_scope_check;
alter table public.memos add constraint memos_scope_check check (scope in ('project','document','code','coding','ai_context','ai_instructions','ai_stance','ai_stance_text','ai_prompt','ai_include_cats','ai_inject','cloud_stopwords'));
alter table public.memos enable row level security;
-- nota UNICA compartilhada (co-editavel de proposito): nao travo quem edita, mas o servidor
-- carimba updated_by (trigger memos_provenance) pra a autoria da ultima edicao nao ser forjavel.
-- A POLICY UNICA `for all` VIROU DUAS por causa do viewer, e nao e cosmetico: em `for all` o
-- USING governa tambem o SELECT, entao exigir can_edit ali tiraria a LEITURA dele. Com uma
-- policy de SELECT propria (policies permissivas se somam em OR), a leitura fica intacta e so a
-- escrita ganha a condicao. O viewer escreve memo que e NOTA; config do estudo, nao.
drop policy if exists memos_all on public.memos;
drop policy if exists memos_select on public.memos;
drop policy if exists memos_write on public.memos;
create policy memos_select on public.memos for select
  using (public.is_member(project_id) and public.memo_visible(project_id, scope, target_id));
-- A TRAVA DO VERBETE entra como um CASE, e nao como mais um OR: com a flag ligada o escopo
-- 'code' sai do ramo do viewer E do ramo do membro de uma vez (admin, e so). Nao encosta no
-- SELECT — quem le e a memos_select, ao lado, e policies permissivas se somam em OR.
-- (dec/2026) the write policy is now per command, never `for all`: see the note above
-- categories_select. The same predicate in the three; the select policy above is unchanged.
-- The configuration of the AI (instructions, stance, saved prompts) goes into everybody's prompts: whoever may not use
-- the AI does not write it (dec/2026). The admin always may, or an import and a restore would lose it. It reads
-- restrict_ai by itself because can_use_ai is created further down.
create or replace function public.can_set_ai(p_project uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select public.is_admin(p_project)
      or (public.can_edit(p_project) and public.role_can(p_project, 'use_ai')
          and coalesce((select pr.restrict_ai from public.projects pr where pr.id = p_project), 'none') = 'none');
$$;
drop policy if exists memos_insert on public.memos;
drop policy if exists memos_update on public.memos;
drop policy if exists memos_delete on public.memos;
create policy memos_insert on public.memos for insert
  with check (public.is_member(project_id) and public.memo_visible(project_id, scope, target_id)
         and (case when scope = 'code' and public.code_memos_locked(project_id)
                   then public.is_admin(project_id)
                   when scope = 'code' then public.role_can(project_id, 'edit_code_memos')
                   when public.memo_is_note(scope) then public.role_can(project_id, 'comment')
                   when scope like 'ai\_%' then public.can_set_ai(project_id)
                   else public.can_edit(project_id) end));
create policy memos_update on public.memos for update
  using (public.is_member(project_id) and public.memo_visible(project_id, scope, target_id)
         and (case when scope = 'code' and public.code_memos_locked(project_id)
                   then public.is_admin(project_id)
                   when scope = 'code' then public.role_can(project_id, 'edit_code_memos')
                   when public.memo_is_note(scope) then public.role_can(project_id, 'comment')
                   when scope like 'ai\_%' then public.can_set_ai(project_id)
                   else public.can_edit(project_id) end))
  with check (public.is_member(project_id) and public.memo_visible(project_id, scope, target_id)
         and (case when scope = 'code' and public.code_memos_locked(project_id)
                   then public.is_admin(project_id)
                   when scope = 'code' then public.role_can(project_id, 'edit_code_memos')
                   when public.memo_is_note(scope) then public.role_can(project_id, 'comment')
                   when scope like 'ai\_%' then public.can_set_ai(project_id)
                   else public.can_edit(project_id) end));
create policy memos_delete on public.memos for delete
  using (public.is_member(project_id) and public.memo_visible(project_id, scope, target_id)
         and (case when scope = 'code' and public.code_memos_locked(project_id)
                   then public.is_admin(project_id)
                   when scope = 'code' then public.role_can(project_id, 'edit_code_memos')
                   when public.memo_is_note(scope) then public.role_can(project_id, 'comment')
                   when scope like 'ai\_%' then public.can_set_ai(project_id)
                   else public.can_edit(project_id) end));
alter table public.memos add column if not exists updated_by uuid;
create or replace function public.memos_provenance()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  new.updated_by := auth.uid();
  return new;
end; $$;
revoke execute on function public.memos_provenance() from public, anon, authenticated;
drop trigger if exists trg_memos_provenance on public.memos;
create trigger trg_memos_provenance before insert or update on public.memos
  for each row execute function public.memos_provenance();


-- ---------- CONEXOES: relacao nomeada entre codigos e categorias (item R, set/2026) ----------
-- spec: to-do/spec-links.md. DUAS pecas: `link_relations` e o VOCABULARIO do estudo (o tipo da
-- seta, com direcao) e `links` e a INSTANCIA. Renomear a relacao repropaga a todos os links que a
-- usam, e e por isso que ela e entidade e nao texto livre no link.
--
-- AS SEIS RELACOES PADRAO NAO SAO SEMEADAS AQUI, de proposito: elas vivem numa constante do
-- cliente (DEFAULT_LINK_RELATIONS), aparecem sempre no seletor e a LINHA so nasce no primeiro uso.
-- Isso cobre projeto novo E projeto que ja existe sem migracao de dados nenhuma, e o unique
-- (project_id, name) elimina a raca de dois membros usarem "contradicts" ao mesmo tempo.
create table if not exists public.link_relations (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  name        text not null,
  direction   text not null default 'associative' check (direction in ('associative','oneway','bidirectional')),
  created_at  timestamptz not null default now(),
  unique (project_id, name)
);
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'link_relations_id_project_key') then
    alter table public.link_relations add constraint link_relations_id_project_key unique (id, project_id);
  end if;
end $$;
-- as pontas sao POLIMORFICAS (kind + id), entao nao ha FK possivel nelas: a integridade vem do
-- trigger links_gc, abaixo. A evidencia, essa, TEM FK — e `on delete set null`, nao cascade:
-- apagar o grifo que sustentava uma afirmacao nao pode apagar a afirmacao de alguem.
create table if not exists public.links (
  id            uuid primary key default gen_random_uuid(),
  project_id    uuid not null references public.projects(id) on delete cascade,
  -- NO ACTION, e NAO restrict: as duas recusam apagar uma relacao EM USO (mesmo 23503), e a
  -- diferenca e QUANDO a checagem roda — restrict na hora, no action no FIM DA INSTRUCAO.
  -- Excluir o PROJETO e um delete so em `projects` que cascateia para as DUAS tabelas, e a ordem
  -- entre os gatilhos de cascade nao e garantida: com restrict, apagar link_relations antes de
  -- links levantaria 23503 e derrubaria a exclusao inteira.
  -- E O CONTROLE DESMENTIU A HIPOTESE, entao fica escrito o que foi MEDIDO (06/set, no ai-lab):
  -- com a FK em restrict a exclusao do projeto PASSOU — nesta base a ordem dos gatilhos e hoje
  -- favoravel e o bug NAO se reproduz. O `no action` e o que torna isso independente da ordem,
  -- que depende de OID e e recriada por um dump/restore. Ou seja: correcao PREVENTIVA, de custo
  -- zero, e nao um bug medido — e a asserção do pgTAP existe para o dia em que a ordem virar.
  relation_id   uuid not null references public.link_relations(id) on delete no action,
  origin_kind   text not null check (origin_kind in ('code','category')),
  origin_id     uuid not null,
  target_kind   text not null check (target_kind in ('code','category')),
  target_id     uuid not null,
  comment       text not null default '',
  color         text,
  evidence_coding_id uuid references public.codings(id) on delete set null,
  created_by    uuid default auth.uid(),
  author_name   text not null default 'anonimo',
  created_at    timestamptz not null default now(),
  constraint links_no_self check (origin_kind <> target_kind or origin_id <> target_id),
  unique (project_id, relation_id, origin_kind, origin_id, target_kind, target_id)
);
create index if not exists links_project_idx on public.links (project_id, id);
create index if not exists links_origin_idx on public.links (origin_kind, origin_id);
create index if not exists links_target_idx on public.links (target_kind, target_id);
-- migracao p/ bancos que ja tenham a tabela sem a coluna (D6 entrou depois da spec fechada)
alter table public.links add column if not exists evidence_coding_id uuid references public.codings(id) on delete set null;
-- (dec/2026) the FK's own index: `on delete set null` looks the deleted coding up in links, and with
-- no index that was a scan of links per deleted coding (a cleared project deletes thousands)
create index if not exists links_evidence_coding_idx on public.links (evidence_coding_id) where evidence_coding_id is not null;

alter table public.link_relations enable row level security;
alter table public.links enable row level security;
revoke all on public.link_relations from anon, authenticated;
revoke all on public.links from anon, authenticated;
grant select, insert, update, delete on public.link_relations to authenticated;
grant select, insert, update, delete on public.links to authenticated;

-- LER e de qualquer membro: a conexao e ESTRUTURA do esquema, como o codigo e como o memo de
-- codigo, e nao abre canal novo sob cego (o `comment` carrega raciocinio, no mesmo grau de
-- exposicao do memo de codigo, que ja e compartilhado).
-- CUSTO, para quem for medir depois: a policy de leitura chama is_member UMA vez por linha, e a
-- licao da 1.4.56 e que o caro na RLS e a CHAMADA DE FUNCAO, nao o acesso ao dado. Aqui isso e
-- aceitavel porque a leitura acontece na tela de Esquema (fria) e uma vez por projeto (o cache de
-- modulo do cliente). Se um dia uma rede de dezenas de milhares de arestas doer, o caminho ja
-- medido e o do can_read_coding: UMA funcao definer que responda tudo, e nao o truque do
-- (select auth.uid()), que ali rendeu ~5%.
drop policy if exists link_relations_select on public.link_relations;
create policy link_relations_select on public.link_relations for select using ( public.is_member(project_id) );
drop policy if exists links_select on public.links;
create policy links_select on public.links for select using ( public.is_member(project_id) );

-- ESCREVER passa por role_can(..., 'edit_codes'), e a escolha e declarada: a conexao muda a
-- estrutura semantica do esquema (aparece no Esquema, viaja no <Links> do .qdpx, e renomear a
-- relacao repropaga), entao ela segue a mesma chave que criar e editar codigo — e num preset de
-- "painel de juizes", que congela o instrumento, ela congela junto, que e o desejado. Nao foi
-- criada uma 7a capacidade `link` para nao mexer na matriz por causa desta feature; se a fronteira
-- doer, e ali que se resolve, nao aqui.
drop policy if exists link_relations_insert on public.link_relations;
create policy link_relations_insert on public.link_relations for insert
  with check ( public.role_can(project_id, 'edit_codes') );
-- renomear/mudar direcao e ADMIN: repropaga a TODOS os links do projeto de uma vez
drop policy if exists link_relations_update on public.link_relations;
create policy link_relations_update on public.link_relations for update
  using ( public.is_admin(project_id) ) with check ( public.is_admin(project_id) );
drop policy if exists link_relations_delete on public.link_relations;
create policy link_relations_delete on public.link_relations for delete using ( public.is_admin(project_id) );

-- a relacao e do mesmo projeto do link; ver "SAME PROJECT" acima. Em `no action` como a FK simples,
-- pelo mesmo motivo que ela: a exclusao do projeto cascateia para as duas tabelas
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'links_relation_project_fkey') then
    alter table public.links add constraint links_relation_project_fkey
      foreign key (relation_id, project_id) references public.link_relations (id, project_id) on delete no action;
  end if;
end $$;

-- created_by nulo ou alheio = ADMIN: e o import em coletivo, o mesmo contrato de `codings`
drop policy if exists links_insert on public.links;
create policy links_insert on public.links for insert with check (
  public.role_can(project_id, 'edit_codes')
  and ( created_by = auth.uid() or public.is_admin(project_id) )
);
-- o SEG-2 (mover a linha para outro projeto) NAO e resolvido aqui: quem o resolve e o
-- trg_project_id_guard, que ja roda em todas as tabelas de material e ganhou estas duas — a
-- licao do proprio SEG-2 e que a policy confere QUEM muda e nao O QUE muda.
-- O WITH CHECK REPETE O PREDICADO DO USING, como em codings_update, e nao e redundancia: o
-- USING julga a linha ANTIGA e o WITH CHECK a NOVA. Sem repetir, o dono podia reescrever o
-- proprio `created_by` para outra pessoa e sair fora do alcance da propria policy.
drop policy if exists links_update on public.links;
create policy links_update on public.links for update
  using ( public.role_can(project_id, 'edit_codes') and ( created_by = auth.uid() or public.is_admin(project_id) ) )
  with check ( public.role_can(project_id, 'edit_codes') and ( created_by = auth.uid() or public.is_admin(project_id) ) );
drop policy if exists links_delete on public.links;
create policy links_delete on public.links for delete
  using ( public.role_can(project_id, 'edit_codes') and ( created_by = auth.uid() or public.is_admin(project_id) ) );

-- INTEGRIDADE DAS PONTAS. `origin_id`/`target_id` nao tem FK (apontam para tabelas diferentes
-- conforme o kind), entao o Postgres nao limpa sozinho — e as CASCATAS do proprio banco (apagar
-- um codigo apaga a subarvore linha a linha) deixariam links pendurados apontando para nada.
-- AFTER DELETE por linha cobre tudo, inclusive o que sai por cascade. Mesmo molde do memos_gc.
create or replace function public.links_gc()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  delete from public.links
   where (origin_kind = TG_ARGV[0] and origin_id = old.id)
      or (target_kind = TG_ARGV[0] and target_id = old.id);
  return old;
end; $$;
revoke execute on function public.links_gc() from public, anon, authenticated;
drop trigger if exists trg_links_gc_codes on public.codes;
create trigger trg_links_gc_codes after delete on public.codes
  for each row execute function public.links_gc('code');
drop trigger if exists trg_links_gc_categories on public.categories;
create trigger trg_links_gc_categories after delete on public.categories
  for each row execute function public.links_gc('category');

-- SEG-2 nas duas tabelas novas: o projeto de uma linha nao muda depois de criada. O trigger e
-- criado JUNTO com os das outras tabelas, no bloco UNICO do project_id_guard (mais abaixo, depois
-- de ia_memory, a ultima tabela que ele cobre). Aqui ele vinha ~120 linhas ANTES de a funcao existir, e com isso o
-- schema.sql deixou de ser aplicavel de cima a baixo num banco NOVO (achado pelo pgTAP em
-- 07/set/2026; nos dois Supabase no ar nao apareceu porque la a funcao ja existia de antes).

-- ---------- CONNECTION CANVASES (Dec 2026; to-do/spec-quadro-conexoes.md) ----------
-- A CANVAS starts blank: the person puts on it the codes and the categories they want to relate and lays
-- them out by hand. Several per project, each with a name (a hypothesis, a chapter, a figure).
-- It is the <Graph> of REFI-QDA, as `links` is the <Link>: ONLY the drawing lives here (which node is on
-- which canvas, and where).
-- THE ARROWS ARE NOT STORED. They are DERIVED from `links`: every connection between two nodes on the
-- canvas shows up, creating one on the canvas creates the project's connection, deleting one deletes it.
-- An edge stored per canvas would open the case "the connection exists and does not show here", with no
-- error at all.
-- THE POSITION BELONGS TO THE CANVAS, not to the code (codes.pos_x/pos_y are still the Schema Map's): the
-- same code lives in different places on different canvases, and that is also why categories get in.
create table if not exists public.link_graphs (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  name        text not null,
  position    integer not null default 0,
  created_by  uuid default auth.uid(),
  author_name text not null default 'anonimo',
  created_at  timestamptz not null default now(),
  constraint link_graphs_id_project_key unique (id, project_id)
);
create index if not exists link_graphs_project_idx on public.link_graphs (project_id, id);
-- a node is the polymorphic END of `links` (kind + id, no FK possible): the trigger below does the cleaning.
-- x/y are integers because the firstX/firstY of <Vertex> is xsd:integer. The composite FK is the lesson of
-- 1.4.78: "the canvas belongs to this project" is a constraint, not a policy (the policy only judges the
-- project_id the row DECLARES). The unique key is what identifies the node for the app, which never needs
-- the `id` of the row.
create table if not exists public.link_graph_nodes (
  id          uuid primary key default gen_random_uuid(),
  project_id  uuid not null references public.projects(id) on delete cascade,
  graph_id    uuid not null,
  node_kind   text not null check (node_kind in ('code','category')),
  node_id     uuid not null,
  x           integer not null default 0,
  y           integer not null default 0,
  created_at  timestamptz not null default now(),
  constraint link_graph_nodes_graph_project_fkey foreign key (graph_id, project_id)
    references public.link_graphs (id, project_id) on delete cascade,
  constraint link_graph_nodes_node_key unique (graph_id, node_kind, node_id)
);
create index if not exists link_graph_nodes_project_idx on public.link_graph_nodes (project_id, id);
create index if not exists link_graph_nodes_node_idx on public.link_graph_nodes (node_kind, node_id);

alter table public.link_graphs enable row level security;
alter table public.link_graph_nodes enable row level security;
revoke all on public.link_graphs from anon, authenticated;
revoke all on public.link_graph_nodes from anon, authenticated;
grant select, insert, update, delete on public.link_graphs to authenticated;
grant select, insert, update, delete on public.link_graph_nodes to authenticated;

-- READING is for any member, like the connections the canvas draws: it shows nothing that link_relations,
-- links and the schema do not show already.
drop policy if exists link_graphs_select on public.link_graphs;
create policy link_graphs_select on public.link_graphs for select using ( public.is_member(project_id) );
drop policy if exists link_graph_nodes_select on public.link_graph_nodes;
create policy link_graph_nodes_select on public.link_graph_nodes for select using ( public.is_member(project_id) );

-- CREATING and LAYING OUT go through edit_codes, the same key as connecting (no 7th capability). RENAMING
-- and DELETING the whole canvas belong to whoever created it or to an admin: a node taken out is put back
-- with one gesture, an afternoon of laying out is not. created_by null or someone else's = admin (import),
-- as in `links`.
drop policy if exists link_graphs_insert on public.link_graphs;
create policy link_graphs_insert on public.link_graphs for insert with check (
  public.role_can(project_id, 'edit_codes')
  and ( created_by = auth.uid() or public.is_admin(project_id) )
);
drop policy if exists link_graphs_update on public.link_graphs;
create policy link_graphs_update on public.link_graphs for update
  using ( public.role_can(project_id, 'edit_codes') and ( created_by = auth.uid() or public.is_admin(project_id) ) )
  with check ( public.role_can(project_id, 'edit_codes') and ( created_by = auth.uid() or public.is_admin(project_id) ) );
drop policy if exists link_graphs_delete on public.link_graphs;
create policy link_graphs_delete on public.link_graphs for delete
  using ( public.role_can(project_id, 'edit_codes') and ( created_by = auth.uid() or public.is_admin(project_id) ) );

drop policy if exists link_graph_nodes_insert on public.link_graph_nodes;
create policy link_graph_nodes_insert on public.link_graph_nodes for insert
  with check ( public.role_can(project_id, 'edit_codes') );
drop policy if exists link_graph_nodes_update on public.link_graph_nodes;
create policy link_graph_nodes_update on public.link_graph_nodes for update
  using ( public.role_can(project_id, 'edit_codes') ) with check ( public.role_can(project_id, 'edit_codes') );
drop policy if exists link_graph_nodes_delete on public.link_graph_nodes;
create policy link_graph_nodes_delete on public.link_graph_nodes for delete
  using ( public.role_can(project_id, 'edit_codes') );

-- deleting the code or the category takes the node out of EVERY canvas. A trigger of its own, and not one
-- more line in links_gc: what the canvas keeps is created and undone as a whole, without touching what
-- belongs to the connections. NOT a guarantee: node_id has no foreign key (it points at two tables), so a save
-- already on its way when the code was deleted puts the node back, as it does in `links`. The app draws no box
-- without its code and takes such a row to no file, so what is left is one row that nobody sees.
create or replace function public.link_graph_nodes_gc()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  delete from public.link_graph_nodes where node_kind = TG_ARGV[0] and node_id = old.id;
  return old;
end; $$;
revoke execute on function public.link_graph_nodes_gc() from public, anon, authenticated;
drop trigger if exists trg_link_graph_nodes_gc_codes on public.codes;
create trigger trg_link_graph_nodes_gc_codes after delete on public.codes
  for each row execute function public.link_graph_nodes_gc('code');
drop trigger if exists trg_link_graph_nodes_gc_categories on public.categories;
create trigger trg_link_graph_nodes_gc_categories after delete on public.categories
  for each row execute function public.link_graph_nodes_gc('category');

-- ---------- DISCORDAR DE UM CODIGO (set/2026, v1.4.62) ----------
-- O par do "Concordo com este codigo". Concordar coube em `codings` (source 'agreement') porque
-- concordar E aplicar o codigo; DISCORDAR e julgar a codificacao de outra pessoa, e por isso nao
-- pode ser uma linha de `codings`. Em todo o app uma linha de `codings` quer dizer "este codigo se
-- aplica aqui": contagens, Graficos, Relatorio, QDPX, W3C, a Reconciliacao e a MASCARA DE CENSURA a
-- contam como presenca. Uma linha negativa teria de ser filtrada em dezenas de lugares, e cada um
-- esquecido contaria a discordancia como codificacao, calado — discordar de um codigo de censura
-- chegaria a mascarar o texto. Tabela propria, entao, e nenhum leitor antigo a enxerga.
-- ANCORA NO TRECHO, nao no id da codificacao discordada: e o mesmo trecho do GRUPO que a
-- concordancia grava (reconcileGroups), sobrevive a import/merge (ids renascem) e a exclusao da
-- codificacao alheia. Nasceu SEM MOTIVO (decisao do autor em set/2026: o concordar tambem nao
-- tinha); em dez/2026 o autor pediu a justificativa dos dois vereditos, e o motivo de quem discorda
-- ganhou a coluna `reason` (bloco JUSTIFICATIVA DO VEREDITO, logo abaixo das policies).
create table if not exists public.coding_disagreements (
  id           uuid primary key default gen_random_uuid(),
  project_id   uuid not null references public.projects(id) on delete cascade,
  document_id  uuid not null,
  code_id      uuid not null references public.codes(id) on delete cascade,
  span_start   int  not null,
  span_end     int  not null,
  quote        text not null default '',
  created_by   uuid,
  author_name  text not null default 'anonimo',
  created_at   timestamptz not null default now(),
  constraint coding_disagreements_span check (span_start >= 0 and span_end > span_start),
  -- o documento TEM de ser do mesmo projeto (a licao do SEG-4, na forma de FK composta). E ELA quem
  -- segura o caso, e nao a RLS: medido no pgTAP 007, com a distribuicao desligada o can_see_doc nao
  -- confere o projeto do documento, e so a FK recusa (23503).
  constraint coding_disagreements_doc_project_fkey foreign key (document_id, project_id)
    references public.documents (id, project_id) on delete cascade
);
create index if not exists coding_disagreements_project_idx on public.coding_disagreements (project_id, id);
create index if not exists coding_disagreements_doc_idx on public.coding_disagreements (document_id);

alter table public.coding_disagreements enable row level security;
revoke all on public.coding_disagreements from anon, authenticated;
grant select, insert, update, delete on public.coding_disagreements to authenticated;

-- LER = quem leria a codificacao do mesmo autor, no mesmo documento: o MESMO helper da
-- codings_select (can_read_coding). Sob cego, cada um ve so as proprias discordancias; sob
-- distribuicao, so as dos documentos atribuidos. A discordancia e juizo, e juizo alheio sob cego
-- contamina tanto quanto codificacao alheia.
drop policy if exists coding_disagreements_select on public.coding_disagreements;
create policy coding_disagreements_select on public.coding_disagreements for select using (
  public.can_read_coding(project_id, document_id, created_by)
);
-- ESCREVER exige a capacidade de CODIFICAR (e o mesmo gesto do "Concordo"), documento visivel e o
-- codigo do mesmo projeto. created_by nulo ou alheio = ADMIN: e o import em coletivo, o contrato
-- de `codings` e de `links`.
drop policy if exists coding_disagreements_insert on public.coding_disagreements;
create policy coding_disagreements_insert on public.coding_disagreements for insert with check (
  public.role_can(project_id, 'code')
  and public.can_see_doc(project_id, document_id)
  and exists (select 1 from public.codes k where k.id = coding_disagreements.code_id and k.project_id = coding_disagreements.project_id)
  and (created_by = auth.uid() or public.is_admin(project_id))
);
-- UPDATE so existe para o remap de edicao de texto (reancorar o trecho), que em projeto coletivo e
-- ato de ADMIN. O WITH CHECK repete o USING (a linha nova e julgada tambem).
drop policy if exists coding_disagreements_update on public.coding_disagreements;
create policy coding_disagreements_update on public.coding_disagreements for update
  using ( public.is_admin(project_id) ) with check ( public.is_admin(project_id) );
-- DESFAZER: o dono da discordancia, ou o admin
drop policy if exists coding_disagreements_delete on public.coding_disagreements;
create policy coding_disagreements_delete on public.coding_disagreements for delete
  using ( public.role_can(project_id, 'code') and public.can_see_doc(project_id, document_id)
          and (created_by = auth.uid() or public.is_admin(project_id)) );
-- SEG-2 (o projeto de uma linha nao muda) entra no bloco UNICO do project_id_guard, mais abaixo.
-- NAO entra na publicacao do realtime, de proposito: a Leitura relê as discordancias do documento
-- aberto ao montar e depois de cada gesto proprio (regra de ouro #11: evento por linha e avalanche).

-- JUSTIFICATIVA DO VEREDITO (dez/2026): o "por que" de quem discorda. Mora NA linha, e nao num memo,
-- porque a discordancia nao e codificacao (ver acima) e a nota analitica e UMA por codificacao: o
-- motivo de quem discorda iria parar na nota da pessoa de quem se discorda. A visibilidade e a da
-- linha, por construcao. O motivo do "Concordo" e a nota analitica da codificacao de concordancia
-- (memo de escopo 'coding'), sem coluna nenhuma. Spec: to-do/spec-justificativa-do-veredito.md
alter table public.coding_disagreements add column if not exists reason text;

-- Escrever o motivo DEPOIS do veredito. A policy de UPDATE da tabela e de admin (o remap de edicao
-- de texto) e assim fica: abri-la ao autor deixaria o membro mudar trecho e codigo da linha. Esta
-- funcao muda SO o `reason`, e SO o autor muda o proprio (molde do set_memory_active). Linha que a
-- pessoa nao enxerga responde igual a linha que nao existe. Branco vira NULL.
create or replace function public.set_disagreement_reason(p_id uuid, p_reason text)
returns void language plpgsql security definer set search_path = public as $$
declare v_pid uuid; v_doc uuid; v_owner uuid;
begin
  if auth.uid() is null then
    raise exception using errcode = '42501', message = 'É preciso estar autenticado';
  end if;
  select d.project_id, d.document_id, d.created_by into v_pid, v_doc, v_owner
    from public.coding_disagreements d where d.id = p_id;
  if v_pid is null or public.can_read_coding(v_pid, v_doc, v_owner) is not true then
    raise exception using errcode = '42501', message = 'Discordância não encontrada';
  end if;
  if v_owner is distinct from auth.uid() then
    raise exception using errcode = '42501', message = 'Só quem discordou escreve a justificativa';
  end if;
  -- `is not true`, e nao `not`: a guarda nao pode depender de o helper continuar total (M15)
  if public.role_can(v_pid, 'code') is not true or public.can_see_doc(v_pid, v_doc) is not true then
    raise exception using errcode = '42501', message = 'Este papel não registra veredito';
  end if;
  update public.coding_disagreements d set reason = nullif(btrim(p_reason), '') where d.id = p_id;
end; $$;
revoke all on function public.set_disagreement_reason(uuid, text) from public, anon;
grant execute on function public.set_disagreement_reason(uuid, text) to authenticated;

-- ---------- cor personalizada de codigo (somente nivel 0 / familia) ----------
alter table public.codes add column if not exists hue_deg int;
-- saturacao personalizada da familia (eixo vivo<->apagado, 35-75; null = padrao 58). Propaga aos
-- subcodigos igual ao hue_deg; NAO afeta luminosidade (profundidade). Mesmo gate de admin.
alter table public.codes add column if not exists sat int;

-- ---------- familia x codigo: DERIVADO, sem coluna ----------
-- Quem tem filhos e familia (agrupa, nao recebe trechos); quem nao tem recebe trechos. Chegou a
-- existir uma coluna is_family declarada na criacao; foi removida porque, com a conversao forcando
-- a decisao no momento em que um codigo ganha o primeiro filho, toda familia tem filhos por
-- construcao — o campo nunca poderia divergir da estrutura, so duplica-la (e divergir em silencio).
-- A regra vive no cliente: codigo com filhos some da lista de aplicar.

create or replace function public.codes_color_guard()
returns trigger language plpgsql security definer set search_path = public as $$
declare
  -- with no session (service_role, SQL Editor, the fixtures) this guard has no one to judge
  v_member boolean := auth.uid() is not null and not public.is_admin(new.project_id);
  v_parent_redacted boolean := new.parent_id is not null and exists (
    select 1 from public.codes p where p.id = new.parent_id and p.project_id = new.project_id and p.is_redaction);
begin
  -- so trava a cor de codigos de nivel 0 (familia); subcodigos sempre herdam, nunca escolhem
  if new.parent_id is null and not public.is_admin(new.project_id) then
    if (TG_OP = 'INSERT' and (new.hue_deg is not null or new.sat is not null))
       or (TG_OP = 'UPDATE' and (new.hue_deg is distinct from old.hue_deg
                                 or new.sat is distinct from old.sat)) then
      raise exception 'Apenas administradores podem definir a cor personalizada de uma família de código';
    end if;
  end if;
  -- censura (is_redaction, qualquer profundidade): so admin altera — protege a promessa de
  -- privacidade (senao um membro reexpoe trecho sensivel desmarcando a censura por UPDATE direto).
  if TG_OP = 'UPDATE' and new.is_redaction is distinct from old.is_redaction
     and not public.is_admin(new.project_id) then
    raise exception 'Apenas administradores podem alterar a censura de um código';
  end if;
  -- CHILD OF REDACTION IS REDACTION, for whoever talks to the API (audits of 31/out/2026). Only the
  -- client kept this (addCode, reparentPatch), and a code that LOOKS covered inside a redaction family
  -- and is not is the worst of both worlds: its spans go out in full. The value is DERIVED from the
  -- parent, so a member's child is FORCED, not refused: that is the path of the app's addCode and it
  -- has to stay open, the projects_ai_guard move. Refused are the two things that have no derivation:
  -- minting a redaction code at the root and moving a code into the family.
  -- THE ADMIN STAYS OUT ON PURPOSE: importing and restoring a snapshot write what the file says, and a
  -- child the admin unmarked is an explicit act (setCodeRedaction). Forcing there would change data.
  -- Moving OUT of a family stays open to the member: is_redaction does not change, so nothing uncovers.
  if v_member then
    if TG_OP = 'INSERT' then
      if v_parent_redacted then
        new.is_redaction := true;
        new.hue_deg := -2;
      elsif new.is_redaction then
        raise exception 'Apenas administradores podem criar um código de censura';
      end if;
    elsif new.parent_id is distinct from old.parent_id and v_parent_redacted and not new.is_redaction then
      raise exception 'Apenas administradores podem mover um código para dentro de uma família de censura';
    end if;
  end if;
  return new;
end; $$;
revoke execute on function public.codes_color_guard() from public, anon, authenticated;

drop trigger if exists trg_codes_color_guard on public.codes;
create trigger trg_codes_color_guard before insert or update on public.codes
  for each row execute function public.codes_color_guard();

-- S05: NADA IMPEDIA UM CICLO. A FK de `parent_id` garante que o pai EXISTE, nunca que a arvore
-- seja aciclica; com A->B e B->A todo percurso que sobe a hierarquia para agregar contagem nao
-- termina, e congela a sessao de QUALQUER pessoa que carregue o esquema -- nao so a de quem criou
-- o ciclo. As guardas que havia viviam na UI (o isDescendantOf do Esquema), e UI nao protege
-- contra chamada direta a API nem contra arquivo importado.
-- O TETO DE PROFUNDIDADE NAO E REDUNDANTE com a checagem de ciclo: ele barra tambem um ciclo que
-- JA exista no banco (a subida partiria de um no que nunca alcanca `new.id`) e limita o custo do
-- proprio trigger. 64 e folgado -- a profundidade vira LUMINOSIDADE na cor (32 + depth*13), e
-- acima de ~7 niveis a hierarquia ja e ilegivel.
-- O PAI NO MESMO PROJETO e a outra metade: sem ela a arvore atravessa a fronteira do projeto e a
-- contagem agregada de um soma trechos de outro.
-- O CLIENTE TEM A PROPRIA DEFESA (`ancestorsOf`), e ela nao e redundante: rascunho, arquivo e
-- `.qualilab` de terceiro nao passam por trigger nenhum.
create or replace function public.codes_acyclic_guard()
returns trigger language plpgsql security definer set search_path = public as $$
declare v_p uuid; v_n int := 0;
begin
  if new.parent_id is null then return new; end if;
  if new.parent_id = new.id then
    raise exception 'Um codigo nao pode ser pai de si mesmo';
  end if;
  if not exists (select 1 from public.codes
                  where id = new.parent_id and project_id = new.project_id) then
    raise exception 'O codigo pai precisa existir e ser do mesmo projeto';
  end if;
  v_p := new.parent_id;
  while v_p is not null loop
    v_n := v_n + 1;
    if v_p = new.id then
      raise exception 'Ciclo na hierarquia de codigos';
    end if;
    if v_n > 64 then
      raise exception 'Hierarquia de codigos profunda demais ou ciclica';
    end if;
    select parent_id into v_p from public.codes where id = v_p;
  end loop;
  return new;
end; $$;
revoke execute on function public.codes_acyclic_guard() from public, anon, authenticated;

drop trigger if exists trg_codes_acyclic_guard on public.codes;
create trigger trg_codes_acyclic_guard before insert or update on public.codes
  for each row execute function public.codes_acyclic_guard();

-- S8: a proveniencia e IMUTAVEL depois do insert, e a trava vale para TODO MUNDO, admin incluso.
-- Nao e permissao, e invariante do dado: a linha nasce com a origem que teve, e nenhum caminho
-- legitimo do app muda esse campo depois (moveCodings troca code_id, o remap de edicao de texto
-- troca span/quote, e nenhum dos dois toca aqui). Sem a trava, "lavar" uma codificacao assistida
-- seria um UPDATE direto pela API — e o valor da coluna inteira e ser dificil de desmentir.
-- RAISE, e nao FORCE como no projects_ai_guard: la o valor e derivado e ninguem o escolhe; aqui
-- alguem esta escrevendo um valor diferente de proposito, e engolir isso em silencio esconderia
-- justamente o que a trava existe para tornar visivel.
create or replace function public.codings_source_guard()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if new.source is distinct from old.source then
    raise exception 'A proveniencia de uma codificacao nao pode ser alterada depois de criada';
  end if;
  return new;
end; $$;
revoke execute on function public.codings_source_guard() from public, anon, authenticated;

drop trigger if exists trg_codings_source_guard on public.codings;
create trigger trg_codings_source_guard before update on public.codings
  for each row execute function public.codings_source_guard();

-- SEG-2: O PROJETO DE UMA LINHA E IMUTAVEL. As policies de update avaliam USING no OLD e
-- WITH CHECK no NEW e nenhuma prendia o dono: um membro de A criava o projeto B (onde e admin),
-- movia a linha para B -- passando nas duas pontas, cada uma verdadeira no seu projeto -- e la
-- os deletes de admin liberavam; o cascade levava codings, valores, filhos e memos. Em
-- documents era pior: o documents_guard olha `new.project_id`, entao mover e editar o texto no
-- MESMO update escapava tambem da trava de admin sobre o conteudo.
-- E trigger, e nao mais uma condicao nas policies, porque a pergunta nao e "quem pode?" e sim
-- "esta coluna pode mudar?" -- vale para admin tambem, como no codings_source_guard, e uma
-- condicao por policy seria a mesma regra escrita dez vezes. Nenhum caminho do app altera
-- project_id: import e merge INSEREM linhas novas, moveCodings troca code_id, o remap de
-- edicao de texto troca span/quote.
create or replace function public.project_id_guard()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if new.project_id is distinct from old.project_id then
    raise exception 'O projeto de uma linha nao pode ser alterado depois de criada';
  end if;
  return new;
end; $$;
revoke execute on function public.project_id_guard() from public, anon, authenticated;
-- The ONE table list that wires this trigger lives further down, after ia_memory: it covers
-- ia_results and ia_memory, created below, and a trigger before its table breaks a fresh apply.

-- ---------- S7: quem pode usar a IA, e a trava de uma via ----------
-- can_use_ai responde a MESMA pergunta que a UI responde ao esconder os paineis, e existe para
-- que o servidor tambem a responda: "conversa de IA nao entra por este app" e verificavel aqui,
-- mesmo que "o pesquisador nao conversou" nunca seja.
create or replace function public.can_use_ai(p_project uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select case (select restrict_ai from public.projects where id = p_project)
           when 'all'     then false
           when 'members' then public.is_admin(p_project)
           else true
         end;
$$;
-- can_use_ai roda DENTRO das policies de ia_results/ia_memory, e policy roda como o usuario
-- que chamou — sem este grant o insert falha por permissao da funcao, nao pela regra.
-- O GRANT MORA AQUI, colado na definicao, e nao no bloco de grants de RPC la em cima (corrigido
-- 02/set/2026): la ele vinha ~330 linhas ANTES da funcao existir, e o arquivo, que se promete
-- aplicavel de cima a baixo num banco novo, abortava em `function public.can_use_ai(uuid) does
-- not exist`. Passou despercebido porque nos dois Supabase a funcao ja existia de uma aplicacao
-- anterior; foi o pgTAP rodado num Postgres cru (scripts/pgtap-local.sh) que acusou.
grant execute on function public.can_use_ai(uuid) to anon, authenticated;

-- A trava e FORCADA aqui, e nao nos RPCs, de proposito: se quem a escrevesse fosse o cliente,
-- bastaria chamar o RPC direto pra contorna-la. FORCA em vez de RAISE porque isto e invariante
-- DERIVADA (o valor nao e escolha de ninguem), nao checagem de permissao — levantar excecao
-- quebraria update legitimo de outra coluna.
create or replace function public.projects_ai_guard()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  -- disponibilizar a IA a alguem (qualquer escopo que nao seja 'all') fica registrado...
  if new.restrict_ai is distinct from 'all' then
    new.ai_ever_enabled := true;
  end if;
  -- ...e o registro nao volta atras.
  if TG_OP = 'UPDATE' and old.ai_ever_enabled and not new.ai_ever_enabled then
    new.ai_ever_enabled := true;
  end if;
  return new;
end; $$;
revoke execute on function public.projects_ai_guard() from public, anon, authenticated;

drop trigger if exists trg_projects_ai_guard on public.projects;
create trigger trg_projects_ai_guard before insert or update on public.projects
  for each row execute function public.projects_ai_guard();

-- AI ISOLATION (1.4.73, author's decision): under blind coding OR document distribution, a saved AI
-- conversation quotes excerpts and says who coded what, and a memory goes into the prompts of whoever
-- sees it. So under either flag each member reads only their OWN conversations/memories plus the ones
-- CONSOLIDATED into the gabarito (layer 'final'); the admin reads everything. With both flags off
-- nothing changes: every member reads every row, as before. One call per row, in the mould of
-- can_read_coding (the cost of RLS is the function call, not the data).
create or replace function public.can_see_ia(p_project uuid, p_owner uuid, p_layer text)
returns boolean language sql security definer stable set search_path = public as $$
  select exists (
    select 1 from public.members m join public.projects pr on pr.id = m.project_id
    where m.project_id = p_project and m.user_id = auth.uid()
      and (m.role = 'admin'
           or p_layer = 'final'
           or not (coalesce(pr.blind, false) or coalesce(pr.restrict_docs, false))
           or p_owner = auth.uid())
  );
$$;
grant execute on function public.can_see_ia(uuid, uuid, text) to anon, authenticated;

-- ---------- resultados salvos da aba "Analisar com IA" ----------
create table if not exists public.ia_results (
  id           uuid primary key default gen_random_uuid(),
  project_id   uuid not null references public.projects(id) on delete cascade,
  scope        text not null,        -- docs | codes | docs_codes
  mode_label   text not null,        -- rotulo da modalidade no momento da analise (ex.: "Insights")
  result       text not null,
  created_by   uuid,
  author_name  text not null default 'anonimo',
  created_at   timestamptz not null default now()
);
-- layer (1.4.73): 'individual' = whoever created it; 'final' = consolidated into the gabarito by the
-- admin, read by the whole team even under isolation. Same vocabulary as codings/doc_values, and the
-- same precedent of NO check constraint: the policies treat anything that is not 'final' as personal.
alter table public.ia_results add column if not exists layer text not null default 'individual';
alter table public.ia_results enable row level security;
-- proveniencia confiavel (espelha ia_memory): insere so como si mesmo (ou null legado);
-- edita/apaga so o autor ou admin — antes um for all deixava reescrever/apagar resultado
-- alheio e forjar created_by/author_name.
drop policy if exists ia_results_all    on public.ia_results;
drop policy if exists ia_results_select on public.ia_results;
drop policy if exists ia_results_insert on public.ia_results;
drop policy if exists ia_results_update on public.ia_results;
drop policy if exists ia_results_delete on public.ia_results;
create policy ia_results_select on public.ia_results for select
  using (public.can_see_ia(project_id, created_by, layer));
-- can_use_ai (S7): conversa nao entra em projeto cujo escopo fechou a IA pra quem esta gravando.
-- MORDE O IMPORT de proposito, e o cliente TEM de nomear o motivo no resumo: o mergeQualilabDb
-- grava por addIaResultsBulk, entao um .qualilab com historico entrando num projeto 'all' vira
-- linha recusada — numero sem motivo passa por bug.
-- layer 'final' is born only from the admin (import of a file that carries it, or consolidation)
create policy ia_results_insert on public.ia_results for insert
  with check (public.role_can(project_id, 'use_ai')
              and (created_by = auth.uid() or (created_by is null and public.is_admin(project_id)))
              and public.can_use_ai(project_id)
              and (layer = 'individual' or public.is_admin(project_id)));
-- can_use_ai in the WITH CHECK too, as in the INSERT: without it, a project declared without AI
-- still let the author overwrite an old conversation with a new one made elsewhere (audit, Oct/2026).
-- A row in the gabarito belongs to the team: only the admin changes or removes it, and only the admin
-- moves a row in or out of it (the author's WITH CHECK keeps layer 'individual').
create policy ia_results_update on public.ia_results for update
  using (public.role_can(project_id, 'use_ai')
         and ((created_by = auth.uid() and layer = 'individual') or public.is_admin(project_id)))
  with check (public.role_can(project_id, 'use_ai')
              and ((created_by = auth.uid() and layer = 'individual') or public.is_admin(project_id))
              and public.can_use_ai(project_id));
create policy ia_results_delete on public.ia_results for delete
  using (public.role_can(project_id, 'use_ai')
         and ((created_by = auth.uid() and layer = 'individual') or public.is_admin(project_id)));

-- ---------- diario de insights da IA: memoria persistente e curada do projeto ----------
-- Lista de memorias curtas (fatos/decisoes/insights) que a IA propoe e o pesquisador
-- aprova; as ativas sao injetadas no system prompt das chamadas de IA. 1-para-muitos por
-- projeto (igual ia_results), nao upsert. active = entra no prompt (escolha do pesquisador,
-- por economia/transparencia). ai_model = proveniencia (qual modelo gerou); '' = manual.
create table if not exists public.ia_memory (
  id           uuid primary key default gen_random_uuid(),
  project_id   uuid not null references public.projects(id) on delete cascade,
  content      text not null,
  reason       text not null default '',
  source       text not null default 'ai',   -- 'ai' (proposta aprovada) | 'manual'
  active       boolean not null default true, -- entra no prompt? (pesquisador escolhe)
  ai_model     text not null default '',      -- modelo que autorou (proveniencia); '' = manual
  mode_label   text not null default '',      -- contexto que originou (opcional)
  created_by   uuid,                          -- membro que gerou/aprovou (auditoria em coletivo)
  author_name  text not null default 'anonimo',
  created_at   timestamptz not null default now()
);
-- layer (1.4.73): the same contract as ia_results above
alter table public.ia_memory add column if not exists layer text not null default 'individual';
alter table public.ia_memory enable row level security;
-- proveniencia (created_by/ai_model) e AUDITORIA em coletivo — por isso o update direto
-- e restrito ao autor/admin (antes qualquer membro podia reescrever o content de uma
-- memoria alheia mantendo a proveniencia antiga, falsificando a auditoria). O toggle
-- de "usar na analise" (active) continua aberto a todo membro, via RPC dedicada abaixo.
-- delete segue aberto a membros: curadoria coletiva; apagar e visivel, nao falsifica.
drop policy if exists ia_memory_all    on public.ia_memory;
drop policy if exists ia_memory_select on public.ia_memory;
drop policy if exists ia_memory_insert on public.ia_memory;
drop policy if exists ia_memory_update on public.ia_memory;
drop policy if exists ia_memory_delete on public.ia_memory;
create policy ia_memory_select on public.ia_memory for select
  using (public.can_see_ia(project_id, created_by, layer));
create policy ia_memory_insert on public.ia_memory for insert
  with check (public.role_can(project_id, 'use_ai')
              and (created_by = auth.uid() or (created_by is null and public.is_admin(project_id)))
              and public.can_use_ai(project_id)
              and (layer = 'individual' or public.is_admin(project_id)));
create policy ia_memory_update on public.ia_memory for update
  using (public.role_can(project_id, 'use_ai')
         and ((created_by = auth.uid() and layer = 'individual') or public.is_admin(project_id)))
  with check (public.role_can(project_id, 'use_ai')
              and ((created_by = auth.uid() and layer = 'individual') or public.is_admin(project_id))
              and public.can_use_ai(project_id));
-- collective curation stays (any member removes an INDIVIDUAL memory), but only over what the member
-- SEES (1.4.73: under isolation that is their own), and a memory in the gabarito is the admin's
create policy ia_memory_delete on public.ia_memory for delete
  using (public.role_can(project_id, 'use_ai') and public.can_see_ia(project_id, created_by, layer)
         and (layer = 'individual' or public.is_admin(project_id)));

-- toggle de active aberto a qualquer membro (a policy de update acima nao cobre
-- memoria alheia de proposito); o SupabaseStore.setMemoryActive chama esta RPC.
create or replace function public.set_memory_active(p_id uuid, p_active boolean)
returns void language plpgsql security definer set search_path = public as $$
declare v_pid uuid; v_owner uuid; v_layer text;
begin
  -- the session first (1.4.73): checked after the lookup, it told anyone holding the public key
  -- whether a memory id existed
  if auth.uid() is null then raise exception 'E preciso estar autenticado'; end if;
  select project_id, created_by, layer into v_pid, v_owner, v_layer from public.ia_memory where id = p_id;
  if v_pid is null then raise exception 'Memória não encontrada'; end if;
  -- o gate vai AQUI e nao so na policy: a RPC e security definer, entao sem ele ela seria a
  -- porta de fuga do viewer para o toggle de "usar na análise".
  -- S02: `is not true` em vez de `not`. Com o role_can ja total o `not` bastaria; fica porque esta
  -- e uma RPC security definer aberta a anon -- a guarda nao pode depender de o helper continuar
  -- total para sempre.
  if public.role_can(v_pid, 'use_ai') is not true then raise exception 'Este papel não altera a memória do projeto'; end if;
  -- ISOLATION (1.4.73): security definer, so the read policy does not reach here. Without this line a
  -- member under blind coding toggled another member's memory (the id was enough). A memory the
  -- caller cannot see answers exactly like one that does not exist.
  if public.can_see_ia(v_pid, v_owner, v_layer) is not true then raise exception 'Memória não encontrada'; end if;
  -- a memory in the gabarito goes into the whole team's prompts: only the admin switches it
  if v_layer = 'final' and public.is_admin(v_pid) is not true then
    raise exception 'Só o administrador liga ou desliga uma memória do gabarito';
  end if;
  if public.can_use_ai(v_pid) is not true then
    raise exception 'A IA está desativada para este papel no projeto' using errcode = '42501';
  end if;
  update public.ia_memory set active = p_active where id = p_id;
end; $$;
grant execute on function public.set_memory_active(uuid, boolean) to anon, authenticated;

-- SEG-2, the wiring: ONE list of every table whose rows carry a project_id and accept UPDATE. It
-- sits here, after the last table it covers (ia_memory), because the schema must apply top to
-- bottom on a NEW database (M14). The audit of Oct/2026 added ia_results, ia_memory, assignments
-- and categories, which had been left out; 001 now checks the PROPERTY, so a new table cannot
-- quietly fall into the gap again.
do $$
declare tb text;
begin
  foreach tb in array array['documents','codes','codings','doc_values','memos','links','link_relations','coding_disagreements',
                            'ia_results','ia_memory','assignments','categories','link_graphs','link_graph_nodes'] loop
    execute format('drop trigger if exists trg_project_id_guard on public.%I;', tb);
    execute format('create trigger trg_project_id_guard before update on public.%I '
                   'for each row execute function public.project_id_guard();', tb);
  end loop;
end $$;

-- ---------- WHERE AN ANSWER CAME FROM: accepted from the AI, put back by a restored mirror (dec/2026) ----------
-- THE ACCOUNT OF A ROW SAYS WHO ANSWERED, AND ONLY THAT PERSON WRITES IN IT. The admin does not, not even to restore a mirror
-- (the author's decision, 24/dec/2026): what comes back of the others comes with their name and WITHOUT an account, and these
-- columns say the rest. Spec: to-do/spec-autoria-no-espelho.md.
-- `ai_value`: the suggestion of the AI that the person accepted. The answer came from the AI WHILE value = ai_value, and who
-- accepted it is who the row belongs to. It is the value, and not a yes or no, because this row is REWRITTEN in place by an
-- upsert: with a flag, an answer changed by hand (by an app that does not know the column, too) would go on saying it was the AI's.
-- `restored_by`, `restored_by_name`: whose session put the row back. The screens show it only while the row has no account:
-- answered again by somebody, it is theirs. No foreign key, on purpose: `on delete set null` would fire the guard below.
alter table public.doc_values add column if not exists ai_value text;
alter table public.doc_values add column if not exists restored_by uuid;
alter table public.doc_values add column if not exists restored_by_name text;
alter table public.ia_results add column if not exists restored_by uuid;
alter table public.ia_results add column if not exists restored_by_name text;
alter table public.ia_memory  add column if not exists restored_by uuid;
alter table public.ia_memory  add column if not exists restored_by_name text;

-- The marks are worth something because the browser cannot make them up: who put a row back is the SESSION, with the name the
-- project knows it by, and it is settled when the row is born; an answer that did not change can neither gain nor lose the mark
-- of the AI. With no session (SQL Editor, service_role: a backup being put back) the row is what it says.
create or replace function public.origin_marks_guard()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then return new; end if;
  if tg_op = 'UPDATE' then
    new.restored_by := old.restored_by;
    new.restored_by_name := old.restored_by_name;
  elsif new.restored_by is not null or new.restored_by_name is not null then
    new.restored_by := auth.uid();
    new.restored_by_name := (select m.display_name from public.members m
                              where m.project_id = new.project_id and m.user_id = auth.uid());
  end if;
  -- nested, and never in one condition with the name of the table: the two ai tables have no ai_value, and only naming the
  -- column of a row that does not have it is an error
  if tg_table_name = 'doc_values' then
    if new.ai_value is distinct from new.value then new.ai_value := null; end if;
    if tg_op = 'UPDATE' then
      if new.value is not distinct from old.value then new.ai_value := old.ai_value; end if;
    end if;
  end if;
  return new;
end; $$;
revoke execute on function public.origin_marks_guard() from public, anon, authenticated;
do $$
declare tb text;
begin
  foreach tb in array array['doc_values','ia_results','ia_memory'] loop
    execute format('drop trigger if exists trg_origin_marks_guard on public.%I;', tb);
    execute format('create trigger trg_origin_marks_guard before insert or update on public.%I '
                   'for each row execute function public.origin_marks_guard();', tb);
  end loop;
end $$;

-- ---------- ai_prices (referencia de preco por modelo — "calculadora de custo" da IA) ----------
-- Preco de LISTA por 1M de tokens, so pra estimar o custo das chamadas de IA em US$/R$. Leitura
-- PUBLICA (preco de lista nao e segredo; o front le pra estimar antes/depois da chamada); escrita
-- so por service_role via SQL (anon/authenticated NAO alteram — sem policy de insert/update/delete).
-- Fonte dos valores: paginas oficiais de pricing dos tres provedores, conferidas em out/2026
-- (tier padrao/short-context <=200k). Confira periodicamente e ajuste com UPDATE: cinco dos nove
-- precos daqui ficaram ERRADOS, todos para cima, por tres meses sem ninguem notar — nao ha guarda
-- que pegue isso, e um deles so estava errado porque o comentario APOSTAVA num aumento futuro que
-- nao veio (ver supabase/migrations/2026-10-catalogo-de-modelos-e-precos.sql).
-- Atualizar preco = UPDATE aqui (nao mexe no codigo, nao precisa deploy). BYOK: o pesquisador pode
-- sobrescrever com a tarifa dele em "Minha Conta" (localStorage), e isso vence esta referencia.
create table if not exists public.ai_prices (
  provider       text not null,   -- gemini | openai | anthropic
  model          text not null,   -- id do modelo (bate com AI_PROVIDERS no front-end)
  input_usd_1m   numeric not null default 0,   -- US$ por 1.000.000 de tokens de ENTRADA
  output_usd_1m  numeric not null default 0,   -- US$ por 1.000.000 de tokens de SAIDA
  updated_at     timestamptz not null default now(),
  primary key (provider, model)
);
alter table public.ai_prices enable row level security;
drop policy if exists ai_prices_read on public.ai_prices;
create policy ai_prices_read on public.ai_prices for select using (true);
-- seed inicial (idempotente: on conflict DO NOTHING preserva correcoes feitas depois via UPDATE).
insert into public.ai_prices (provider, model, input_usd_1m, output_usd_1m) values
  -- catálogo atual (bate com AI_PROVIDERS no front)
  ('anthropic', 'claude-haiku-5-5',        0.10,  0.50),
  ('anthropic', 'claude-sonnet-5-5',       2.00, 10.00),   -- padrão
  ('anthropic', 'claude-opus-5-5',         4.00, 20.00),
  ('openai',    'gpt-6-luna',              0.10,  0.50),
  ('openai',    'gpt-6.1-terra',           1.00,  5.00),   -- padrão
  ('openai',    'gpt-6.2-sol',             2.00, 10.00),
  ('gemini',    'gemini-4-hydrogen',       1.50,  7.50),
  ('gemini',    'gemini-4-neon',           3.00, 15.00),   -- padrão
  ('gemini',    'gemini-4-carbon',         4.00, 20.00),
  -- legado (fora do catálogo do front, mantidos p/ configs antigas salvas no navegador)
  ('gemini',    'gemini-3.5-flash',        0.75,  3.75),   -- depreciado 08/10/2026: roteia p/ 3.6-flash
  ('gemini',    'gemini-3.8-flash',        0.75,  3.75),   -- próximo Flash, já precificado
  ('gemini',    'gemini-3.1-flash-lite',   0.25,  1.50),
  ('gemini',    'gemini-3.6-flash',        0.75,  3.75),   -- (sobe p/ 1.50/7.50 em 01/01/2027)
  ('gemini',    'gemini-4-argon',          4.00, 20.00),   -- depreciado 15/12/2026: roteia p/ 4-carbon
  ('openai',    'gpt-6.1-sol',             2.00, 10.00),   -- mesma tarifa do 6.2-sol
  ('gemini',    'gemini-3.1-pro-preview',  2.00, 12.00),
  ('anthropic', 'claude-haiku-4-5',        1.00,  5.00),
  ('anthropic', 'claude-sonnet-5',         2.00, 10.00),
  ('anthropic', 'claude-sonnet-4-6',       3.00, 15.00),
  ('anthropic', 'claude-opus-4-8',         5.00, 25.00),
  ('openai',    'gpt-5.6-luna',            0.20,  1.20),
  ('openai',    'gpt-5.6-terra',           2.00, 12.00),
  ('openai',    'gpt-5.6-sol',             4.00, 20.00),
  ('openai',    'gpt-5.4-mini',            0.75,  4.50),
  ('openai',    'gpt-5.4',                 2.50, 15.00),
  ('openai',    'gpt-5.5',                 5.00, 30.00)
on conflict (provider, model) do nothing;

-- ---------- limpeza de memos orfaos no proprio banco ----------
-- memos.target_id nao tem FK (aponta pra tabelas diferentes conforme o scope), entao o
-- Postgres nao limpa sozinho. Os stores do cliente ja limpam nos fluxos do app, mas as
-- CASCATAS do proprio banco (ex.: deletar documento apaga codings em cascata) deixavam
-- orfaos os memos de coding/subcodigo. Triggers AFTER DELETE cobrem tudo, inclusive as
-- linhas apagadas por cascade.
create or replace function public.memos_gc()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  -- WITH the project (dec/2026): the only index of memos is the unique (project_id, scope, target_id),
  -- and without project_id this delete scanned the whole table (every project) once per deleted
  -- row: clearing a 15k-coding project was 15k full scans. Same rows: a memo lives in its target's
  -- project (trg_project_id_guard keeps both from moving).
  delete from public.memos where project_id = old.project_id and scope = TG_ARGV[0] and target_id = old.id;
  return old;
end; $$;
revoke execute on function public.memos_gc() from public, anon, authenticated;
drop trigger if exists trg_memos_gc_documents on public.documents;
create trigger trg_memos_gc_documents after delete on public.documents
  for each row execute function public.memos_gc('document');
drop trigger if exists trg_memos_gc_codes on public.codes;
create trigger trg_memos_gc_codes after delete on public.codes
  for each row execute function public.memos_gc('code');
drop trigger if exists trg_memos_gc_codings on public.codings;
create trigger trg_memos_gc_codings after delete on public.codings
  for each row execute function public.memos_gc('coding');

-- tirar um membro do projeto tira junto a distribuicao dele (assignments.user_id e um uuid
-- solto, sem FK para members -- entao a limpeza nao vem de cascade).
create or replace function public.assignments_gc()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  delete from public.assignments where project_id = old.project_id and user_id = old.user_id;
  return old;
end; $$;
revoke execute on function public.assignments_gc() from public, anon, authenticated;
drop trigger if exists trg_assignments_gc on public.members;
create trigger trg_assignments_gc after delete on public.members
  for each row execute function public.assignments_gc();

-- ---------- DIAGNOSTICO DO SERVIDOR (assistente "Conectar ao meu servidor", out/2026) ----------
-- O assistente chama esta funcao com a chave PUBLICA, antes de qualquer login, para dizer a quem
-- montou o proprio Supabase se o banco esta completo. Devolve so FORMA, nunca dado: a versao do
-- schema, se os dois buckets existem e se as duas tabelas estao na publicacao do realtime.
-- ---------- Segurança e integridade de sessão e gabarito ----------
-- Entradas do navegador são declarações do participante. Eventos de gestão vêm dos RPCs.
create or replace function public.activity_client_guard()
returns trigger language plpgsql set search_path = public as $$
declare v_role text; v_name text; v_act text; v_may boolean;
begin
  if current_user <> 'authenticated' then return new; end if;
  select m.role, m.display_name into v_role, v_name from public.members m
    where m.project_id = new.project_id and m.user_id = auth.uid();
  if v_role is null or new.server_verified then
    raise exception 'Evento de atividade não autorizado' using errcode = '42501';
  end if;
  if jsonb_typeof(new.detail) is distinct from 'object' or octet_length(new.detail::text) > 65536 then
    raise exception 'Detalhe de atividade inválido' using errcode = '23514';
  end if;
  -- Importação por admin preserva carimbo e autoria de origem, marcados como declarados.
  if new.actor is null and v_role = 'admin' then
    new.created_at := statement_timestamp();
    return new;
  end if;
  -- THE INDIVIDUAL ACTIONS (Dec 2026, src/dados/acoes-individuais.js) follow the capability of the gesture they
  -- tell, not the role: whoever may do it may record it. Undoing one is recorded under the same rule as doing it.
  -- `coding_added` and `value_set` are read back from their own rows, so they only exist here as something undone.
  v_act := case when new.op = 'action_undone' then new.detail->>'undoes' else new.op end;
  v_may := case
    when v_act in ('document_added','document_renamed') then public.role_can(new.project_id, 'add_docs')
    when v_act in ('code_created','code_renamed','code_moved') then public.role_can(new.project_id, 'edit_codes')
    when v_act in ('coding_changed','coding_removed','value_changed','value_cleared')
      or (new.op = 'action_undone' and v_act in ('coding_added','value_set'))
      then public.role_can(new.project_id, 'code') and (new.layer is distinct from 'final' or v_role = 'admin')
    when v_act in ('note_written','note_removed')
      then public.role_can(new.project_id, 'comment') or public.role_can(new.project_id, 'edit_code_memos')
    when v_act in ('code_redaction','category_created','category_edited') then v_role = 'admin'
  end;   -- null: not one of them, and the list of operations below decides
  if new.actor is distinct from auth.uid() or new.target_kind = 'member' or v_may is false
     or (v_may is null and (new.op not in ('trail_started','export','import','merge_file','codes_merged','code_split',
       'code_deleted','document_deleted','category_deleted','project_cleared','text_edited',
       'bulk_coding','reconcile','snapshot_created','snapshot_restored',
       'graph_created','graph_renamed','graph_deleted')
     -- the connection canvases follow the capability, not the role: a viewer to whom the project gave
     -- edit_codes creates a canvas, and their event must not come back as a refused write
     or (v_role = 'viewer' and new.op not in ('trail_started','export','graph_created','graph_renamed','graph_deleted'))
     or (new.op in ('graph_created','graph_renamed','graph_deleted')
         and public.role_can(new.project_id, 'edit_codes') is not true)
     or (v_role <> 'admin' and new.op in ('code_deleted','document_deleted','category_deleted',
       'project_cleared','text_edited','reconcile','snapshot_created','snapshot_restored'))
     or (new.op = 'bulk_coding' and (
       coalesce(new.detail->>'screen','') not in ('repeat','ai_codes','ai_values','ai_organize')
       or (new.detail->>'screen' <> 'repeat' and (
         public.can_use_ai(new.project_id) is not true
         or public.role_can(new.project_id, 'use_ai') is not true)))))) then
    raise exception 'Evento de atividade não autorizado' using errcode = '42501';
  end if;
  new.actor_name := v_name;
  new.at := statement_timestamp();
  new.created_at := new.at;
  return new;
end; $$;
revoke execute on function public.activity_client_guard() from public, anon, authenticated;
drop trigger if exists trg_activity_client_guard on public.activity;
create trigger trg_activity_client_guard before insert on public.activity
  for each row execute function public.activity_client_guard();

-- Evidência opcional de uma conexão pertence ao mesmo projeto.
do $$ begin
  if not exists (select 1 from pg_constraint where conrelid = 'public.links'::regclass
                 and conname = 'links_evidence_project_fkey') then
    create unique index if not exists codings_id_project_uniq on public.codings (id, project_id);
    alter table public.links add constraint links_evidence_project_fkey
      foreign key (evidence_coding_id, project_id) references public.codings (id, project_id)
      on delete set null (evidence_coding_id) not valid;
    update public.links l set evidence_coding_id = null
      from public.codings c where c.id = l.evidence_coding_id and c.project_id <> l.project_id;
    alter table public.links validate constraint links_evidence_project_fkey;
  end if;
end $$;

-- Um gabarito de categoria por documento. NULL mantém a unicidade individual existente.
do $$ begin
  if to_regclass('public.doc_values_final_uniq') is null then
    lock table public.doc_values in access exclusive mode;
    alter table public.doc_values add column if not exists final_slot boolean
      generated always as (case when layer = 'final' then true end) stored;
    delete from public.doc_values v using (
      select id, row_number() over (
        partition by document_id, category_id order by updated_at desc, id desc
      ) as rn from public.doc_values where layer = 'final'
    ) duplicates where v.id = duplicates.id and duplicates.rn > 1;
    create unique index if not exists doc_values_final_uniq
      on public.doc_values (document_id, category_id, final_slot);
  end if;
end $$;

-- No uniqueness for gabarito SPANS (decided 14/dec/2026). In an INDIVIDUAL project the final layer
-- holds each person's work, and importing a .qualilab writes one final row per surviving coding:
-- different coders on the same span AND the same coder twice (collapseCodingsForIndividual merges
-- layers, not repetitions; 132 such pairs in a real file). Two unique indexes were tried and dropped
-- before reaching the public Supabase: 1.4.113's, without the author (it merged coders), and one per
-- author (it merged the same coder twice: qdpx_atlas.spec, scenario G). A server that got either one
-- has it dropped here, and no row is touched.
drop index if exists public.codings_final_span_uniq;
drop index if exists public.codings_final_author_span_uniq;

-- Espelho montado e guardado direto no servidor (dez/2026): evita baixar todas as tabelas para o
-- navegador e subir o JSON de volta ao Storage (~5 s -> centenas de ms). Mesmo formato do retrato
-- montado pelo cliente (`snapshotPayload({ ...buildQualilabDb(), assignments })`). Somente admin.
create or replace function public.create_project_snapshot(
  p_project    uuid,
  p_reason     text default 'manual',
  p_before     text default null,
  p_label      text default null,
  p_actor_name text default null
) returns public.snapshots
language plpgsql security definer set search_path = public as $$
declare
  v_uid    uuid := auth.uid();
  v_proj   public.projects%rowtype;
  v_reason text := coalesce(p_reason, 'manual');
  v_label  text := left(nullif(btrim(coalesce(p_label, '')), ''), 120);
  v_before text := case when coalesce(p_reason, 'manual') = 'auto' then nullif(btrim(coalesce(p_before, '')), '') else null end;
  v_actor  text;
  v_docs   jsonb;
  v_cats   jsonb;
  v_codes  jsonb;
  v_vals   jsonb;
  v_cods   jsonb;
  v_memos  jsonb;
  v_ia_res jsonb;
  v_ia_mem jsonb;
  v_rels   jsonb;
  v_links  jsonb;
  v_dis    jsonb;
  v_graphs jsonb;
  v_gnodes jsonb;
  v_assign jsonb;
  v_payload jsonb;
  v_counts  jsonb;
  v_row    public.snapshots%rowtype;
begin
  if v_uid is null or not public.is_admin(p_project) then
    raise exception 'only admins can snapshot' using errcode = '42501';
  end if;
  if v_reason not in ('manual', 'auto') then
    raise exception 'invalid snapshot reason' using errcode = '23514';
  end if;
  select * into v_proj from public.projects where id = p_project;
  if not found then
    raise exception 'project not found' using errcode = '42501';
  end if;
  select nullif(btrim(display_name), '') into v_actor
    from public.members where project_id = p_project and user_id = v_uid;
  v_actor := coalesce(v_actor, nullif(btrim(coalesce(p_actor_name, '')), ''), 'anonimo');

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', d.id, 'name', d.name, 'content', d.content, 'created_at', d.created_at, 'has_pdf', d.has_pdf
  ) order by d.created_at, d.name, d.id), '[]'::jsonb)
    into v_docs from public.documents d where d.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', c.id, 'position', c.position, 'name', c.name, 'kind', c.kind,
    'options', coalesce(c.options, '[]'::jsonb), 'description', coalesce(c.description, ''), 'color', coalesce(c.color, 0)
  ) order by c.position, c.id), '[]'::jsonb)
    into v_cats from public.categories c where c.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', c.id, 'position', c.position, 'parent_id', c.parent_id, 'name', c.name,
    'hue', c.hue, 'depth', c.depth, 'hue_deg', c.hue_deg, 'sat', c.sat,
    'is_redaction', c.is_redaction, 'pos_x', c.pos_x, 'pos_y', c.pos_y
  ) order by c.depth, c.position, c.id), '[]'::jsonb)
    into v_codes from public.codes c where c.project_id = p_project;

  select coalesce(jsonb_agg(
    jsonb_build_object(
      'id', v.id, 'document_id', v.document_id, 'category_id', v.category_id, 'value', v.value,
      'set_by', v.set_by, 'author_name', coalesce(v.author_name, 'anonimo'),
      'layer', coalesce(v.layer, 'individual'), 'updated_at', v.updated_at
    )
    || case when v.ai_value is not null then jsonb_build_object('ai_value', v.ai_value) else '{}'::jsonb end
    || case when v.restored_by is not null then jsonb_build_object('restored_by', v.restored_by) else '{}'::jsonb end
    || case when v.restored_by_name is not null then jsonb_build_object('restored_by_name', v.restored_by_name) else '{}'::jsonb end
    order by v.document_id, v.category_id, v.id), '[]'::jsonb)
    into v_vals from public.doc_values v where v.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', k.id, 'document_id', k.document_id, 'code_id', k.code_id,
    'span_start', k.span_start, 'span_end', k.span_end, 'quote', k.quote,
    'layer', coalesce(k.layer, 'individual'), 'created_by', k.created_by,
    'author_name', coalesce(k.author_name, 'anonimo'), 'created_at', k.created_at,
    'pdf_region', k.pdf_region, 'source', coalesce(k.source, 'manual')
  ) order by k.document_id, k.span_start, k.span_end, k.created_at, k.id), '[]'::jsonb)
    into v_cods from public.codings k where k.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', m.id, 'scope', m.scope,
    'target_id', case when m.scope in ('project','ai_context','ai_instructions','ai_stance','ai_stance_text','ai_include_cats','ai_inject','cloud_stopwords')
                      then 'file-project' else m.target_id::text end,
    'content', m.content, 'label', coalesce(m.label, ''),
    'author_name', coalesce(m.author_name, 'anonimo'), 'updated_at', m.updated_at
  ) order by m.updated_at, m.id), '[]'::jsonb)
    into v_memos from public.memos m where m.project_id = p_project;

  select coalesce(jsonb_agg(
    jsonb_build_object(
      'id', r.id, 'scope', r.scope, 'mode_label', r.mode_label, 'result', r.result,
      'created_by', r.created_by, 'author_name', coalesce(r.author_name, 'anonimo'),
      'created_at', r.created_at, 'layer', coalesce(r.layer, 'individual')
    )
    || case when r.restored_by is not null then jsonb_build_object('restored_by', r.restored_by) else '{}'::jsonb end
    || case when r.restored_by_name is not null then jsonb_build_object('restored_by_name', r.restored_by_name) else '{}'::jsonb end
    order by r.created_at, r.id), '[]'::jsonb)
    into v_ia_res from public.ia_results r where r.project_id = p_project;

  select coalesce(jsonb_agg(
    jsonb_build_object(
      'id', m.id, 'content', m.content, 'reason', coalesce(m.reason, ''),
      'source', coalesce(m.source, 'ai'), 'active', m.active, 'ai_model', coalesce(m.ai_model, ''),
      'mode_label', coalesce(m.mode_label, ''), 'created_by', m.created_by,
      'author_name', coalesce(m.author_name, 'anonimo'), 'created_at', m.created_at,
      'layer', coalesce(m.layer, 'individual')
    )
    || case when m.restored_by is not null then jsonb_build_object('restored_by', m.restored_by) else '{}'::jsonb end
    || case when m.restored_by_name is not null then jsonb_build_object('restored_by_name', m.restored_by_name) else '{}'::jsonb end
    order by m.created_at, m.id), '[]'::jsonb)
    into v_ia_mem from public.ia_memory m where m.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', r.id, 'name', r.name, 'direction', r.direction
  ) order by r.created_at, r.id), '[]'::jsonb)
    into v_rels from public.link_relations r where r.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', l.id, 'relation_id', l.relation_id, 'origin_kind', l.origin_kind, 'origin_id', l.origin_id,
    'target_kind', l.target_kind, 'target_id', l.target_id, 'comment', coalesce(l.comment, ''),
    'color', l.color, 'evidence_coding_id', l.evidence_coding_id, 'created_by', l.created_by,
    'author_name', coalesce(l.author_name, 'anonimo'), 'created_at', l.created_at
  ) order by l.created_at, l.id), '[]'::jsonb)
    into v_links from public.links l where l.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', d.id, 'document_id', d.document_id, 'code_id', d.code_id,
    'span_start', d.span_start, 'span_end', d.span_end, 'quote', coalesce(d.quote, ''),
    'created_by', d.created_by, 'author_name', coalesce(d.author_name, 'anonimo'),
    'created_at', d.created_at, 'reason', d.reason
  ) order by d.created_at, d.id), '[]'::jsonb)
    into v_dis from public.coding_disagreements d where d.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'id', g.id, 'name', g.name, 'position', g.position, 'created_by', g.created_by,
    'author_name', coalesce(g.author_name, 'anonimo'), 'created_at', g.created_at
  ) order by g.position, g.id), '[]'::jsonb)
    into v_graphs from public.link_graphs g where g.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'graph_id', n.graph_id, 'node_kind', n.node_kind, 'node_id', n.node_id, 'x', n.x, 'y', n.y
  ) order by n.graph_id, n.id), '[]'::jsonb)
    into v_gnodes from public.link_graph_nodes n where n.project_id = p_project;

  select coalesce(jsonb_agg(jsonb_build_object(
    'document_id', a.document_id, 'user_id', a.user_id
  ) order by a.document_id, a.user_id), '[]'::jsonb)
    into v_assign from public.assignments a where a.project_id = p_project;

  v_payload := jsonb_build_object(
    '_meta', jsonb_build_object(
      'id', 'file-project',
      'name', coalesce(v_proj.name, 'Projeto'),
      'code', 'FILE',
      'mode', coalesce(v_proj.mode, 'individual'),
      'displayName', v_actor,
      'restrict_ai', coalesce(v_proj.restrict_ai, 'none'),
      'ai_ever_enabled', coalesce(v_proj.ai_ever_enabled, false)
    ),
    'documents', v_docs,
    'categories', v_cats,
    'doc_values', v_vals,
    'codes', v_codes,
    'codings', v_cods,
    'memos', v_memos,
    'ia_results', v_ia_res,
    'ia_memory', v_ia_mem,
    'link_relations', v_rels,
    'links', v_links,
    'disagreements', v_dis,
    'link_graphs', v_graphs,
    'link_graph_nodes', v_gnodes,
    'assignments', v_assign
  );

  v_counts := jsonb_build_object(
    'documents', jsonb_array_length(v_docs),
    'categories', jsonb_array_length(v_cats),
    'codes', jsonb_array_length(v_codes),
    'codings', jsonb_array_length(v_cods),
    'memos', jsonb_array_length(v_memos)
  ) || case when jsonb_array_length(v_assign) > 0
       then jsonb_build_object('assignments', jsonb_array_length(v_assign))
       else '{}'::jsonb end;

  insert into public.snapshots (id, project_id, at, reason, before, label, size, counts, created_by, actor_name)
  values (gen_random_uuid(), p_project, now(), v_reason, v_before, v_label, octet_length(v_payload::text), v_counts, v_uid, v_actor)
  returning * into v_row;

  insert into public.snapshot_payloads (snapshot_id, project_id, payload)
  values (v_row.id, p_project, v_payload);

  return v_row;
end;
$$;
revoke execute on function public.create_project_snapshot(uuid, text, text, text, text) from public, anon;
grant execute on function public.create_project_snapshot(uuid, text, text, text, text) to authenticated;

-- Renomear uma opcao de categoria levando todas as respostas junto (dez/2026).
-- Somente admin: em projeto coletivo, um pesquisador nao pode alterar linhas de doc_values de
-- colegas via RLS, entao renomear no app deixaria a grafia antiga nas respostas dos outros e
-- criaria divergencia falsa na Reconciliacao. Atualiza options preservando a ordem, atualiza
-- value e ai_value (preservando proveniencia de IA) em todas as camadas, sem mexer em updated_at.
create or replace function public.rename_category_option(
  p_category uuid,
  p_old      text,
  p_new      text
) returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  v_uid     uuid := auth.uid();
  v_cat     public.categories%rowtype;
  v_old     text := coalesce(p_old, '');
  v_new     text := btrim(coalesce(p_new, ''));
  v_opts    jsonb;
  v_updated integer := 0;
begin
  select * into v_cat from public.categories where id = p_category;
  if not found or v_uid is null or not public.is_admin(v_cat.project_id) then
    raise exception 'only admins can rename category options' using errcode = '42501';
  end if;
  if v_old = '' or v_new = '' or v_old = v_new
     or v_old in ('Não informado', 'Outros') or v_new in ('Não informado', 'Outros') then
    raise exception 'invalid category option rename' using errcode = '22023';
  end if;
  if not exists (select 1 from jsonb_array_elements_text(coalesce(v_cat.options, '[]'::jsonb)) x(val) where x.val = v_old) then
    raise exception 'option not found' using errcode = '22023';
  end if;
  if exists (select 1 from jsonb_array_elements_text(coalesce(v_cat.options, '[]'::jsonb)) x(val) where x.val = v_new) then
    raise exception 'option already exists' using errcode = '23505';
  end if;

  select coalesce(jsonb_agg(to_jsonb(case when val = v_old then v_new else val end) order by ord), '[]'::jsonb)
    into v_opts
    from jsonb_array_elements_text(coalesce(v_cat.options, '[]'::jsonb)) with ordinality as e(val, ord);

  update public.categories set options = v_opts where id = p_category;

  if v_cat.kind = 'checkbox' then
    update public.doc_values dv
       set value = case when v_old = any(string_to_array(dv.value, ' | ')) then (
             select string_agg(part, ' | ' order by first_ord)
               from (
                 select case when part = v_old then v_new else part end as part, min(ord) as first_ord
                   from unnest(string_to_array(dv.value, ' | ')) with ordinality as u(part, ord)
                  group by case when part = v_old then v_new else part end
               ) s
           ) else dv.value end,
           ai_value = case when dv.ai_value is not null and v_old = any(string_to_array(dv.ai_value, ' | ')) then (
             select string_agg(part, ' | ' order by first_ord)
               from (
                 select case when part = v_old then v_new else part end as part, min(ord) as first_ord
                   from unnest(string_to_array(dv.ai_value, ' | ')) with ordinality as u(part, ord)
                  group by case when part = v_old then v_new else part end
               ) s
           ) else dv.ai_value end
     where dv.project_id = v_cat.project_id
       and dv.category_id = p_category
       and (v_old = any(string_to_array(dv.value, ' | '))
            or (dv.ai_value is not null and v_old = any(string_to_array(dv.ai_value, ' | '))));
  else
    update public.doc_values dv
       set value = case when dv.value = v_old then v_new else dv.value end,
           ai_value = case when dv.ai_value = v_old then v_new else dv.ai_value end
     where dv.project_id = v_cat.project_id
       and dv.category_id = p_category
       and (dv.value = v_old or dv.ai_value = v_old);
  end if;
  get diagnostics v_updated = row_count;

  perform public.log_activity(
    v_cat.project_id, 'category_edited', 'category', p_category, v_cat.name, null,
    jsonb_build_object('fields', jsonb_build_array('options'), 'renamed_option', jsonb_build_object('from', v_old, 'to', v_new), 'updated', v_updated)
  );

  return jsonb_build_object('options', v_opts, 'updated', v_updated);
end;
$$;
revoke execute on function public.rename_category_option(uuid, text, text) from public, anon;
grant execute on function public.rename_category_option(uuid, text, text) to authenticated;

-- A VERSAO e o numero que o app compara com QUALILAB_SCHEMA_VERSION (src/base/config.js). Mudou o
-- banco de um jeito que o app novo PRECISA (tabela, coluna, funcao que ele chama)? Suba os dois no
-- mesmo commit; tests/diagnostico_servidor.test.mjs confere que o numero daqui, o da migracao e o
-- do app batem. Sem isso, com varios servidores de instituicao, cada versao nova do app quebraria
-- em silencio os que ninguem atualizou; com isso o app diz "seu servidor precisa de atualizacao",
-- e atualizar e rodar este arquivo de novo (ele e idempotente).
-- security definer: storage.buckets nao e legivel pela chave publica, e o que sai daqui e booleano.
create or replace function public.qualilab_server_check()
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'schema_version', 11,
    'buckets', jsonb_build_object(
      'pdfs',      exists (select 1 from storage.buckets where id = 'pdfs'),
      'snapshots', exists (select 1 from storage.buckets where id = 'snapshots')),
    'realtime', jsonb_build_object(
      'codings',    exists (select 1 from pg_publication_tables
                            where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'codings'),
      'doc_values', exists (select 1 from pg_publication_tables
                            where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'doc_values'))
  );
$$;
revoke execute on function public.qualilab_server_check() from public;
grant execute on function public.qualilab_server_check() to anon, authenticated;


-- ---------- GRANTS de tabela (issue #7 — portabilidade/autocontencao) ----------
-- FICAM NO FIM DE PROPOSITO: referenciam TODAS as tabelas (memos/ia_results/ia_memory/
-- ai_prices sao criadas acima), entao rodar o schema.sql inteiro num banco NOVO nao falha
-- com "relation does not exist". GRANT e RLS sao camadas ORTOGONAIS: o grant nao enfraquece
-- a RLS (que decide linha a linha). No Supabase hospedado o ALTER DEFAULT PRIVILEGES do
-- bootstrap ja concede ALL a anon/authenticated; este bloco torna o schema AUTOCONTIDO
-- para stacks novas / self-hosted onde esse mecanismo nao existe.
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on
  public.members, public.documents, public.categories,
  public.doc_values, public.codes, public.codings, public.assignments,
  public.memos, public.ia_results, public.ia_memory
  to authenticated;
-- projects: read only, and without the code, which my_projects and join_project hand to the admin alone. Nobody writes
-- here directly either (there never was a policy for it). By column, so a column added later has to pass through here.
revoke all on public.projects from anon, authenticated;
do $$ begin
  execute (select format('grant select (%s) on public.projects to anon, authenticated', string_agg(quote_ident(column_name), ', ' order by ordinal_position))
    from information_schema.columns where table_schema = 'public' and table_name = 'projects' and column_name <> 'code');
end $$;
-- activity (trilha de auditoria) fica FORA desta lista de proposito: e append-only, e o grant dela
-- (so select+insert) e dado logo depois do create, na secao da trilha. `snapshots` idem: sem
-- update (select+insert+delete), grant dado na secao do espelhar base.
-- ai_prices: leitura publica (preco de lista nao e segredo); escrita so service_role.
-- O ALTER DEFAULT PRIVILEGES abaixo roda DEPOIS do create de ai_prices, entao NAO concede
-- escrita a ela (default privileges so valem para tabelas criadas APOS o statement).
grant select on public.ai_prices to anon, authenticated;
-- join_attempts NAO recebe grant direto: so a RPC security-definer join_project a toca.
-- project_invites idem: so create_invite/list_invites/revoke_invite/join_project a tocam.
-- member_exits the same: a trigger writes it and admission_role reads it.
-- Alinha tabelas FUTURAS (proximas migracoes) ao mesmo contrato (idempotente).
alter default privileges in schema public
  grant select, insert, update, delete on tables to authenticated;
