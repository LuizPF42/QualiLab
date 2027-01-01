<p align="center"><a href="DEVELOPERS.md">Português</a> · <b>English</b> · <a href="DEVELOPERS.es.md">Español</a></p>

# For developers

QualiLab's technical reference, for those who want to set up the cloud by hand, publish their own copy, read a `.qualilab` from code or contribute. To use the program, see the [README](README.en.md) and the [manual](MANUAL.en.md).

- [Setting up the cloud by hand](#setting-up-the-cloud-by-hand)
- [Inside a `.qualilab` file](#inside-a-qualilab-file)
- [REFI-QDA conformance](#refi-qda-conformance)
- [Security and integrity](#security-and-integrity)
- [Architecture and tests](#architecture-and-tests)

## Setting up the cloud by hand

Enabling collective mode requires a **Supabase** project of your group's, which can be a free one. The normal path is **Create my cloud**, on the entry screen: the app does these steps for you, with no file to edit. There is also a [step-by-step with screenshots](https://qualilab.app/manual-en#criar-nuvem), in the manual, from creating the account to connecting the app. This section is the reference for those who prefer to do it by hand or who publish their own copy of QualiLab.

### 1. Credentials

If you use the published app, there is nothing to edit: just enter the address and the key in **With my group → Sign in → Connect by address and key**, or open the team link. If you publish your own copy, you can set the credentials in the `index.html` (search for `let SUPABASE_URL`):

```js
let SUPABASE_URL  = "https://YOUR-PROJECT.supabase.co";
let SUPABASE_ANON_KEY = "YOUR_ANON_KEY";
```

The `anon key` is public by design and is protected by the RLS policies. You can also provide it at runtime through the project pill → Where the data lives.

### 2. Database

Open the Supabase **SQL Editor**, paste the contents of [`supabase/schema.sql`](../supabase/schema.sql) and click **Run**. The script is idempotent (it can run more than once) and creates all the tables, the Storage buckets (`pdfs` and `snapshots`), the functions (RPCs — including server-side mirrors and atomic attribute-option renaming), the integrity triggers, the RLS policies and the realtime configuration. **Updating an existing project?** Just run `schema.sql` again. Being idempotent, it adds whatever is missing (e.g. the `snapshot_payloads` table for server-side mirrors or the `rename_category_option` function) without touching existing data.

### 3. Authentication

Under **Authentication → Providers**:
- Enable **Email** for e-mail and password login. **Password recovery** ("Forgot my password") uses a **typed code**, like signup confirmation: the **Authentication → Emails → Reset Password** template must send only `{{ .Token }}`. With Supabase's default template a link arrives instead, and it still works if the app's URL is under **Auth → URL Configuration → Redirect URLs** (the same `.../**` entry used by Google login covers it).

- ⚠️ **Without your own SMTP, Supabase only delivers e-mail to people in the account that created the project.** The other colleagues get no code at all, and the dashboard's *Send password recovery* button uses the same route. The manual shows how to set a temporary password: [When someone forgets their password](https://qualilab.app/manual-en#senha-esquecida).

- ⚠️ **Beware Supabase's built-in SMTP: it is ~2 e-mails per hour, and the quota belongs to the project** (measured in Jul/2026), **shared between signup confirmation and password recovery**. In other words: two people using it in the same hour and the third receives nothing. For real use, **configure your own SMTP** under `Authentication > Emails > SMTP Settings`: the limit then starts at 30/hour and becomes adjustable under `Authentication > Rate Limits`. Any SMTP service works (Brevo, Resend, AWS SES, Postmark, SendGrid, ZeptoMail); **Brevo** does not require your own domain, as it verifies an individual sender.

- Do **not** enable *Allow anonymous sign-ins*: QualiLab no longer uses a guest mode. The three flows are **file** (on disk), **cloud** (with login) and **draft** (local, temporary).

- **Signup confirmation is by TYPED CODE, not by link** (v1.4.19). The app opens a screen asking for the number that arrives by e-mail, so the **Authentication → Emails → Confirm signup** template must send `{{ .Token }}`, and **not** `{{ .ConfirmationURL }}`. This exists because corporate-mailbox link scanners (Safe Links and the like) **open the link on their own** and burn it before the person clicks, which produced "invalid or expired link" for people who had never clicked.

- ⚠️ **Supabase only unlocks template editing once your own SMTP is configured**: without it, their default template applies, and it sends a link — so **configure SMTP before the template**, or the app's screen will ask for a number the e-mail does not carry. The code length is a project setting (**Authentication → Providers → Email**, 6 to 10 digits); the app accepts any of them and promises no specific count.

- Alternative: disable **Confirm email** and signups go straight in, with no code at all.

### 4. AI (`ai-ask` Edge Function: optional — server key and CORS fallback only)

The **default is BYOK**: each researcher brings their own key and the **browser calls the provider directly**, passing through no server at all. On that path the function **is not used**. Deploy it only if you are going to (a) offer a **server key** (kept out of the public HTML), to give several researchers access through one shared key, or (b) support *Custom*/*Azure* endpoints that do not allow browser calls (CORS) — in which case the function acts as the proxy. **Local Ollama** never uses it (Supabase's server cannot reach the researcher's `localhost`).

1. **(Optional, only if offering a server key)** Generate a provider key: [Gemini](https://aistudio.google.com/apikey) (free), [OpenAI](https://platform.openai.com/api-keys) or [Anthropic](https://console.anthropic.com/settings/keys). Skip this step if each researcher will use their own key (BYOK).
2. **Secrets** → under *Edge Functions → Secrets*, add `GEMINI_API_KEY` and/or `OPENAI_API_KEY` and/or `ANTHROPIC_API_KEY` (configure only the one(s) you will use). Optional: `GEMINI_MODEL`/`OPENAI_MODEL`/`ANTHROPIC_MODEL` to change each one's default model (`gemini-3.6-flash`/`gpt-6.1-terra`/`claude-sonnet-5-5`) without re-editing the code. For a server key to work, two more steps are required: the `SHARED_KEY_DOMAINS` secret, listing the authorized e-mail domains (empty means nobody may use the key), and `AI_SHARED_KEY = true` in your copy's `index.html`. The app published at qualilab.app works with personal keys only.
3. **Deploy** → under *Edge Functions*, create/edit the `ai-ask` function, paste the contents of [`supabase/functions/ai-ask/index.ts`](../supabase/functions/ai-ask/index.ts) and click **Deploy**. (No CLI needed.)

With no key configured, the AI screens return a clear error; the rest of the app works normally.

**Personal key (BYOK)**. Enter your key and select a model in **set up key**, in the header. The browser stores the key and offers to remove it at sign-out. For Azure and custom providers, a network failure on a direct call can cause the personal key and analysis material to pass through the `ai-ask` function of the connected cloud. With no cloud connected there is no second attempt: the app shows the error and sends nothing else. The function does not store your personal key. **Local Ollama** requires none of this server setup (see [AI: off by default, and with your own key](README.en.md#ai-off-by-default-and-with-your-own-key)).

## Inside a `.qualilab` file

The native format is **deliberately machine-readable**, and that is a direct answer to the survey's complaint about closed project formats that become data silos. There is no proprietary binary, no secret schema, and **you do not need QualiLab to read a `.qualilab`**.

There are two shapes, chosen by content:

- **No PDFs: pure JSON.** A text-only project opens in any text editor.
- **With PDFs: a zip** with `project.json`, `pdfs/<docId>.pdf` (stored without recompression) and `pdfindex/<docId>.json` (the passage ↔ page ↔ rectangle correspondence, which is what makes "view original", the page number and OCR survive the round-trip).

Reading decides by the **first byte** (`PK` = zip), so old files, from before the container, still open. The `project.json` has these top-level keys: `_meta`, `documents`, `categories` (the attributes), `doc_values`, `codes`, `codings`, `memos`, `ia_results`, `ia_memory`, `activity` (the history), `link_relations` and `links` (the connections), `link_graphs` and `link_graph_nodes` (the connections canvases) and `disagreements` (the disagreements); the last six may be missing from files older than them. The file you work in also keeps `snapshots`, the mirrors: they hold the earlier text, including what was deleted since. A file produced by **export** does not carry them.

The core of the structure, simplified (memos, AI, history, connections and disagreements are left out of the drawing; a memo attaches to the project, a document, a code or a passage through the `scope` + `target_id` pair):

```mermaid
erDiagram
    codes ||--o{ codings : "labels"
    documents ||--o{ codings : "has passages"
    documents ||--o{ doc_values : "gets answers"
    categories ||--o{ doc_values : "defines"

    codes {
        uuid id
        text name
        uuid parent_id "family"
    }
    codings {
        uuid document_id
        uuid code_id
        int span_start
        int span_end
        text layer "individual or final"
        text author_name
        text quote "exact slice of content"
    }
    documents {
        uuid id
        text name
        text content "plain text"
    }
    doc_values {
        uuid document_id
        uuid category_id
        text value
        text layer
        text author_name
        text ai_value "if accepted from AI"
        text restored_by_name "if from a mirror"
    }
    categories {
        uuid id
        text name
        text kind "select, date, number..."
    }
```

**Everything anchors on character positions.** Each passage is `(document_id, span_start, span_end)` over the document's `content`, which is plain text, and the stored `quote` is exactly that slice. Positions count UTF-16 units, as in JavaScript: an emoji takes two. The exception is a document whose text changed after it was coded (a redone OCR, for instance), where the stored passage may differ, and the app warns you. It is the same invariant the MCP server and the redaction tests verify, and it is what lets you reprocess the corpus outside the app without depending on anything proprietary.

### Reading and checking a `.qualilab` in Python, with the standard library only

```python
import json, zipfile

def open_project(path):
    with open(path, "rb") as f:
        zipped = f.read(2) == b"PK"
    if zipped:
        with zipfile.ZipFile(path) as z:
            return json.loads(z.read("project.json"))
    with open(path, encoding="utf-8") as f:
        return json.load(f)

db = open_project("my_project.qualilab")
name = {c["id"]: c["name"] for c in db["codes"]}
text = {d["id"]: d["content"].encode("utf-16-le") for d in db["documents"]}

def cut(t):  # positions count UTF-16 units, 2 bytes each
    return text[t["document_id"]][2 * t["span_start"]:2 * t["span_end"]].decode("utf-16-le")

for t in db["codings"]:
    print(name[t["code_id"]], "|", t["layer"], "|", t["author_name"], "|", t["quote"])

# the promise: every quote is the slice of the document's text (except if the text changed after coding, e.g. redone OCR)
assert all(t["quote"] == cut(t) for t in db["codings"])
```

Two things that are **not** in the file, and it is good to know: the **document assignment** (it depends on user identifiers that only exist in the cloud) and the **derived caches**, such as the semantic search index, which is rebuilt when the corpus changes. And one that **is**: the `.qualilab` is a **work** format, so it carries the text **raw, redaction included** — masking here would destroy data irreversibly. The masking happens in the Report outputs (Standard, ATI and W3C) and in what goes to the AI.

## REFI-QDA conformance

**Conformance statement** (version 1.0 of the standard, §6, asks software to state which parts it claims conformance to): QualiLab **imports and exports both** — *Project exchange* (`.qdpx`) and *Codebook exchange* (`.qdc`). The generated packages are validated against the official `Project.xsd` (v1.0) by a round-trip harness kept in the development repository. Two honest caveats, because schema conformance is not compatibility: the standard has nowhere to store per-researcher attribute authorship or coding layers, so the `.qdpx` always loses something relative to the `.qualilab` (the app says what at the moment you export, and asks which codings to take); and a valid schema is no substitute for testing in the actual destination tool.

## Security and integrity

The disclosure policy, the scope and what the software **deliberately does not guarantee** are in [`SECURITY.md`](../.github/SECURITY.md). Technically, the design rests on four lines of defence, all covered by automated tests:

- **Server-side authority (Postgres and RLS):** in cloud mode, the interface is never a security boundary. Every table has RLS enabled with separate per-command policies (`SELECT`, `INSERT`, `UPDATE`, `DELETE` — zero `FOR ALL` write policies), privileged functions (`SECURITY DEFINER`) run with a fixed `search_path` and execution revoked from `public`/`anon`, and the project join code is excluded from regular members' `SELECT` (column-level grants on `projects`). Removed members are recorded in `member_exits` and cannot return with an old code; invites expire and are revoked when their creator leaves the admin role; `join_project` rate-limits attempts per hour.
- **Database-enforced integrity:** composite foreign keys and triggers prevent mixing rows across projects (`trg_project_id_guard`), cycles in the code tree (`codes_acyclic_guard`), unredacting or changing root colours without admin rights (`codes_color_guard`), or forging origin marks (`origin_marks_guard`). Server-side mirrors (`snapshot_payloads` and the `snapshots` bucket) are readable by administrators only; on restore, colleagues' answers and AI records come back unowned and stamped with who restored them (`restored_by`), never written into a colleague's account.
- **Fail-closed redaction and hostile input:** redaction propagates through the entire subtree and fails closed — when a redacted passage's anchor no longer matches the document text, outputs mask or withhold the whole document rather than risking exposure; analytic notes touching a redacted span are excluded from ATI, W3C, the Evidence board and AI requests. Imported files undergo control-character sanitization (such as `U+0000`), rejection of reserved keys (`__proto__`, `constructor`) in IDs, decompression budgets against zip bombs and XSS escaping in the exported ATI reader.
- **Session, network and dependency chain:** one window equals one account (`accountFetch` checks the JWT `sub` before sending requests); in `ai-ask`, credential-bearing redirects are blocked and destinations are filtered against internal/private IPs (SSRF protection). The UI core (Preact + htm), embedded fonts (`woff2`) and the manual renderer (`marked`) ship inside the app itself with hash verification, keeping third-party scripts off the app's origin at boot; on-demand libraries use an import map with SRI plus hash verification for pdf.js's *worker* and sql.js's `.wasm`.

## Architecture and tests

No build, no bundler, no heavyweight framework.

- **UI**: [Preact](https://preactjs.com/) + [htm](https://github.com/developit/htm), **embedded in the `index.html`** (UMD, ~17 KB) — which is what makes the app render without depending on the network
- **PDF and OCR**: [pdf.js](https://github.com/mozilla/pdf.js) and [tesseract.js](https://github.com/naptha/tesseract.js) (local OCR in the browser)
- **DOCX and spreadsheets**: [mammoth](https://github.com/mwilliamson/mammoth.js) and [SheetJS](https://sheetjs.com/) (`.xlsx` / `.csv`)
- **QDPX**: [JSZip](https://stuk.github.io/jszip/)
- **Taguette import (`.sqlite3`)**: [sql.js](https://github.com/sql-js/sql.js) (SQLite compiled to WASM)
- **Semantic search**: [transformers.js](https://github.com/huggingface/transformers.js) + the [`paraphrase-multilingual-MiniLM-L12-v2`](https://huggingface.co/Xenova/paraphrase-multilingual-MiniLM-L12-v2) *embeddings* model (ONNX, downloaded on demand and executed **in the browser**; no key, no call to any AI server)
- **Local storage**: File System Access API + IndexedDB (native to the browser)
- **Cloud** (optional): [Supabase](https://supabase.com/)
- **Dependency delivery**: an import map with **SRI** (`integrity` per URL), served from **jsdelivr** with `esm.sh` as the reserve (the spreadsheet library comes from its maker's site, with no reserve). The hash covers the top-level module, pdf.js's *worker* and sql.js's `.wasm`; the OCR files (*worker*, WebAssembly and languages) and the semantic search model, which the libraries fetch by themselves, are declaredly out. It is defense in depth, not a guarantee.

The **front-end core (Preact + htm) comes embedded** in the `index.html` itself, so the app opens and reaches the entry screen **even with no network**. The remaining libraries (pdf.js, mammoth, JSZip, sql.js, XLSX, tesseract.js, transformers.js and supabase-js) are loaded **from CDNs, on demand**: each one is only fetched when you use the feature that depends on it, and a missing network takes down **that feature**, with a message, instead of the whole app.

The `docs/index.html` in this repository is the **published artifact**: a single file, with no
bundler, no npm and no compile step on your side. It is **generated** from a modular source
(over a hundred fragments concatenated byte-for-byte, with no transformation at all) kept in the
development repository.

The [Responsibility and limits](README.en.md#responsibility-and-limits) section says there is verification on every change. Continuous integration (CI) runs in **two layers**:

### 1. CI in this public repository (on every push)

You can inspect `ci.yml` directly here:

| Check | What it proves |
|---|---|
| `check_index.py` + `node --check` | single-file invariants (one single `<script type="module">`, no BOM, no typographic quotes in attributes, no literal `</script>` inside the module) and module syntax |
| `sri.py` + `sri_selftest.py` | CDN dependencies match the hash declared in the import map (plus an offline self-test of the verifier itself) |
| credentials check | the published app embeds no development data cloud and carries only the public address that creates group clouds and counts usage |

### 2. CI in the development repository (on every push, across four fronts)

- **Static checks, invariants and pure functions:** verifies `index.html` is the exact byte sum of `src/`, runs structure guards, ESLint on the assembled module, i18n catalog parity (PT/EN/ES), integrity checks for embedded fonts, `marked` and static manual pages, online SRI and hundreds of pure-function tests — including **property tests** for redaction (nothing leaving the app contains a redacted span), W3C/ATI anchors, hostile inputs, zip bombs, SSRF filtering in `ai-ask`, text-edit re-anchoring and server diagnostics.
- **Real database (`pgTAP`):** spins up a fresh Postgres instance, applies `supabase/schema.sql` **twice** (proving idempotency) and runs contract suites covering schema, function/policy security, per-role RLS, blind coding (including redaction and AI isolation), cross-project integrity, server-side mirrors, the audit trail, invites/removal and atomic attribute-option renaming.
- **MCP server and packages (Linux, Windows and macOS; Node 18 and 24):** verifies parity between the extracted core and the app, exercises the server with an official MCP client (envelope, pagination, redaction and refusal to read outside the configured folder), and builds/validates the `.mcpb` and marketplace bundles.
- **Real browser (Chromium via Playwright):** dozens of suites driving the full UI — zero external requests at boot, rendering of every screen (including the generated public app and the Spanish UI), zero undeclared names in the module, XSS in the ATI reader, blind mode, AI induction, quote verification, mirrors and restores under simulated server/network failures, optimistic writes, per-role capabilities, spreadsheets, PDFs, Zotero and REFI-QDA exchange (`.qdpx`/`.qdc`). The round-trip harness against the official `Project.xsd` also lives there and runs on demand outside CI.

In addition, the code is periodically put through **adversarial review by language models, most of which take no part in its development**, looking for security flaws and bugs; what is confirmed gets fixed, or is recorded as a pending item in the changelog. The most recent reviews included version 2.0.0 and were done by Claude Opus 5.6, Kimi K3.1 Pro, ChatGPT 6.3 Astra and Gemini Carbon. This does not replace an independent security audit, which the project has not had yet (see [Responsibility and limits](README.en.md#responsibility-and-limits)).
