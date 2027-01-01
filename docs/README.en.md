<p align="center"><a href="../README.md">Português</a> · <b>English</b> · <a href="README.es.md">Español</a></p>

<p align="center">
  <a href="https://qualilab.app"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="../.github/images/logo-escuro.svg">
    <img src="../.github/images/logo-claro.svg" alt="QualiLab QDA" width="360">
  </picture></a><br>
  <b>your own lab for qualitative research</b><br>
  <sub>o seu laboratório de pesquisa qualitativa</sub>
</p>

<p align="center">
  <a href="https://doi.org/10.5281/zenodo.21935682"><img src="https://img.shields.io/badge/DOI-10.5281%2Fzenodo.21935682-1682D4?labelColor=00427A" alt="DOI 10.5281/zenodo.21935682"></a>
  <a href="../LICENSE"><img src="https://img.shields.io/badge/License-MIT-1682D4?labelColor=00427A" alt="License MIT"></a>
  <a href="../CHANGELOG.md"><img src="https://img.shields.io/badge/Version-2.0.0-1682D4?labelColor=00427A" alt="Version 2.0.0"></a>
  <a href="https://qualilab.app/manual-en"><img src="https://img.shields.io/badge/Languages-PT%20·%20EN%20·%20ES-1682D4?labelColor=00427A" alt="Languages PT · EN · ES"></a>
</p>

QualiLab QDA is **free, open-source** qualitative data analysis software (QDA/CAQDAS), an alternative to paid options such as ATLAS.ti, NVivo and MAXQDA. It is friendly to beginners without giving up advanced features. Work alone, on your own computer and even offline, or as a team, in your group’s own cloud. Your data stays under your control, and AI is optional.

