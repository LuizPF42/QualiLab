<p align="center"><b>Português</b> · <a href="DEVELOPERS.en.md">English</a> · <a href="DEVELOPERS.es.md">Español</a></p>

# Para quem programa

Referência técnica do QualiLab, para quem quer montar a nuvem à mão, publicar a própria cópia, ler um `.qualilab` em código ou contribuir. Para usar o programa, veja o [README](../README.md) e o [manual](MANUAL.md).

- [Configurar a nuvem à mão](#configurar-a-nuvem-à-mão)
- [Estrutura do arquivo `.qualilab`](#estrutura-do-arquivo-qualilab)
- [Conformidade com o REFI-QDA](#conformidade-com-o-refi-qda)
- [Segurança e integridade](#segurança-e-integridade)
- [Arquitetura e testes](#arquitetura-e-testes)

## Configurar a nuvem à mão

Para ativar o modo coletivo é necessário um projeto **Supabase** do seu grupo, que pode ser gratuito. O caminho normal é **Criar minha nuvem**, na tela de entrada: o app faz estes passos por você, sem editar arquivo nenhum. Há também um [passo a passo com capturas de tela](https://qualilab.app/manual-pt#criar-nuvem), no manual, da criação da conta até a conexão do app. Esta seção é a referência para quem prefere fazer à mão ou publica a própria cópia do QualiLab.

### 1. Credenciais

Quem usa o app publicado não edita nada: basta informar o endereço e a chave em **Com meu grupo → Entrar → Conectar pelo endereço e chave**, ou abrir o link da equipe. Quem publica a própria cópia pode fixar as credenciais no `index.html` (procure por `let SUPABASE_URL`):

```js
let SUPABASE_URL  = "https://SEU-PROJETO.supabase.co";
let SUPABASE_ANON_KEY = "SUA_ANON_KEY";
```

A `anon key` é pública por design e fica protegida pelas políticas de RLS. Você também pode informá-la em tempo de execução pela pílula do projeto → Onde ficam os dados.

### 2. Banco de dados

Abra o **SQL Editor** do Supabase, cole o conteúdo de [`supabase/schema.sql`](../supabase/schema.sql) e clique em **Run**. O script é idempotente (pode rodar mais de uma vez) e cria todas as tabelas, os buckets de Storage (`pdfs` e `snapshots`), as funções (RPCs — incluindo montagem de espelhos no servidor e renomeação atômica de opções de categoria), os gatilhos de integridade, as políticas de RLS e a configuração de realtime. **Atualizando um projeto já existente?** Basta rodar o `schema.sql` de novo. Por ser idempotente, ele adiciona o que faltar (ex.: a tabela `snapshot_payloads` dos espelhos no servidor ou a função `rename_category_option`) sem mexer nos dados existentes.

### 3. Autenticação

Em **Authentication → Providers**:
- Habilite **Email** para login por e-mail e senha. A **recuperação de senha** ("Esqueci minha senha") é por **código digitado**, como a confirmação de cadastro: o template **Authentication → Emails → Reset Password** precisa mandar só o `{{ .Token }}`. Com o template padrão do Supabase chega um link, que ainda funciona se a URL do app estiver em **Auth → URL Configuration → Redirect URLs** (a mesma entrada `.../**` usada pelo login com Google já serve).

- ⚠️ **Sem SMTP próprio, o Supabase só entrega e-mail a quem é da conta que criou o projeto.** Os demais colegas não recebem código nenhum, e o botão *Send password recovery* do painel usa o mesmo caminho. O manual ensina a definir uma senha provisória: [Quando alguém esquece a senha](https://qualilab.app/manual-pt#senha-esquecida).

- ⚠️ **Atenção ao SMTP embutido do Supabase: são ~2 e-mails por hora, e a cota é do projeto** (medido em jul/2026), **compartilhada entre a confirmação de cadastro e a recuperação de senha**. Ou seja: duas pessoas usando na mesma hora e a terceira não recebe nada. Para uso real, **configure um SMTP próprio** em `Authentication > Emails > SMTP Settings`: aí o limite começa em 30/hora e fica ajustável em `Authentication > Rate Limits`. Serve qualquer serviço com SMTP (Brevo, Resend, AWS SES, Postmark, SendGrid, ZeptoMail); o **Brevo** dispensa domínio próprio, pois verifica um remetente individual.

- **Não** habilite *Allow anonymous sign-ins*: o QualiLab não usa mais modo visitante. Os três fluxos são **arquivo** (no disco), **nuvem** (com login) e **rascunho** (local, temporário).

- **A confirmação de cadastro é por CÓDIGO DIGITADO, não por link** (v1.4.19). O app abre uma tela pedindo o número que chega por e-mail, então o template **Authentication → Emails → Confirm signup** precisa mandar `{{ .Token }}`, e **não** `{{ .ConfirmationURL }}`. Existe porque antivírus de link de caixa corporativa (Safe Links e afins) **abre o link sozinho** e o queima antes do clique da pessoa, o que dava "link inválido ou expirado" a quem nunca tinha clicado.

- ⚠️ **O Supabase só libera a edição de templates com SMTP próprio configurado**: sem ele vale o template padrão deles, que manda um link — ou seja, **configure o SMTP antes do template**, senão a tela do app pede um número que o e-mail não traz. O tamanho do código é do projeto (**Authentication → Providers → Email**, de 6 a 10 dígitos); o app aceita qualquer um deles e não promete quantidade.

- Alternativa: desative **Confirm email** e o cadastro entra direto, sem código nenhum.

### 4. IA (Edge Function `ai-ask`: opcional, só para chave de servidor e fallback de CORS)

O **padrão é BYOK**: cada pesquisador traz a sua chave e o **navegador chama o provedor direto**, sem passar por servidor nenhum. Nesse caminho a função **não é usada**. Faça o deploy dela se você for (a) oferecer uma **chave de servidor** (mantida fora do HTML público), para dar a vários pesquisadores acesso por uma mesma chave, ou (b) dar suporte a endpoints *Personalizado*/*Azure* que não liberem chamadas de navegador (CORS) — aí a função faz o proxy. O **Ollama local** nunca a usa (o servidor do Supabase não alcança o `localhost` do pesquisador).

1. **(Opcional, só se for oferecer uma chave de servidor)** Gere uma chave do provedor: [Gemini](https://aistudio.google.com/apikey) (gratuito), [OpenAI](https://platform.openai.com/api-keys) ou [Anthropic](https://console.anthropic.com/settings/keys). Pule este passo se cada pesquisador for usar a própria chave (BYOK).
2. **Secrets** → em *Edge Functions → Secrets*, adicione `GEMINI_API_KEY` e/ou `OPENAI_API_KEY` e/ou `ANTHROPIC_API_KEY` (configure só o(s) que for usar). Opcional: `GEMINI_MODEL`/`OPENAI_MODEL`/`ANTHROPIC_MODEL` pra trocar o modelo padrão de cada um (`gemini-3.6-flash`/`gpt-6.1-terra`/`claude-sonnet-5-5`) sem reeditar o código. Para a chave de servidor valer, faltam dois passos: o secret `SHARED_KEY_DOMAINS`, com os domínios de e-mail autorizados (vazio, ninguém usa a chave), e `AI_SHARED_KEY = true` no `index.html` da sua cópia. O app publicado em qualilab.app trabalha só com chave pessoal.
3. **Deploy** → em *Edge Functions*, crie/edite a função `ai-ask`, cole o conteúdo de [`supabase/functions/ai-ask/index.ts`](../supabase/functions/ai-ask/index.ts) e clique em **Deploy**. (Sem CLI necessária.)

Sem nenhuma chave configurada, as telas de IA retornam um erro claro; o restante do app funciona normalmente.

**Chave pessoal (BYOK)**. Em **configurar chave**, no cabeçalho, informe a chave e escolha o modelo. A chave é salva no navegador. Ao sair da conta, você pode apagá-la. Para Azure e provedores personalizados, a chave pessoal pode passar pela função `ai-ask` da nuvem conectada, junto com o material da análise, se a chamada direta falhar por erro de rede. Sem nuvem conectada não há segunda tentativa: o app mostra o erro e nada mais é enviado. A função não armazena a chave pessoal. O **Ollama local** dispensa toda esta configuração de servidor (veja [IA: desligada por padrão, e com a sua chave](../README.md#ia-desligada-por-padrão-e-com-a-sua-chave)).

## Estrutura do arquivo `.qualilab`

O formato nativo é **deliberadamente legível por máquina**, e isso é resposta direta à queixa do levantamento contra formatos de projeto fechados que viram silos de dados. Não há binário proprietário, não há esquema secreto, e **não é preciso ter o QualiLab para ler um `.qualilab`**.

São duas formas, escolhidas pelo conteúdo:

- **Sem PDF: JSON puro.** Um projeto só-texto abre em qualquer editor de texto.
- **Com PDF: um zip** com `project.json`, `pdfs/<docId>.pdf` (guardados sem recompressão) e `pdfindex/<docId>.json` (a correspondência trecho ↔ página ↔ retângulo, que é o que faz "ver original", o número de página e o OCR sobreviverem à ida e volta).

A leitura decide pelo **primeiro byte** (`PK` = zip), então arquivos antigos, anteriores ao contêiner, continuam abrindo. O `project.json` tem estas chaves de topo: `_meta`, `documents`, `categories`, `doc_values`, `codes`, `codings`, `memos`, `ia_results`, `ia_memory`, `activity` (o histórico), `link_relations` e `links` (as conexões), `link_graphs` e `link_graph_nodes` (os quadros de conexões) e `disagreements` (as discordâncias); as seis últimas podem faltar em arquivos anteriores a elas. O arquivo em que você trabalha guarda também `snapshots`, os espelhos: eles trazem o texto de antes, inclusive o que foi excluído depois. O arquivo gerado por **exportar** sai sem eles.

O núcleo da estrutura, simplificado (memos, IA, histórico, conexões e discordâncias ficam fora do desenho; um memo se prende ao projeto, a um documento, a um código ou a um trecho pelo par `scope` + `target_id`):

```mermaid
erDiagram
    codes ||--o{ codings : "rotula"
    documents ||--o{ codings : "tem trechos"
    documents ||--o{ doc_values : "recebe respostas"
    categories ||--o{ doc_values : "define"

    codes {
        uuid id
        text name
        uuid parent_id "família"
    }
    codings {
        uuid document_id
        uuid code_id
        int span_start
        int span_end
        text layer "individual ou final"
        text author_name
        text quote "fatia exata de content"
    }
    documents {
        uuid id
        text name
        text content "texto puro"
    }
    doc_values {
        uuid document_id
        uuid category_id
        text value
        text layer
        text author_name
        text ai_value "se veio da IA"
        text restored_by_name "se veio de espelho"
    }
    categories {
        uuid id
        text name
        text kind "select, date, number..."
    }
```

**Tudo se ancora em posição de caractere.** Cada trecho é `(document_id, span_start, span_end)` sobre o `content` do documento, que é texto puro, e o `quote` gravado é exatamente essa fatia. As posições contam unidades UTF-16, como no JavaScript: um emoji ocupa duas. A exceção é o documento cujo texto mudou depois da codificação (um OCR refeito, por exemplo), em que o trecho gravado pode divergir, e o app avisa. É a mesma invariante que o servidor MCP e os testes de censura verificam, e é ela que permite reprocessar o corpus fora do app sem depender de nada proprietário.

### Ler e conferir um `.qualilab` em Python, só com a biblioteca padrão

```python
import json, zipfile

def abrir(caminho):
    with open(caminho, "rb") as f:
        zipado = f.read(2) == b"PK"
    if zipado:
        with zipfile.ZipFile(caminho) as z:
            return json.loads(z.read("project.json"))
    with open(caminho, encoding="utf-8") as f:
        return json.load(f)

db = abrir("meu_projeto.qualilab")
nome = {c["id"]: c["name"] for c in db["codes"]}
texto = {d["id"]: d["content"].encode("utf-16-le") for d in db["documents"]}

def fatia(t):  # as posições contam unidades UTF-16, de 2 bytes cada
    return texto[t["document_id"]][2 * t["span_start"]:2 * t["span_end"]].decode("utf-16-le")

for t in db["codings"]:
    print(nome[t["code_id"]], "|", t["layer"], "|", t["author_name"], "|", t["quote"])

# a promessa: todo quote é a fatia do texto do documento (exceto se o texto mudou após codificar, ex.: OCR refeito)
assert all(t["quote"] == fatia(t) for t in db["codings"])
```

Duas coisas que **não** estão no arquivo, e é bom saber: a **distribuição de documentos** (ela depende de identificadores de usuário que só existem na nuvem) e os **caches derivados**, como o índice da busca semântica, que é refeito quando o corpus muda. E uma que **está**: o `.qualilab` é formato de **trabalho**, então carrega o texto **cru, censura inclusive** — mascarar aqui destruiria dado de forma irreversível. Quem mascara são as saídas do Relatório (Padrão, ATI e W3C) e o que vai para a IA.

## Conformidade com o REFI-QDA

**Declaração de conformidade** (a versão 1.0 do padrão, §6, pede que o software diga a que partes ele reivindica conformidade): o QualiLab **importa e exporta as duas** — *Project exchange* (`.qdpx`) e *Codebook exchange* (`.qdc`). Os pacotes gerados são validados contra o `Project.xsd` oficial (v1.0) por um harness de round-trip mantido no repositório de desenvolvimento. Duas ressalvas honestas, porque conformidade de schema não é compatibilidade: o padrão não tem onde guardar autoria de atributo por pesquisador nem camada de codificação, então o `.qdpx` sempre perde algo em relação ao `.qualilab` (o app diz o quê no momento em que você exporta, e pergunta quais codificações levar); e schema válido não substitui testar na ferramenta de destino real.

## Segurança e integridade

A política de divulgação, o escopo e o que o software **deliberadamente não garante** estão em [`SECURITY.md`](../.github/SECURITY.md). Em termos técnicos, o desenho segue quatro linhas de defesa, todas cobertas por testes automatizados:

- **Autoridade no servidor (Postgres e RLS):** no modo nuvem, a interface não é barreira de segurança. Toda tabela tem RLS ativa com políticas separadas por comando (`SELECT`, `INSERT`, `UPDATE`, `DELETE` — nenhuma política `FOR ALL` de escrita), funções privilegiadas (`SECURITY DEFINER`) rodam com `search_path` fixo e privilégios revogados de `public`/`anon`, e o código de entrada do projeto fica fora do `SELECT` de membros comuns (concessões por coluna em `projects`). Quem é removido da equipe entra em `member_exits` e não volta com o código antigo; convites têm prazo e caem quando o criador deixa de ser administrador; `join_project` limita tentativas por hora.
- **Integridade no próprio banco:** chaves estrangeiras compostas e gatilhos impedem misturar linhas entre projetos diferentes (`trg_project_id_guard`), criar ciclos na árvore de códigos (`codes_acyclic_guard`), remover censura ou alterar cor de raiz sem permissão de administrador (`codes_color_guard`) ou forjar marcas de origem (`origin_marks_guard`). Espelhos no servidor (`snapshot_payloads` e bucket `snapshots`) são legíveis apenas por administradores; ao restaurar um espelho, respostas e registros de IA de colegas voltam sem vínculo de conta e marcados com quem restaurou (`restored_by`), nunca em nome da conta alheia.
- **Censura *fail-closed* e conteúdo hostil:** a censura propaga pela subárvore inteira e falha para o lado seguro — quando a âncora de um trecho censurado diverge do texto do documento, as saídas mascaram ou omitem o documento inteiro em vez de arriscar expor texto em claro; notas analíticas encostadas em faixa censurada ficam fora do ATI, do W3C, do Quadro de evidências e dos envios à IA. Arquivos importados passam por limpeza de caracteres de controle inválidos (como `U+0000`), recusa de nomes reservados (`__proto__`, `constructor`) em identificadores, orçamento máximo de descompressão contra *zip bombs* e escape contra XSS no leitor ATI exportado.
- **Sessão, rede e cadeia de dependências:** cada janela pertence a uma conta (`accountFetch` confere o `sub` do JWT antes de enviar requisições); na `ai-ask`, redirecionamentos que carregariam credenciais são bloqueados e destinos são filtrados contra IPs internos/privados (proteção contra SSRF). O núcleo da interface (Preact + htm), as fontes (`woff2` embutidas) e o formatador do manual (`marked`) viajam dentro do próprio aplicativo com conferência de hash, evitando código de terceiros na origem do app no boot; as bibliotecas sob demanda usam import map com SRI mais conferência de hash do *worker* do `pdf.js` e do `.wasm` do `sql.js`.

## Arquitetura e testes

Sem build, sem bundler, sem framework pesado.

- **UI**: [Preact](https://preactjs.com/) + [htm](https://github.com/developit/htm), **embutidos no `index.html`** (UMD, ~17 KB) — é o que faz o app renderizar sem depender de rede
- **PDF e OCR**: [pdf.js](https://github.com/mozilla/pdf.js) e [tesseract.js](https://github.com/naptha/tesseract.js) (OCR local no navegador)
- **DOCX e planilhas**: [mammoth](https://github.com/mwilliamson/mammoth.js) e [SheetJS](https://sheetjs.com/) (`.xlsx` / `.csv`)
- **QDPX**: [JSZip](https://stuk.github.io/jszip/)
- **Import Taguette (`.sqlite3`)**: [sql.js](https://github.com/sql-js/sql.js) (SQLite compilado para WASM)
- **Busca semântica**: [transformers.js](https://github.com/huggingface/transformers.js) + o modelo de *embeddings* [`paraphrase-multilingual-MiniLM-L12-v2`](https://huggingface.co/Xenova/paraphrase-multilingual-MiniLM-L12-v2) (ONNX, baixado sob demanda e executado **no navegador**; nenhuma chave, nenhuma chamada a servidor de IA)
- **Armazenamento local**: File System Access API + IndexedDB (nativos do navegador)
- **Nuvem** (opcional): [Supabase](https://supabase.com/)
- **Entrega das dependências**: import map com **SRI** (`integrity` por URL), servindo do **jsdelivr** com o `esm.sh` de reserva (a biblioteca de planilhas vem do site do fabricante, sem reserva). O hash cobre o módulo de topo, o *worker* do pdf.js e o `.wasm` do sql.js; os arquivos do OCR (*worker*, WebAssembly e idiomas) e o modelo da busca semântica, que as bibliotecas buscam sozinhas, ficam declaradamente fora. É defesa em profundidade, não garantia.

O **núcleo do front-end (Preact + htm) vem embutido** no próprio `index.html`, então o app abre e chega à tela inicial **mesmo sem rede**. As demais bibliotecas (pdf.js, mammoth, JSZip, sql.js, XLSX, tesseract.js, transformers.js e o supabase-js) são carregadas **por CDN e sob demanda**: cada uma só é buscada quando você usa o recurso que depende dela, e a falta de rede derruba **aquele recurso**, com uma mensagem, em vez do app inteiro.

O `docs/index.html` deste repositório é o **artefato publicado**: um arquivo único, sem bundler, sem npm e sem etapa de compilação do seu lado. Ele é **gerado** a partir de uma fonte modular (mais de uma centena de fragmentos concatenados em bytes, sem transformação nenhuma) mantida no repositório de desenvolvimento.

A seção [Responsabilidade e limites](../README.md#responsabilidade-e-limites) diz que há verificação a cada mudança. A integração contínua (CI) roda em **duas camadas**:

### 1. CI deste repositório público (a cada push)

Você pode inspecionar o `ci.yml` diretamente aqui:

| Verificação | O que ela prova |
|---|---|
| `check_index.py` + `node --check` | invariantes do arquivo único (um só `<script type="module">`, sem BOM, sem aspa tipográfica em atributo, sem `</script>` literal dentro do módulo) e sintaxe do módulo |
| `sri.py` + `sri_selftest.py` | dependências de CDN conferem com o hash declarado no import map (além do autoteste offline do próprio verificador) |
| checagem de credenciais | o app publicado não embute nuvem de dados de desenvolvimento e traz apenas o endereço público que cria nuvens de grupo e conta o uso |

### 2. CI do repositório de desenvolvimento (a cada push, em quatro frentes)

- **Estático, invariantes e funções puras:** confere que `index.html` é a soma binária exata de `src/`, aplica guardas de estrutura, ESLint no módulo montado, paridade dos catálogos de idioma (PT/EN/ES), integridade das fontes embutidas, do `marked` e das páginas estáticas do manual, SRI online e centenas de testes de funções puras — incluindo **testes de propriedade** de censura (o que sai nunca contém trecho censurado), âncoras W3C/ATI, entrada hostil, *zip bombs*, proteção contra SSRF na `ai-ask`, reancoragem de texto editado e diagnóstico do servidor.
- **Banco de dados real (`pgTAP`):** sobe um Postgres limpo, aplica `supabase/schema.sql` **duas vezes** (prova de idempotência) e executa as suítes de contrato do schema, segurança de funções/policies, RLS por papel, codificação cega (incluindo censura e isolamento de IA), integridade entre projetos, espelhos no servidor, trilha de auditoria, convites/remoção e renomeação atômica de opção de categoria.
- **Servidor MCP e pacotes (Linux, Windows e macOS; Node 18 e 24):** confere sincronia do núcleo extraído com o app, exercita o servidor com um cliente MCP oficial (envelope, paginação, censura e recusa de leitura fora da pasta configurada) e valida o empacotamento `.mcpb` e do marketplace.
- **Navegador real (Chromium via Playwright):** dezenas de suítes que dirigem a interface completa — boot sem requisições externas, renderização de todas as telas (incluindo o app público gerado e a interface em espanhol), ausência de nomes não declarados no módulo, XSS no leitor ATI, modo cego, indução de IA, conferência de citações, espelhos e restauração sob falhas simuladas de rede/servidor, escrita otimista, regras por papel, planilhas, PDFs, Zotero e intercâmbio REFI-QDA (`.qdpx`/`.qdc`). O harness de round-trip contra o `Project.xsd` oficial também vive lá e roda sob demanda fora do CI.

Além disso, o código passa periodicamente por **revisão adversarial de modelos de linguagem, a maioria sem participação no desenvolvimento**, à procura de falhas de segurança e de bugs; o que se confirma é corrigido, ou fica registrado como pendência no changelog. As revisões mais recentes incluíram a versão 2.0.0 e foram feitas por Claude Opus 5.6, Kimi K3.1 Pro, ChatGPT 6.3 Astra e Gemini Carbon. Isso não substitui uma auditoria de segurança independente, que o projeto ainda não teve (veja [Responsabilidade e limites](../README.md#responsabilidade-e-limites)).