Open it in Chrome or Edge, with no installation or subscription, [install it free from the Microsoft Store](https://apps.microsoft.com/detail/9pd7qqgp75g2), or [download `index.html`](https://github.com/LuizPF42/QualiLab/releases/download/stable/index.html) to use it offline.

<p align="center">
  <a href="https://qualilab.app"><b>Open QualiLab</b></a> &nbsp; · &nbsp; <a href="https://apps.microsoft.com/detail/9pd7qqgp75g2"><b>Microsoft Store</b></a> &nbsp; · &nbsp; <a href="https://qualilab.app/manual-en"><b>User manual</b></a> &nbsp; · &nbsp; <a href="https://github.com/LuizPF42/QualiLab-plugin"><b>Plugin (Claude, ChatGPT, Gemini)</b></a>
</p>

<p align="center">
  <img src="manual-img/00-codificar-e-categorias.png" alt="Coding an interview in QualiLab, with the interface in Portuguese: color-coded passages, the code menu open over the selected sentence and, on the right, the answered attributes of the document." align="top"><br>
  <sub>QualiLab in the browser, with menus, codes and attributes (interface in Portuguese).</sub><br>
  <sup>Try it with the corpus above (fictional) in draft mode.</sup>
</p>

| In your research | What you can do |
| --- | --- |
| Qualitative analysis | Combine coded passages, document attributes and analytic memos. |
| Visual analysis and relationships | Connect codes or categories to one another, and visualize frequencies, word clouds, co-occurrences and more. |
| Semantic search | Find words with similar meanings across all your documents. The model runs in your browser, and no text is sent over the internet. |
| Teamwork | Code independently, compare decisions and resolve disagreements. |
| Data privacy and ownership | Work locally or use your group’s own cloud, set up with the security and privacy rules by QualiLab itself. |
| Optional AI, with quotation checks | AI is off by default. If you enable it, choose a model and inspect the prompt. QualiLab checks whether it quoted passages accurately and, when possible, whether it named the correct document. |
| Academic writing | Bring editable tables, quotations with source references, charts and a draft methods section into your paper or thesis. |
| Evidence boards | Show passages that support or challenge an argument and how many you selected from the full set. |
| Open science | Publish interactive supplements, document your analysis and disclose AI use. |
| Portability | Save your project as a `.qualilab` file and exchange data with other tools via QDPX. |

> [!NOTE]
> QualiLab is developed by [**Luiz Pimenta Filho**](https://luizpf42.github.io/) within [**LabDados / FGV Direito SP**](https://direitosp.fgv.br/nucleos-de-pesquisa/laboratorio-dados-pesquisa-empirica-direito-labdados). The code is written with Anthropic’s [**Claude Code**](https://claude.com/claude-code) under the author’s direction and review.
>
> Inspired by **[Taguette](https://www.taguette.org/about.html)**, **[Magnolia](https://www.caledavis.eu/magnolia.html)**, **[QualCoder](https://github.com/ccbogel/qualcoder) (and [Exegete](https://github.com/nicotem/exegete))** and **[OpenQDA](https://openqda.org/)** — projects that deserve your support; credits are [at the end](#credits-reference-and-license).

> [!IMPORTANT]
> Before using real data, check [Where data is stored and your privacy](#where-data-is-stored-and-your-privacy) and the [Responsibility and limits](#responsibility-and-limits) section. QualiLab does not represent FGV’s institutional position, and FGV bears no responsibility for it.

[Transparency](#transparency-and-visibility-for-your-research) · [Features](#what-it-does) · [Privacy](#where-data-is-stored-and-your-privacy) · [Installation](#running-locally) · [Collaboration](#team-and-project) · [AI](#ai-off-by-default-and-with-your-own-key) · [Interoperability](#formats-and-interoperability) · [How to cite](#how-to-cite-qualilab)

---

## Why it exists

A systematic survey of 28 qualitative data analysis tools, published in 2025 by Jan Küster and Karsten D. Wolf (University of Bremen), concludes that **"the current state of CAQDAS is insufficient to fully support open science qualitative research practices"**.

Among the main findings, proprietary software with expensive licenses dominates the field. Most tools offer neither real-time collaboration nor an audit trail of the analysis process. Only **2** have a public security policy. Of those that integrate AI, **none shows users the *prompt*** that precedes each call, and few allow them to use a local model. In the authors’ words, long-established tools **"have evolved into large, complex, heavyweight applications, with at times confusing interfaces".**

QualiLab aims to be as intuitive as possible: load a document, select a passage and start coding, with no prior setup. Its built-in category scheme works alongside passage coding in the same workspace, so you can cross-analyze categories and codes without switching between software and spreadsheets.

QualiLab also aims to strike a balance between individual and collaborative work: a 100% local, offline mode for your own research, with all the essential analysis features, and a dedicated cloud for team projects, with separate coding layers for each researcher, reconciliation, and administrator, member and read-only roles. All of this is built in, so there is no need to exchange files by email or through personal cloud accounts or to perform complicated merges.

> Küster, J.; Wolf, K. D. **The Current State of CAQDAS is Insufficient for Open Science Qualitative Research.** *Electronic Communications of the EASST*, v. 85 (deRSE25), 2025. DOI [10.14279/eceasst.v85.2709](https://doi.org/10.14279/eceasst.v85.2709), CC-BY 4.0 license.

### Where QualiLab stands on that yardstick

The middle column shows how many of the 28 tools met each criterion in 2025 (before QualiLab was created).

| Criterion | Survey (n=28) | QualiLab |
|---|---|---|
| Free license | 12 free, 13 proprietary, 3 unlicensed | ✅ MIT |
| Cost per user/year | €95 to €430 among the proprietary ones | ✅ €0 |
| Runs without technical skill to install | singled out as **the** bottleneck of the field's open software | ✅ it is a URL, with no installation and no build; optional installation (PWA via MS Store), with its own window, an icon on the files and opening by double-click |
| Windows · macOS · Linux · Web | 13 · 12 · 7 · 18 | ✅ all four |
| Full REFI-QDA interoperability | 9 (7 of them proprietary) | ✅ QDPX (validated against the official `Project.xsd`) + QDC, and the export tells you [what the format cannot hold](#interchange-format) |
| Real-time collaboration | 5 | ✅ |
| No mandatory server | 20 offer some form of *on-premise* | ✅ File mode has no server at all; the cloud is your group's, on an account of your own |
| Lossless export for review | "data loss on export makes reproduction impossible" | ✅ the `.qualilab` file is a complete *round-trip* |
| **AI `system prompt` visible to the user** | **0** | ✅ the entire prompt can be read before sending, under **⚙ Configure Prompt**; in Explore with AI, the fixed instructions are shown at the opening, and every query, in the conversation |
| **Editable `system prompt`** | 0 | ✅ stance, instructions, and injected memos |
| Local or self-hosted AI model | 2 | ✅ local Ollama, custom endpoint, Azure |
| AI analysis without passing through the vendor's server | 0 among the proprietary ones | ✅ BYOK — the browser calls the provider directly |
| Code text · PDF | 26 · 6 | ✅ both (in PDF, text **and** region) |
| Code spreadsheet · audio · video · image | 2 · 11 · 12 · 11 | ✅ spreadsheet: imports `.csv` and `.xlsx`, and each row becomes a codable document; it just does not code inside the grid · ❌ audio, video and image: out of scope (below) |
| **Audit trail of the process** | 7 | ✅ since 2.0.0: each individual action, with author and time, next to the project's operations (recorded since 1.4.51), and each person's last ten actions reversible (Keep track ▸ Audit trail); append-only in the cloud, exportable as CSV, summarized in the Report |
| Citation metadata (`CITATION.cff`) | 3 | ✅ |
| Public security policy | 2 | ✅ [`SECURITY.md`](../.github/SECURITY.md) |
| Archived with a DOI (Zenodo) | 4 | ✅ [`10.5281/zenodo.21935682`](https://doi.org/10.5281/zenodo.21935682) |
| Plugin architecture · scripts | 1 · 3 | ½ ☑️ only the [QualiLab Plug-in](https://github.com/LuizPF42/QualiLab-plugin); the rest left out by decision (below) |

**Out of scope.** QualiLab is a **text** analysis tool. Audio, video and images require annotation on a timeline or over pixels, which calls for a different product, not just one more feature. For that, see [QualCoder](https://github.com/ccbogel/qualcoder) or [Magnolia](https://www.caledavis.eu/magnolia.html).

**Extensibility through data, not plugins.** QualiLab has no plugin architecture because it runs from a single `index.html` file without installation. It offers two open interfaces instead: the **`.qualilab`** format, readable by a [**read-only plug-in for AI assistants**](https://github.com/LuizPF42/QualiLab-plugin) using your own subscription (preserving redactions), and export to open standard formats ([**REFI-QDA**](https://www.qdasoftware.org/) and [**W3C Web Annotation**](https://www.w3.org/TR/annotation-model/)).

---

<a name="from-analysis-to-publication"></a>

## Transparency and visibility for your research

Qualitative research does not end with coding. Your analysis is stronger when you present the findings, show how you reached them and present the evidence to other researchers.

- **Write up your findings.** Copy participant tables, codebooks and frequencies into Word as editable tables or export the data as CSV. Save charts as SVG or PNG.
- **Support an argument.** Build an evidence board with supporting and contrary passages, source references and analytic notes.
- **Document your methods.** Review a draft describing the corpus, coding, AI use and, where applicable, the study design.
- **Share your results.** Export an interactive report with clickable evidence, print the standard report to PDF or publish annotations in an open format.

![QualiLab in Portuguese. Left, the word cloud of the coded passages; right, the ready pieces: participant table, codebook, code frequencies and draft methods section.](manual-img/00a-nuvem-e-pecas.png)

---

## What it does

One line per feature: this is the inventory. The **step by step** for each one is in the [user manual](MANUAL.en.md).

<a name="material"></a>
<details>
<summary><strong>Source material and input formats</strong></summary>

| Feature | What it is |
|---|---|
| **Input formats** | `.txt`, `.md`, `.docx`, `.pdf` and pasted text. Spreadsheet (`.csv`/`.xlsx`): each row becomes a document. **Zotero** folder (RDF): each reference with a PDF becomes a document, its metadata become attributes and the reference becomes a memo |
| **PDF reflow** | detects **columns** (a two-column article stops coming out scrambled), removes repeated headers, footers and page numbers, reassembles paragraphs regardless of line spacing, fixes end-of-line hyphenation and de-duplicates over-printing |
| **Clean `.docx`** | headings, lists and tables become clean text through line breaks and indentation, **with no injected markers** (which would become codable content) |
| **Original PDF** | the real page, with your highlights drawn over it; you can select and code right there. Navigate the PDF using thumbnails, the table of contents and the filter for coded pages. |
| **In-browser OCR** | the whole page or **by area** (drag a rectangle, review the recognized text, code it). Runs in the browser, with no server (downloads the engine on first use; works offline afterwards) |
| **Passage page** | the passage ↔ page correspondence survives the round-trip and shows up in Reading, in the Report and in the exports (CSV/JSON/W3C) |
| **Edit the extracted text** | fix the extraction and it **automatically re-anchors the highlights** already made |
| **Quality signal** | warns when a document probably came out badly extracted (empty, no spaces between words, broken glyphs, low-confidence OCR) |

</details>

<a name="coding-and-scheme"></a>
<details>
<summary><strong>Coding and attributes</strong></summary>

| Feature | What it is |
|---|---|
| **Code passages** | select and apply with the right-click menu; **Ctrl+Z** undoes the last one |
| **Hierarchical codes** | color per family and shade per depth; customizable hue and saturation, propagated to the subtree |
| **Family × code** | one rule only: whatever has subcodes **groups** and receives no passages; the family count sums its children |
| **Document attributes** | seven types (closed text, open text, number, date, yes/no, multiple choice, checkbox). Each one's description is the **coding instruction** — the same text a person reads and that goes into the AI prompt |
| **Bulk scheme edits** | group, merge, promote to top level, **split** a code into subcodes, and a spatial **map** of the codes |
| **Connections** | record how two codes, two attributes, or a code and an attribute relate: *Judicial activism* **contradicts** *Deference to the legislature*. Use one of the six ready-made relations or create your own, with a direction, a comment and, optionally, a passage as evidence. It is your annotation, not a measurement ([manual](https://qualilab.app/manual-en#mapa-conexoes)) |
| **Connections canvas** | a blank sheet for putting together a hypothesis: drag in its codes and attributes and pull the arrows. A project can have several canvases, exported as a figure (SVG, PNG) and in the `.qdpx`. Network, Matrix and Table show all the connections ([manual](https://qualilab.app/manual-en#quadro-conexoes)) |
| **Search** | literal (regular expression, case, whole word) and global across the whole corpus |
| **Semantic search (≈)** | click **≈**, next to the search box at the top of the screen, and type an idea: the app suggests terms from your corpus with a close meaning: *fear* brings up **dread**, **frightening**, **unsafe**. The [model](https://huggingface.co/Xenova/paraphrase-multilingual-MiniLM-L12-v2) runs in the browser, with no key and no server, in every mode. The first use downloads about 113 MB (224 MB with WebGPU) |
| **Redaction** | a special code flagged with ⦸ and hatching in the text, which masks its passages in the Publish outputs and in what goes to the AI; your own screen and the work files keep the full text |

</details>

<a name="screens"></a>
<details>
<summary><strong>Analysis and visualization screens</strong></summary>

The sidebar groups screens by task. Use **Ctrl+K** to jump to a screen.

| Screen | What for |
|---|---|
| **Coding** ("Codificação") | the reader with the highlights, plus the attribute and code panels |
| **Reconciliation** ("Reconciliação") | *(collective)* groups overlapping codings, shows who agrees and who disagrees, with each one's justification, filters by coder and by document attribute, and consolidates the reference layer. Browse decisions by type of disagreement, document or code. |
| **Reading** ("Leitura") | re-read the result: the whole document with highlights in context, or every passage of one code. Folders group documents by attribute and value. |
| **Charts** ("Gráficos") | frequency, word cloud, co-occurrence, code × attribute, coverage, time, inter-coder agreement and connections. Clicking a bar opens Reading at that code. Each numbered figure identifies its base and source. |
| **Memos** | analytic note per project, document, code **or passage**, shared and co-editable |
| **Scheme** ("Esquema") | organize codes and attributes in bulk |
| **Audit trail** ("Trilha de auditoria") | what changed in the project, when and by whom, on a timeline with filters and with your last ten actions reversible |
| **Publish** ("Publicar") | Ready pieces, Evidence board and Report |

</details>

<a name="team-and-project"></a>
<details>
<summary><strong>Team research</strong></summary>

| Feature | What it is |
|---|---|
| **Layers** | each researcher codes in their own (`individual`); the team consolidates a reference layer (`final`) in Reconciliation. Also applies to attribute answers |
| **Roles** | administrators, members and read-only. What each role can do (comment, code, add documents, create codes, use AI) is decided item by item when the project is created. The rules apply on the server, not just on screen |
| **Document assignment** | a documents × researchers matrix, with rotation: each person only **sees** what was assigned to them |
| **Blind coding** | each person sees only their own work, without the reference layer or colleagues' AI conversations. Everyone's redaction marks stay visible |
| **Locked definitions** | optional: only administrators edit what each code means, so the instrument does not change in the middle of a round |
| **Project types** | individual (everything goes straight to the reference layer) or collective |
| **Real time** | codings, attribute answers, memos, documents, codes, attributes and team changes sync live (with a ~1-minute fallback poll if the channel drops; memos, when it comes back or when you change screens). Connections and canvases require reloading the page |
| **Your group's cloud** | the team's own server, on its own **Supabase** account: **Create my cloud**, on the entry screen, creates the server (with all the security and privacy rules applied) once you authorize it on supabase.com, and provides the link for the team |

</details>

<a name="ai-off-by-default-and-with-your-own-key"></a>
<details>
<summary><strong>Artificial intelligence</strong></summary>

**AI is off by default.** When you create a project, you decide whether it is available to nobody, to administrators only or to everyone. Even when it is on, nothing is sent without a click of yours.

To use it, click **set up key** in the header, enter your key and choose a model. The browser talks directly to the provider (with Azure or your own server, it may go through your group's cloud if the direct connection fails, without storing the key).

| Feature | What it is |
|---|---|
| **Auto-coding** ("Auto-codificação") | five assistants: **Repeat Coding** (without AI), **Suggest Coding**, **Suggest Attributes**, **Define Attribute** and **Organize Codes**. You approve or reject item by item, and nothing is saved without confirmation |
| **Analyze with AI** ("Analisar com IA") | a conversation about the material you select (documents, passages by code, or both), citing sources, with a selectable methodological stance and saved prompts |
| **Explore with AI** ("Explorar com IA") | 17 read-only tools are provided so that the AI **asks for** the material instead of receiving a pre-cut selection; **each call is shown on screen**, read from the data and not from the model's narration, and the instructions the AI receives are in view at the opening |
| **Quotation checks** | QualiLab looks in the material sent for every quotation of five words or more, shows the ones it did not find and, when the AI says which document they came from, checks that too |
| **Reviewing suggestions** | if the AI changes the words of a passage, you see its version next to the original text. The highlight is always made on the original |
| **Visible, editable prompt** | under **⚙ Configure Prompt**, see and adjust what will be sent, with the model, the token estimate and the cost in Brazilian reais, before sending |
| **Blind mode** | the AI answers without seeing your reference layer, and the panel shows how much you agree |
| **Project memory** | notes that carry over from one conversation to the next. The AI proposes, you approve and can turn each one off |
| **Providers** | Gemini, OpenAI, Anthropic, Azure OpenAI or any API in the classic OpenAI format (DeepSeek, Mistral, Qwen, vLLM), directly or through **OpenRouter** (one key for hundreds of models; it is a broker, and the material passes through its server), and **local Ollama**, where nothing leaves your machine |
| **Material cuts are announced** | if the material exceeds the limit, a banner says how many documents were left out or included only in part |

> Turning AI off does not stop anyone from copying a passage into another tool. That is why the Report **states** what went through QualiLab, instead of promising that nothing went around it.

</details>

<a name="publication-and-transparency"></a>
<details>
<summary><strong>Ready-to-use materials for papers and theses</strong></summary>

Under **Publish → Ready pieces**, each piece comes out of your project ready for your text:

| Piece | What it contains | How to take it |
|---|---|---|
| **Participants table** | the documents in the study, with the attributes you choose | Word or CSV |
| **Codebook** | the codes and their definitions, with an example of each if you want | Word or CSV |
| **Code frequency** | the number of passages and documents per code | Word or CSV |
| **Methods text** | a draft describing the corpus, the coding and the use of AI, for you to review | Word |
| **Quotes** | any coded passage, with the source reference | copy and paste |
| **Charts** | the figures from the Charts screen | SVG or PNG |

These materials use the reference layer if available and individual marks otherwise. A passage marked by several people counts only once.

</details>

<a name="evidence-boards-and-quotations"></a>
<details>
<summary><strong>Evidence boards and quotations</strong></summary>

In **Reading**, right-click a highlight. **Copy as quote** includes the source reference and masks redacted text. **Use in a board** opens the code with that passage selected.

Mark a passage as **contrary** to distinguish evidence for and against the argument. A note shows the proportion of passages quoted. If a reference layer exists, only its passages appear. Copy the board to Word or export it as CSV.

![Evidence board in Portuguese with passage selection on the left and the table preview on the right.](manual-img/00b-quadro-de-evidencias.png)

In the picture, made with the fictional study of generative AI in legal practice, the board quotes **3 of 7 passages** coded “Uso na sombra” (shadow use), from **3 sources**. The table note tells readers how many passages were selected.

</details>

<a name="reports-and-supplementary-materials"></a>
<details>
<summary><strong>Reports and supplementary materials</strong></summary>

| Output | What it is |
|---|---|
| **Interactive Report (ATI)** | a **self-contained** HTML page (no server) with the highlighted passages clickable; clicking opens the analytic note in a side panel. Equivalent to the QDR's **Annotation for Transparent Inquiry** *overlay*, hostable by you |
| **Standard Report** | a section-based builder, with live preview, **copy text** and **print / PDF** |
| **Web Annotation (W3C)** | the annotations in the [W3C open standard](https://www.w3.org/TR/annotation-model/) (JSON-LD), the same data language under ATI, [hypothes.is](https://web.hypothes.is/), Anno-REP and Dataverse |

In team projects, **ATI and W3C** use the reference layer when available and individual marks otherwise. The **Standard Report** follows the **View** selector. All three outputs mask redacted passages.

In ATI and W3C, **Hide authorship** removes coder names for blind review. You still need to check the content for identifying details. Evidence boards, ATI and W3C omit analytic notes on passages that overlap redacted content.

</details>

<a name="methodological-transparency-and-ai-disclosure"></a>
<details>
<summary><strong>Methodological transparency and AI disclosure</strong></summary>

In **Before publishing**, check redaction, authorship and the statements included in the report.

- **AI use.** The disclosure distinguishes AI availability from recorded use, including use before AI was disabled. For saved conversations with quotations, it reports how many quotations appeared in the material sent to the AI and how many were missing or attributed to the wrong document. It also counts approved codings and attribute answers based on AI suggestions.
- **Process history.** Include the start date, number of recorded operations and types of action.
- **Study design.** The statement appears automatically in cloud team projects that use attributes as study design metadata during blind coding.

If a saved quotation differs from the current document, **Report** flags it and lets you open the passage in **Reading**. Check the quotation before exporting. The warning stays in the app and does not change the exported file.

</details>

<a name="audit-trail-and-mirrors"></a>
<details>
<summary><strong>Audit trail and mirrors</strong></summary>

The **audit trail** records what changed in the project, when and by whom. A **mirror** is a snapshot of the whole project that can be restored.

| Audit trail | |
|---|---|
| **What goes in** | the operations (importing, merging, deleting, consolidating, exporting) and, since 2.0.0, each individual action (coding, answering an attribute, renaming, writing notes), with date, author, names and counts |
| **What stays out** | the text of the corpus, the notes and the free-text answers; reading, navigation and screen time |
| **Where to read it** | under **Keep track ▸ Audit trail**, with filters, search and CSV export. The Report can include a summary |
| **Undo** | covers your last ten individual actions, in the same browser and as long as nothing has changed over them |
| **Guarantees** | in the cloud, not even the administrator edits or deletes a line through the database interface. It is not forensic proof: whoever operates the server, or owns the file, can alter it |
| **Portability** | travels in the `.qualilab`; QDPX has nowhere to keep it |

| Mirror | |
|---|---|
| **What it keeps** | documents, attributes, codes, codings, memos, connections, canvases, disagreements, AI conversations and memories (and, in the cloud, document assignment). It does not keep the original PDFs |
| **When it is created** | whenever you want, with a label, and automatically before importing, clearing, deleting, merging, splitting, editing text, turning a cloud project from team to individual or restoring (at most one every 10 minutes, except when clearing, switching mode and restoring; the 5 most recent automatic ones are kept) |
| **Limit** | it lives where the project lives, so it does not replace an external backup |

More details in the manual: [audit trail](https://qualilab.app/manual-en#trilha-auditoria) and [mirrors](https://qualilab.app/manual-en#espelhos).

</details>

<a name="pointing-your-assistant-at-the-corpus"></a>
<details>
<summary><strong>Connecting AI assistants</strong></summary>

*Not part of the app, and optional: it lives in its own repository, from which anyone can install it.*

If you already subscribe to Claude, ChatGPT or Gemini, you can use that subscription instead of an AI key: with the [**QualiLab Plug-in**](https://github.com/LuizPF42/QualiLab-plugin), the assistant itself queries your project.

| Plug-in | |
|---|---|
| **What the assistant can do** | query the project with the tools of the **Explore with AI** screen (except semantic `suggest_terms`, whose index stays in the browser) and the same rules of conduct. It only reads: it changes nothing |
| **Which projects it reads** | the `.qualilab` files in the `QualiLab` folders (under Documents and your home directory), without subfolders, or only the file you specify |
| **Redaction** | applied to everything the Plug-in delivers. Note: an assistant with its own disk access can open the original file, unmasked |

</details>

---

<a name="where-your-data-lives"></a>

## Where data is stored and your privacy

This is the question that decides how much of the tool you can use, and the answer depends on the mode. The golden rule: **the material only leaves your device if you let it.**

| Mode | Storage | Indicator | When to use |
|---|---|---|---|
| **File** | a `.qualilab` file on disk (**Chrome** and **Edge** only) | file icon, green | Ongoing solo work, sensitive data, offline use |
| **Cloud** | Your group's Supabase (Postgres + Auth) | cloud icon, blue | Collaborative teams, multiple devices |
| **Draft** | the browser's `localStorage` | flask icon, no color | Quick trials, no commitment (ephemeral) |

The **draft** vanishes if you clear the site data. To keep it, one click in the project panel moves it to a file or to the cloud. A file once opened **reopens by itself** in the next session, with the browser's permission.

- **Cloud**: the company Supabase hosts the database, under its own terms, and whoever administers the project can read the content. QualiLab's author has no access to it.
- **Former public cloud**: removed from the app in version 2.0.0. If you left a project there, write to [contato@qualilab.app](mailto:contato@qualilab.app).
- **AI**: it **ships off** — every project is born without it, and enabling it is a deliberate act ([above](#ai-off-by-default-and-with-your-own-key)). Once enabled, the passages you **ask** to have analyzed are sent to the **AI provider** you use (Gemini/OpenAI/Anthropic/Azure…), under its policy; **local Ollama** is the exception (it runs on your machine, nothing leaves it). Redaction is masked before sending; only in Analyze with AI can you include, code by code, a redacted passage as context.
- **Publication** (Interactive Report / Web Annotation): whatever you publish becomes **public**.

**QualiLab does not anonymize on its own.** **Redaction** masks only the passages you marked, and work files (`.qualilab`, QDPX, QDC, CSV and JSON) carry the full text. To find other occurrences of a name, use **Repeat Coding**, which works with AI off, and review before applying.

<details>
<summary><strong>Usage counts and the QualiLab service</strong></summary>

**Usage counts.** By default, creating a file online in the published app adds one to the daily count. The notification sends only the event type, without a filename, project content or personal identifier. Clear **Count the creation of this project** before creating a file to opt out. The browser remembers the setting. Opening or reopening files, using a draft and joining a cloud do not count.

**Why count.** QualiLab puts your privacy first and does not use traditional telemetry. To know how many projects are created and show that the tool is used, it keeps only each day's total, with no name, IP address or any other information.

**Why the cloud goes through a QualiLab service.** Supabase does not let a page like QualiLab's create, update or bring back a cloud directly. A small service does it for you, and also finds a cloud by its short name. It does not receive your research or keep the authorization. Each cloud created this way is counted, with no option to turn it off; setting up by hand does not go through it.

**What about the IP address?** Every website receives the IP of whoever visits it. Supabase, which hosts this service and the count, keeps an access log for a few days. QualiLab does not use that address or attach it to the count.

</details>

<a name="draft-mode-automatic-folder-backup"></a>
<details>
<summary><strong>Draft mode</strong></summary>

Saves in the browser itself, up to ~5 MB, and is meant for trying things out. For real work, use **Save as a file** in the project panel.

If you stay in the draft, turn on the **automatic backup to a folder** (Chrome and Edge): the app keeps an up-to-date `.qualilab` copy on your computer. It is under **project pill → Where the data lives**. If the browser fails to save, a red warning offers the download right away.

</details>

<a name="file-mode-for-sensitive-data"></a>
<details>
<summary><strong>File mode</strong></summary>

The project is a `.qualilab` file of your own, in any folder, external drive, encrypted volume or institutional server. Nothing has to be sent anywhere to save it. It works in **Chrome** and **Edge**; in Firefox and Safari, use the draft (for local work) or the cloud.

It also works offline: PDF, Word, OCR and spreadsheets only need a network on first use. For sensitive data, test these features before disconnecting and check that the chosen folder does not sync with a cloud service.

</details>

<a name="cloud-mode-the-cloud-belongs-to-your-group"></a>
<details>
<summary><strong>Cloud mode</strong></summary>

**Each group uses its own cloud**, on the group's Supabase account. The database belongs to the people doing the research, the keys stay with whoever is authorized, and the material does not pass through QualiLab's author.

| Group cloud | |
|---|---|
| **Create** | **Create my cloud**, on the entry screen: give it a short name, pick the region and authorize on supabase.com. The app hands back the **link for the team**. The authorization is not kept ([step by step](https://qualilab.app/manual-en#criar-nuvem)) |
| **Sign in** | with the team link or the **short name**, which sits in an open registry: use the group's name, not a person's |
| **Invite** | the invitation link already carries the project code. Before switching servers, the app shows the address and asks for confirmation |
| **Update** | the app warns you when the server is out of date and offers the update. By hand, run [`supabase/schema.sql`](../supabase/schema.sql) again: it does not delete projects or data |
| **Offline** | codings, answers, notes and AI conversations wait in a queue and are sent on their own, even if you close the tab. Changes to documents, the scheme and the team warn you right away if they fail |

**What the cloud does not solve:**

- **There is no end-to-end encryption**: whoever administers the project can read the content. For sensitive material, use File mode.
- Anyone with the cloud's address can create an account on it, with no email confirmation, but sees no project without the invitation code.
- Backups and plan limits are the group's responsibility ([server maintenance](https://qualilab.app/manual-en#servidor-dia)).

</details>

---

## Installation and setup

<a name="running-locally"></a>
<details>
<summary><strong>Run locally and install as an app</strong></summary>

**In the browser:** open [qualilab.app](https://qualilab.app) in Chrome or Edge. There is nothing to install.

**As an app:** on Windows, install it from the [Microsoft Store](https://apps.microsoft.com/detail/9pd7qqgp75g2), where it is called **QualiLab QDA** (plain "QualiLab" is another program). On other systems, use "Install QualiLab" in the address bar. The app opens offline, has its own window and opens your `.qualilab` files with a double click.

**As a single file:** [download `index.html`](https://github.com/LuizPF42/QualiLab/releases/download/stable/index.html) and double-click it. It works without a server. PDF, Word, OCR and spreadsheets need the internet on first use. To ensure they remain available offline afterwards, prefer the installed app (which keeps an offline cache). If your browser blocks local files, open the folder through a simple server, such as `python -m http.server 8000`.

</details>

<a name="cloud-setup-supabase"></a>
<details>
<summary><strong>Cloud setup (Supabase)</strong></summary>

The normal path is **Create my cloud**, on the entry screen: the app sets up the server for you, and the [manual](https://qualilab.app/manual-en#criar-nuvem) shows every screen.

**One precaution for any cloud:** the email service that comes with Supabase only reaches people in the account that owns the project. For colleagues to recover their password by email, set up your own sending service (SMTP), or [set a temporary password](https://qualilab.app/manual-en#senha-esquecida).

To set up the server by hand or publish your own copy, see [For developers](DEVELOPERS.en.md#setting-up-the-cloud-by-hand).

</details>

---

## Formats and interoperability

Nothing you produce here is locked in here. This section gathers what goes in, what comes out, and what each format preserves or loses.

<a name="import-and-export"></a>
<details>
<summary><strong>Import and export</strong></summary>

| Format | Imports | Exports | Notes |
|---|:---:|:---:|---|
| **`.qualilab`** (native) | ✅ | ✅ | The whole project, with no loss of analysis, in any mode. When importing into a collective project, it **preserves each source researcher's answers**. An open, documented format ([below](#the-qualilab-is-not-a-magic-format)) |
| **QDPX** ([REFI-QDA](https://www.qdasoftware.org/)) | ✅ | ✅ | Interchange with ATLAS.ti, MAXQDA, NVivo, Quirkos, QualCoder. The generated package is **validated against the official `Project.xsd` (v1.0)** by a round-trip harness kept in the development repository — which is an **attempt at intercompatibility, not a guarantee**. Imports ATLAS.ti `.qdpx` files with their PDFs |
| **QDC** ([REFI-QDA](https://www.qdasoftware.org/) codebook) | ✅ | ✅ | Only the codebook (which is all the format holds). Compatible with Taguette's codebook |
| **`.sqlite3`** (Taguette) | ✅ | ✕ | Taguette's native project read straight in the browser, via [sql.js](https://github.com/sql-js/sql.js): documents, tags with hierarchy, and passages |
| **Zotero RDF** (folder) | ✅ | ✕ | A collection exported with files. You choose which metadata become attributes and what gets listed, by name, before anything enters |
| **Spreadsheet** (`.csv`/`.xlsx`) | ✅ | ✅ | Imports `.csv` and `.xlsx`, exports `.csv`. Imports documents (one row per document), re-imports the **attributes CSV**, and also imports coded passages from spreadsheets, always with a preview of what changes before saving |
| [**Web Annotation (W3C)**](https://www.w3.org/TR/annotation-model/) · **ATI reader** | ✕ | ✅ | On the Report tab. Redaction masked |
| **Passages CSV** | ✅ | ✅ | One passage per row (document, code, page, author, layer); can also be re-imported through the passages spreadsheet import, but the author and the layer of each row do not come back: everything enters in the name of whoever imports it, on the layer that person chooses (to keep both, use the `.qualilab`) |
| **JSON** | ✕ | ✅ | Documents, attributes (and answers), codes and codings with layer, author and page, without memos, AI, history or connections (for those, the `.qualilab`) |

> The **work and migration** formats come out **raw, redaction included**: they are how you take your material to another tool and bring it back, and masking there would be irreversible loss. The **transparency** outputs are the ones that mask. The export menu says so at the moment of export.

</details>

<a name="the-qualilab-is-not-a-magic-format"></a>
<details>
<summary><strong>Inside a <code>.qualilab</code> file</strong></summary>

The `.qualilab` is an open format: **you do not need QualiLab to read it**. Without PDFs, it is a JSON file that opens in any text editor. With PDFs, it is a zip with the project and the originals.

It keeps the full text, redacted passages included. On export, document assignment, mirrors and what the app rebuilds on its own, such as the semantic search index, stay out.

The full schema and a Python example are in [For developers](DEVELOPERS.en.md#inside-a-qualilab-file).

</details>

<a name="interchange-format"></a>
<details>
<summary><strong>Interchange format</strong></summary>

**QDPX** (whole project) and **QDC** (codebook) follow the open [REFI-QDA](https://www.qdasoftware.org/) standard, from the *Rotterdam Exchange Format Initiative*, which deserves the credit for the format. QualiLab imports and exports both, and the files it generates are validated against the official schema.

QDPX has nowhere to keep who answered each attribute or the separation between the reference layer and individual codings. On export, the app says what is lost and asks which codings to take. Check the result in the target tool. The [conformance statement](DEVELOPERS.en.md#refi-qda-conformance) is in For developers.

</details>

<a name="active-transparency-da-rt--qdr--ati"></a>
<details>
<summary><strong>Active transparency</strong></summary>

QualiLab adopts the **qualitative research transparency** practices of the **DA-RT** movement and the [Qualitative Data Repository (QDR)](https://qdr.syr.edu/). QDR's method, **Annotation for Transparent Inquiry (ATI)**, links each claim in a text to the sources that support it.

In the **Report** tab, you generate the **Interactive Report (ATI)**, a page you can publish wherever you want, and the export to [**W3C Web Annotation**](https://www.w3.org/TR/annotation-model/), an open standard read by other tools.

</details>

---

## For developers

[We welcome contributors to the code](https://github.com/LuizPF42/QualiLab/issues) (for improvements or new features)!

The app's code is already open (MIT license), and all of it is in this repository. The development repository, with the tests and the history, is private for now for security reasons, because it records flaws that are still being fixed. As the project matures and sees real use, the goal is to open it as well.

**[For developers](DEVELOPERS.en.md)** covers setting up the cloud by hand, the structure of the `.qualilab` file, the architecture and the tests.

When reporting a problem, mention the **version in use**, shown at the bottom of the app and on the entry screen.

<a name="backlog"></a>
<details>
<summary><strong>Backlog</strong></summary>

What is under study today, with no promised date. The full list, including what was discarded and why, is kept in the development repository.

- **End-to-end encryption with passkeys**: working as a team in the cloud without the server operator being able to read the corpus. A version is under review, not yet in the app.
- **Connections between passages**, made while reading ("this claim contradicts that one"). Today they link two codes, two attributes, or a code and an attribute.
- **Connections on more screens**: in Reading, in the Report and in the W3C export.
- **Bulk undo**: reverting a whole import or a whole application of suggestions. Today you can undo your last ten individual actions or restore the whole project from a [mirror](#audit-trail-and-mirrors).
- **Better data exchange with other open software**, such as [Magnolia](https://www.caledavis.eu/magnolia.html), [labiia_quali_magnolia](https://github.com/cardososampaio/labiia_quali_magnolia) and [IRaMuTeQ](http://www.iramuteq.org/).
- **Support for new open formats for exchanging qualitative data**, such as [`qda.md`](https://github.com/MiiL-UCLouvain/qdamd-format), from [adoqQDA](https://github.com/MiiL-UCLouvain/adoqQDA).

</details>

---

<a name="limits-and-responsibility"></a>

## Responsibility and limits

QualiLab is free, open source and under active development. Before using it with real data, a few precautions are worth knowing.

- **The data is yours, and so are the choices.** Anonymizing, obtaining consent and following your research's rules (data-protection law, ethics board, confidentiality) is up to the researcher. For sensitive material, prefer **File** mode, offline, over the cloud.
- **What has been reviewed.** AI models (Claude Opus 5.6, Kimi K3.1 Pro, ChatGPT 6.3 Astra and Gemini Carbon) reviewed the security and performance of QualiLab, including version 2.0.0. There has been no peer review or independent audit yet.
- **No warranty.** Like all software under the MIT license, QualiLab is offered as is, and the author is not liable for data loss, leaks or misuse. It does not represent FGV or any other institution, and none of them is responsible for it.

<details>
<summary><strong>Technical limits</strong></summary>

| Topic | What to expect |
|---|---|
| **Browser** | File mode works in Chrome and Edge. In Firefox and Safari, Cloud mode and Draft mode are available |
| **Working live** | codings, answers, memos, documents, codes, attributes and team changes (role, blind mode and assignment) arrive live (with a ~1-minute fallback poll if the channel drops; memos, when it comes back or when you change screens). Connections and canvases require reloading the page |
| **Offline** | in the cloud, what you write waits for the connection to return, but opening another document or project may need a network. To work offline, use File mode |
| **Cloud size** | Supabase's free plan offers about 500 MB ([check](https://supabase.com/pricing)) and pauses the cloud after about a week of almost no use. The data stays, and whoever created it brings it back from QualiLab |
| **Redaction** | masks the passages you marked, in the Publish outputs and in what goes to the AI. It does not find sensitive content on its own, nor does it cover titles, attribute values, memos and work files (`.qualilab`, QDPX, QDC, CSV, JSON). The manual shows [how to prepare a copy for publication](https://qualilab.app/manual-en#laboratorio-copia) |
| **Going back** | the undo button covers your last ten actions. For larger operations, restore a mirror, which does not include the PDFs |
| **Exchange with other tools** | QDPX does not keep the difference between the reference layer and individual codings, nor who answered each attribute. Check the result in the target tool |
| **PDFs in the cloud** | the original is only uploaded if you allow it. From then on, whoever administers the database can open it |
| **Codebook** | members can create and rename codes, unless the administrators restrict it. Deleting, merging and redacting are for administrators only |
| **Assignment and blind coding** | exist only in the cloud, in collective projects, and do not travel in the `.qualilab` |

</details>

**What if the project stops?** QualiLab is maintained by one person, unfunded, with automated tests on every change. Your material is not locked in: the app is a single file that works offline, and everything can be exported at any time in open formats (`.qualilab`, REFI-QDA, W3C, CSV, JSON).

---

## How to cite QualiLab

If QualiLab helped your research, cite it like this, with the version you used (shown at the bottom of the app):

<a name="cite-apa"></a>
<details>
<summary><strong>APA</strong></summary>

> Pimenta Filho, L. C. (2026). *QualiLab QDA* (Version 2.0.0) [Computer software]. Zenodo. [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682)

</details>

<a name="cite-mla"></a>
<details>
<summary><strong>MLA</strong></summary>

> Pimenta Filho, Luiz Cláudio. *QualiLab QDA*. Version 2.0.0, Zenodo, 2026, [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682).

</details>

<a name="cite-abnt"></a>
<details>
<summary><strong>ABNT</strong> (Brazil)</summary>

> PIMENTA FILHO, Luiz Cláudio. **QualiLab QDA**. Versão 2.0.0. [*S. l.*]: Zenodo, 2026. Programa de computador. DOI: 10.5281/zenodo.21935682. Disponível em: [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682). Acesso em: dia mês ano.

</details>

**BibTeX** (the [`CITATION.cff`](../CITATION.cff) file works with reference managers such as Zotero):

```bibtex
@software{qualilab_qda,
  author    = {Pimenta Filho, Luiz Cláudio},
  title     = {QualiLab QDA},
  version   = {2.0.0},
  year      = {2026},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.21935682},
  url       = {https://qualilab.app}
}
```

### Reference

The framing of the [motivation](#why-it-exists) and the table [Where QualiLab stands on that yardstick](#where-qualilab-stands-on-that-yardstick) rest on:

> Küster, J.; Wolf, K. D. *The Current State of CAQDAS is Insufficient for Open Science Qualitative Research.* **Electronic Communications of the EASST**, v. 85 (deRSE25: Selected Contributions of the 5th Conference for Research Software Engineering in Germany), 2025. DOI [10.14279/eceasst.v85.2709](https://doi.org/10.14279/eceasst.v85.2709). CC-BY 4.0 license.

The survey's data are published in the public domain (CC-0) on Zenodo and the Harvard Dataverse, and the methodology is maintained in the [zemki/state-of-caqdas](https://github.com/zemki/state-of-caqdas) repository, which accepts community contributions.

---

<a name="credits-reference-and-license"></a>

## Credits and acknowledgments

The main inspirations were:

- **[Taguette](https://www.taguette.org/about.html)**: an open QDA tool, a pioneer in simplicity and online operation, with support for multiple document import formats and codebook export in REFI-QDA (`.qdc`).
- **[Magnolia](https://www.caledavis.eu/magnolia.html)**: a QDA focused on power and intuitiveness, with audio, video and image coding, audio and video transcription, and survey analysis. An impressive, fully free project that deserves your attention.
- **[QualCoder](https://github.com/ccbogel/qualcoder)**: a mature, complete QDA (text, image, audio and video coding; reports and agreement measures), free and open source. A robust reference for anyone needing a full-featured desktop tool.
- **[Exegete](https://github.com/nicotem/exegete)** lets researchers analyze projects in QualCoder’s format through conversation with an AI assistant. Its use of the Model Context Protocol (MCP) inspired **[QualiLab-plugin](https://github.com/LuizPF42/QualiLab-plugin)**, which gives the assistant read-only access to the project’s documents, codes, coded passages and memos.
- **[OpenQDA](https://openqda.org/)** ([code](https://github.com/openqda/openqda), AGPL-3.0): an open, collaborative QDA, made at the University of Bremen, with an architecture designed from the start to receive community extensions. It is the project of Jan Küster and Karsten D. Wolf, the authors of the survey that frames this README's [motivation](#why-it-exists): the critique that opens the text comes from people who are also building an answer to it.

All of them show that it is possible to make quality tools without charging the people who need them most, and that they are worth supporting.

We also thank the [**Rotterdam Exchange Format Initiative (REFI)**](https://www.qdasoftware.org/about) for developing the open [REFI-QDA](https://www.qdasoftware.org/) standard, which lets researchers exchange projects (`.qdpx`) and codebooks (`.qdc`) between QualiLab and other qualitative analysis tools.

ATLAS.ti, NVivo and MAXQDA are trademarks of their respective owners. QualiLab is not affiliated with them or endorsed by them.

<details>
<summary><strong>About the language and this translation</strong></summary>

> 🤖 **Translated with AI.** This text was translated from Portuguese using artificial intelligence. If something reads oddly or seems wrong, the [Portuguese version](../README.md) is the reference.

<strong>🌐 <b>A note on language</b> — the interface is in English (and Spanish), some things stay in Portuguese on purpose</strong>

Since v1.4.48 the **application interface exists in English**, and it follows your browser — a browser set to Portuguese opens in Portuguese, one set to Spanish opens in Spanish (since v1.4.70), any other language opens in English, and the picker in **My account** overrides that. The requests QualiLab makes to the AI follow the language of the interface since v2.0.0, and quotations stay in the language of the material. What stays in Portuguese is deliberate: the redacted-passage marker inside exported files (so the same file does not change content depending on who exported it). Interface labels above sometimes give the Portuguese wording in quotes: the **screenshots are still of the Portuguese interface**, so those quotes are there to match the images, not because the tool is Portuguese-only. The [`CHANGELOG.md`](../CHANGELOG.md) remains in Portuguese, as does the contributor guide, which lives in the development repository.

</details>

<a name="license"></a>
<details>
<summary><strong>MIT and third-party licenses</strong></summary>

MIT License: free to use, modify and distribute, with or without commercial purposes, as long as the copyright notice is kept.

```
Copyright (c) 2026 Luiz Pimenta Filho
```

### Third-party licenses

QualiLab being MIT does not change what the licenses of the libraries it uses ask for — and the two
things coexist without conflict. The full list, with who is who, is in
**[`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md)**.

What decides obligation is a single distinction: **what is embedded in the `docs/index.html` is
redistributed by QualiLab; what comes from a CDN is not** (there QualiLab only points at a URL, and it is
the researcher's browser that fetches the file). That is why the notices for the embedded
components — Preact and preact/hooks (MIT), htm (Apache-2.0), and the three fonts (SIL Open Font
License 1.1) — **travel inside the file itself**, and not merely in a repository file: the copy a
person downloads is the `index.html` alone, and the OFL asks for the notice in *each copy*. The
notices for htm and the fonts are an **invariant of the file**, and the check runs **in this
repository**, on every push: [`check_index.py`](../.github/scripts/check_index.py) rejects a
`docs/index.html` from which either of them has gone missing.

</details>
