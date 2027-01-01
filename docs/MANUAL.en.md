# QualiLab manual

QualiLab is a free and open-source qualitative research lab (MIT license) that runs in the browser at [qualilab.app](https://qualilab.app), with nothing to install. **Part 1** teaches you to operate each screen of the tool in the order in which you use the app; **Part 2** shows how to turn these features into more rigorous, ethical and transparent qualitative analysis.

You do not have to read it in order. To get one thing done now, go to [What do you want to do?](#tarefas). If you already use NVivo, ATLAS.ti or MAXQDA, see [how the names change](#de-outros-programas).

### Want to try it in 5 minutes? Click here! {#cinco-minutos}

1. Open [qualilab.app](https://qualilab.app), click **Just try it (draft)** and choose **Continue without AI**.
2. On the empty screen, click **try it with an example corpus**: the fictional individual study (*IA generativa na advocacia*, "generative AI in legal practice") comes in, already with eleven documents, codes and attributes.
3. Pick a document and perform the **two gestures** of the main screen: **select** a sentence and apply a code (right click or floating bar); then open the **Attributes** tab in the right panel and answer one of the document's attributes.
4. In the left menu, open **Reading ▸ ✎ Passages** and **Charts** to see the passages gathered together and the counts.

The draft lives only in the browser and uses a lean individual corpus so you can try the essentials without distractions. To also test teamwork, Reconciliation and original PDFs, use the collective corpus presented in [Collective projects and the group cloud](#coletivos).

## Part 1 — Introducing the tool {#parte-1}

### What do you want to do? {#tarefas}

Find the task; the link takes you to the steps.

| Moment of the research | Task |
|---|---|
| **Building the corpus** | [Upload interviews, PDFs and subtitles](#enviar) · [Import the answers to a form](#importar-planilha) · [Fill in age, position and other attributes from a spreadsheet](#atributos-planilha) · [Bring a project from NVivo, ATLAS.ti or MAXQDA](#importar-projeto) · [Bring articles from Zotero](#importar-zotero) |
| **Coding** | [Apply a code to a passage](#marcar) · [Use the person's own words as a code (*in vivo*)](#marcar-casos) · [Fix the beginning or the end of a highlight](#marcar-casos) · [Code every occurrence of a word](#codificar-ocorrencias) · [Keep the best quotes](#marcar-casos) |
| **Tidying the codes** | [Rename](#mover-codigos) · [Move into a family, or out of it](#mover-codigos) · [Merge two codes into one](#juntar-codigos) · [Split a code that grew too big](#dividir-codigo) · [Write the definition](#verbete) |
| **Reading and comparing** | [Read every passage of a code](#leitura) · [Read what one group said about a theme](#cruzar) · [See which codes appear together](#graficos) · [Draw a hypothesis](#quadro-conexoes) |
| **Writing** | [Choose the right output for your text](#qual-saida) · [Build a board of quotes](#quadro-evidencias) · [Describe the method](#pecas-prontas) |
| **Protecting and keeping** | [Hide names](#censurar) · [Make a backup](#salvar) · [Go back](#espelhos) |
| **Working in a team** | [Invite colleagues](#convites) · [Compare coders](#reconciliacao) · [A team that cannot use the cloud](#equipe-arquivo) |

---

### Getting started, saving and finding your way around the screen {#comecar}

#### Three words that prevent confusion {#palavras-base}

- **Document:** a whole source, such as an interview, field note, focus group or regulation.
- **Code:** a theme applied to one or more **passages** of the text. Each application is a **coding** (or highlight).
- **Attribute:** a question about the whole document (for example, source type, organization or year). Other programs call it a document attribute or variable: while a code marks passages, an attribute describes the whole case.

The examples in this manual follow the fictional study *IA generativa na advocacia* (eleven documents, from ENT-01 to ENT-08, GF-01, NC-01 and DOC-01), in an individual version already built into the app for a quick test and in a complete collective version in the section on [collective projects](#coletivos).

#### Coming from NVivo, ATLAS.ti or MAXQDA? {#de-outros-programas}

Almost everything you already do exists here, under another name:

| What you are looking for | Where it is in QualiLab |
|---|---|
| Case classifications, attributes, document variables | [**Attributes**](#preencher-categorias), which you can also fill in [from a spreadsheet](#atributos-planilha) |
| Document groups, folders or sets | The same **Attributes**: [Reading](#leitura) makes a folder for each value, and the document list groups by them |
| Nodes, codes and code groups | [**Codes** and **families**](#criar-codigos), in a single tree. A family groups and takes no passages |
| Retrieving coded segments | [**Reading ▸ Passages**](#leitura) |
| Coding query (one code, in one group, next to another) | [**Reading ▸ Passages** with filters](#cruzar) |
| Matrix coding query, crosstab | [**Charts ▸ Code × Attribute** and **Co-occurrence**](#graficos): each cell opens the passages |
| Lexical search with autocoding | [**Repeat Coding ▸ Free text**](#codificar-ocorrencias), without AI |
| Coding stripes in the margin | The names of the codes beside the text, in [**Reading ▸ Documents**](#leitura) |
| Networks, concept maps | [**Connection canvas**](#quadro-conexoes), for a hypothesis; [**Map**](#mapa-conexoes), to tidy the scheme |
| Memos linked to everything | [**Memos**](#memos) of the project, the document and the code, and the [note of a passage](#nota-trecho) |
| Intercoder agreement test | [**Reconciliation**](#reconciliacao), passage by passage. Kappa is calculated elsewhere, [from the CSV](#concordancia) |

To bring a finished project, see [Bringing a project from another program](#importar-projeto).

Three differences that tend to surprise people: QualiLab **does not code audio, video or loose images** (bring the transcript, the subtitles or the PDF); **you cannot drag the edge of a highlight** to fix it ([here is how](#marcar-casos)); and a code that groups others takes no passages of its own.

#### Where the project lives {#onde-mora}

The start screen asks **Who will you be working with?** and offers two doors and a shortcut.

![Start screen with the options On my own, on this computer, With my group and Just try it (draft).](manual-img/01-tela-de-entrada.png)

| Where it lives | How to start | When to use it | Watch out |
|---|---|---|---|
| **`.qualilab` file** on your disk | **On my own, on this computer ▸ New file** or **Open an existing file** | Individual work, sensitive or restricted material, use without internet | Only Chrome and Edge write directly to the file; the browser may ask for read and write permission |
| **Group cloud** (the team's own Supabase) | **With my group ▸ Sign in** or **Create my cloud** | Teams, several computers, roles and blind coding ([dedicated section](#coletivos)) | Whoever administers the server on Supabase can reach the data stored there |
| **Draft** in the browser | **Just try it (draft)** | Trying out the tool | Starts as individual; the limit is the browser’s (~5 MB). On reaching it, **Save as a file** takes the project further |

When you choose **New file** or **Just try it (draft)**, the window only asks about **AI features**: the project is created individual, with **No AI** selected (turning it on sends no data, it only enables the AI screens; see [AI in the project](#ia-projeto)). The old public cloud no longer exists: to work as a group, use [your group’s cloud](#coletivos).

**Install it as an app (optional).** On Windows, use the **Microsoft Store** button on the start screen; on other systems, the install icon in the address bar of Chrome or Edge. QualiLab gets its own window, opens without internet after the first visit, and double-clicking a `.qualilab` opens it here.

#### Saving, backing up and continuing later {#salvar}

**What saves by itself.** What you do with **one click** (applying a code, choosing an option, ticking a box, agreeing) is saved right away. What you **type** (a memo, a note, a written answer, a name, an instruction) waits for the **Save** button right below the field; `Ctrl+S` saves everything pending at once. Changing screens does not lose the text: it waits where you left it, and the status bar says how many are still to be saved.

**Continuing later.** On your next visit, **Carry on where you left off ▸ Reopen** resumes the project; the draft appears in the same list (**Continue**). To open another project, click the **project pill** and **Go to the start screen**.

**Three protections, for three dangers:**

| Against what | What to use |
|---|---|
| A slip of yours, just now | `Ctrl+Z`, for codes applied or removed; **undo** in the [Audit trail](#trilha-auditoria), for the rest |
| A big change that went wrong (merging, deleting, importing) | A [mirror](#espelhos): a snapshot of the project, to go back to that point |
| A lost computer, a damaged file, a cleared browser | A copy outside it: **export ▾ ▸ .qualilab**, kept somewhere else. In a draft on Chrome or Edge, project pill ▸ **Where the data lives ▸ Automatic backup to a folder ▸ Choose folder…** keeps a `backup-automatico.qualilab` always up to date; if the permission expires, choose the folder again |

**On two computers.** With a file kept in Google Drive or OneDrive, close the project on one machine, wait for the sync to finish and only then open it on the other; never work on both at the same time. If the file changes from outside while it is open, QualiLab does not write over it: it shows the new version and says whether your last change has to be redone.

**What leaves your computer.** With a file, nothing of the project. The only thing sent is an anonymous count, made when the file is created, which the box **Count the creation of this project** turns off.

#### Finding your way around the screen, the project pill and My account {#a-tela}

![Coding screen with side menu, header, central reader, minimap, right panel and status bar.](manual-img/19-codificacao.png)

The interface keeps five fixed areas:

- **Left menu**, in five groups that mirror the research flow: **Code** (*Coding*, *Auto-coding*), **Read and organize** (*Reading*, *Memos*, *Scheme*), **Analyze** (*Charts*, *Analyze with AI*, *Explore with AI*), **Publish** (*Ready pieces*, *Evidence board*, *Report*) and **Keep track** (*Audit trail*). Only what applies to the project appears (in [collective projects](#coletivos), *Reconciliation* and the role controls also show up); in a narrow window the menu becomes a drawer.
- **Header:** brand and theme toggle (light or dark), **project pill** (shows the mode: draft, file, cloud or offline), **AI badge**, the **search all documents…** box (in Coding and Reading; in Memos, **search all memos…**), **export ▾**, **import ▾** and **My account** (your initials).
- **Central area:** in Coding, the reader has a document selector, previous/next navigation, **add ▾**, search, the **⋯** menu, the code funnel, the **Aa** options (font, width and reader theme) and a **minimap** on the right edge marking where there are highlights and search results.
- **Right panel:** changes with the screen. It opens and closes with the button bearing its name; the divider can be dragged (double click restores the default width).
- **Status bar (footer):** shows **saved HH:MM** or the cloud status, the **texts not saved** (click to see which ones, and save or discard them from there), failure warnings, **new version available**, shortcuts (`?`), the manual link and the app **version**.

Click the **project pill** to open the management window: **General** (name and type), **Team** (cloud only: who is in the project, invites and assignment), **Where the data lives** (who can reach it, in text ready for an ethics committee, and how to save to a file, send to the cloud or keep a backup), **Mirrors** and **Clear or delete** (administration only).

Click the **AI badge** to open the **Artificial intelligence** window: at the top, whether AI is available in this project; below, **your** key and your model ([how to set it up](#chave-modelos)).

Click your initials in the top right corner to open **My account** (it works in every mode): set your **Name** (it is what gets recorded on your marks, answers and notes; check it before you start), the **Language** (*automatic*, Português, English or Español, also selectable via `?lang=pt|en|es` without changing the project's texts) and, in the cloud, your password and the **My projects** list. On a shared computer, use **Sign out and remove the key**.

The four shortcuts used most day to day are `Ctrl+K` (**commands**: go to a screen, to a document, to the passages of a code or to an action), **right click** on the selection or on the highlight, `Ctrl+Z` (undo a mark) and `?` (see every shortcut in the app; see also the [complete shortcut map](#atalhos)). The browser address follows the screen, the sub-tab and the open document: copy the link to return to the same spot. **Each screen comes back as you left it** while the project is open: filters, open folders and families, ticked codes and the point of the list.

---

### Coding and categorizing {#codificar}

The **Coding** screen is QualiLab's main workbench. Here you bring in your documents and perform the **two gestures** on each of them: **code passages** (mark parts of the text with codes) and **categorize the document** (answer attributes of the whole case in the **Attributes** tab of the right panel). Both gestures can be done right here, including creating codes while you read.

> **Already have a codebook or defined attributes?** They can be created and organized beforehand in **[Scheme](#esquema)** (next chapter) before you start marking. If you prefer to discover themes while reading, carry on straight in this screen and organize everything later in the Scheme.

#### Uploading or pasting documents {#enviar}

In the reader bar of **Coding**, click **add ▾** (or drag files straight onto the screen):

- **upload file(s)…** accepts `.txt`, `.md`, `.pdf`, `.docx` and subtitles (`.srt`, `.vtt`), including several at once.
- **paste text…** asks for a title and content and adds the document with **Add**.

| Your material | What to do |
|---|---|
| A recorded interview or focus group | QualiLab does not transcribe or code audio and video. Transcribe it first and upload the text or the subtitles (`.srt`, `.vtt`) |
| Text in `.docx` or `.txt` | Upload it directly: paragraphs and lists are kept, and accents from old Windows and Mac programs are recognised |
| A PDF with text | Upload it directly: the app reorders columns, removes repeated headers and keeps the original with the document |
| A scanned PDF, one with the **`⚠︎ extraction`** warning, or one annotated by hand | Upload it and sort out the [OCR or the coding by area](#pdf-ocr) **before** you start marking |
| A photo or a loose image | Put it in a PDF and use [coding by area](#pdf-ocr) |
| Form answers, a spreadsheet, Zotero, a project from another program | They come in through [**import ▾**](#importar) |

What is not text stays out, and so do empty files and those already in the project with the same name and the same text; a notice names each one.

> Give generic titles from the start (*ENT-04 · Estagiária · Escritório B*, "Intern · Office B"). The title appears in every output and redaction does not reach it. To rename a document, use **⋯ ▸ edit title and text** or the pencil next to its name, in **Memos**. Before importing real data, check how sensitive the material is in [Classify the material before importing it](#classificar).

#### Marking, swapping and undoing codes {#marcar}

1. **Select** the passage in the reader. The **floating bar** appears with the recent codes and **apply code ▾** (the right click opens the same menu; with an active selection, clicking a code in the tree on the right also applies it).
2. In the menu, **search for a code…** searches by name or by full path (*riscos*, "risks", finds **Riscos e barreiras ▸ Alucinação e erro factual**, "Risks and barriers ▸ Hallucination and factual error"); `↑ ↓` and `Enter` apply.
3. If the code does not exist yet, type its name in the search of the menu and press `Enter` twice; or choose **+ Create new code**, enter the name and position and click **Create and apply** (or use **＋ code (top level)** and **＋ subcode** in the right panel).

![The apply-code menu open over a selected sentence, with a search for sigilo and the code Confidencialidade e sigilo highlighted.](manual-img/21-aplicar.png)

The same passage can receive several codes. A **line under the highlight** signals two or more overlapping marks; on the same passage, the colour is the one of the last code applied.

- **Right click on a highlight:** lists each mark in that place with **⇄** (swap the code, keeping passage and note), **✎** (open the note; **✎●** when there already is one) and **✕** (remove that one only). In collective projects, admins also see **✓**, which takes the mark to the reference.
- **Click the highlight + `Delete` / `Backspace`:** removes the focused mark with an **undo** notice.
- **`Ctrl+Z` (`⌘Z`):** undoes the codes applied and removed in the session, most recent first. Other actions (answers, notes, names) are taken back in the [audit trail](#trilha-auditoria).

![Context menu of a highlight showing the swap code, note and remove actions for each mark.](manual-img/22-grifo-menu.png)

The numbers next to the codes, in the Coding tree, count only the open document (that is what **this doc.** says). The totals of the project are in the Scheme and in the Charts.

#### Common situations when marking {#marcar-casos}

- **The highlight came out too short or too long.** You cannot drag its edge. Select the passage with the right limits, apply the same code and remove the old highlight with right click ▸ **✕**. If it had a note, copy its text first.
- **Two codes on the same sentence, or a code just for one word inside a passage already marked.** Select over the highlight as if it were not there. The marks live together, and the right click shows each one separately.
- **An *in vivo* code: the person's words become the name of the code.** Select the expression, copy it (`Ctrl+C`), open the menu with the right click, paste into the search (`Ctrl+V`) and press `Enter` twice: the code is born with those words, already applied. In the example study, *Trabalho invisível de verificação* ("invisible work of checking") came about this way, from something said in ENT-02.
- **Keeping the strongest quotes.** Create a code for that (in the example, *Citação emblemática*, "emblematic quote") and apply it on top of the thematic code. When you write, **Reading ▸ Passages** gathers them all; crossed with a theme, in **Co-occurrence with**, what is left is the best of that theme.
- **Reading with fewer highlights on the screen.** In Coding, the [funnel](#buscar) shows only the codes you choose. For the clean text, open the document in [Reading](#leitura) and untick **highlights**.
- **I changed my mind about the code, not about the passage.** Right click ▸ **⇄** swaps the code and keeps the passage and the note.

#### Filling in the document's attributes {#preencher-categorias}

While a code marks passages, an **attribute** answers a question about the whole document (source type, organization, date, overall position) and feeds filters, Reading folders and the **Code × Attribute** cross-tabulation.

On the **Coding** screen, open the **Attributes** tab of the right panel and fill in the fields of the open document. At the top, **This document’s attributes** explains the panel: it comes open the first time and, once you collapse it, it stays collapsed in this browser. The bar just below shows how many attributes you have already answered, and **pending only** hides the ones filled in.

The definition of each attribute (the filling instruction) comes collapsed, so the list fits on the screen: click the name, next to the arrow, to read it, and again to collapse it. The answer field always stays in view. Choosing from a list, ticking a box or clicking **Yes** or **No** already saves; text, numbers and dates wait for **Save** (or `Enter`). An attribute you have not answered yet shows **no answer** next to its name. In collective projects, your colleagues' answers and the **Reference** appear below the field, which stays empty: it holds **your** answer.

![Attributes tab of ENT-04 with two answers given, the instruction of Posição na hierarquia open and, below each field, the colleagues' answers and the reference.](manual-img/10-categorias-ent04.png)

To create attributes, change values or write instructions, click **Manage the attribute scheme** at the end of the tab (or open [Scheme ▸ Attributes](#esquema-categorias)). If the data is already in Excel, [import it](#atributos-planilha) instead of typing.

#### Passage note {#nota-trecho}

Click a highlight to open its note in the **Memos** tab of the right panel (with overlaps, use the **✎** of the mark you want in the highlight menu). Write it and click **Save**. The note appears on mouse-over, follows the passage in Reading and goes out with the quotation in the **ATI** and the **W3C**. Use the note to explain *this* passage; the document memo for the case; the project memo for what holds for the whole study.

#### Searching, similar terms and filter {#buscar}

- **find**, in the reader bar: searches the open document, from where you are reading on (`Enter` / `Shift+Enter` move forward and back).
- **search all documents…**, in the header of Coding and Reading: opens the project search, grouping matches with context by document; clicking takes you to the exact spot, and the window reopens at the match where you stopped. It supports match case, whole word and regular expression.
- **`≈ similar terms`**, next to that box (just the `≈` in a smaller window) and also inside the project search: it suggests words **from the corpus itself** with a close meaning (for example, searching *medo*, "fear", suggests *receio*, *susto*, *risco*, *pânico* and *preocupação*: apprehension, fright, risk, panic and worry). You click the terms that fit, and the passages they bring in appear marked with `≈ term` in the list. It runs 100% in the browser (it downloads a light model the first time), without sending data anywhere.
- **Funnel (code filter):** shows only the highlights of the selected codes; choosing a family includes its children. If you apply a code outside the active filter, the mark is saved normally, but it only appears when you clear or adjust the filter.

The search shows where the word is. To **code** what it found, see below.

![Search across all documents with ≈ similar terms active for medo, the suggestions receio and preocupação selected and results marked with ≈ receio.](manual-img/26-termos-parecidos.png)

#### Coding every occurrence of a word {#codificar-ocorrencias}

This is the lexical search with autocoding of other programs: you give the words, the app finds the occurrences in the whole corpus, and you approve them. It uses no AI and works offline, with the project's AI turned off.

1. Open **Code ▸ Auto-coding ▸ Repeat Coding** and click **Free text**, at the top.
2. Write one term per line (*intern*, *trainee*, *junior*). Whole word comes on; you can match case and use regular expressions, such as `intern.*`.
3. In **Code to apply**, on the right, choose the destination and click **Find matches**.
4. Read each occurrence in context, reject the ones that do not fit and click **Apply N coding(s)**.

With **Free text** off, the same screen starts from the codes ticked on the right: it looks, in the rest of the corpus, for text identical to what you have already coded with them. That is how you [close the redaction of a name](#repetir-censura).

> The mark is as long as the term, not as the sentence around it. That suits names, acronyms and fixed expressions. For a theme, use the occurrences as a **reading lead**: open each one, read around it and mark the passage that makes sense.

#### When the document is a difficult PDF: original view, OCR and area {#pdf-ocr}

For most texts (native `.txt`, `.md`, `.docx` and `.pdf`), you upload and start coding straight away. When a PDF came in scanned, badly extracted or containing visual annotations, the reader offers four tailored features (if you want to try them without uploading your own PDF, the [collective example corpus](#coletivos) includes two ready PDFs; on uploading original PDFs to the group cloud, see [Keeping the server up to date](#servidor-dia)):

- **original / text:** in the reader bar, switches between the real PDF page (with zoom and the highlights drawn on it) and the codable text, at the same point of the reading. On the page, you select, code, click the highlights and use **find** as in the text; `PageDown`, the space bar and the mouse wheel go down and, at the end, turn the page, and **Pages** opens the thumbnails and the contents of the PDF. Headers, footers and page numbers that repeat show on the page and are not in the text, so they take no code. Each passage keeps the number of its source page (**p. N**).
- **`⚠︎ extraction` warning:** flags suspicious text (empty document, almost no spaces, corrupted characters such as `Ɵ` or replacement characters, or low-confidence OCR). Hover over it to read the reason.
- **OCR in the browser:** open **⋯ ▸ ◎ OCR: read scanned or unreadable pages**. Recognition runs locally on your computer, page by page, keeping readable native pages (it downloads the model only the first time and needs the network for that step). After it, the words it read can be selected over the image of the page itself. Run OCR **before** coding: replacing the text can shift marks, and the app warns how many would be affected.
- **Code by area:** useful for margin notes, stamps, boxes or tables that did not become running text. In the **original** view, click **Code by area**, drag a rectangle over the region, correct the recognized text in **Review area text** and click **Apply and code** (`Ctrl+Enter`). The text enters the document linked to the page and to the code; the rectangle stays clickable on the page.

![Scanned field note in the original view, with the extraction warning in the bar and Code by area active over a margin note.](manual-img/08-nc01-area.png)

#### Editing the title, cleaning the text and deleting a document {#editar}

For one-off corrections to the imported text (OCR errors, stray line breaks or leftover footers), open **⋯ ▸ edit title and text**. When you click **Save**, QualiLab automatically **re-anchors** the existing highlights, asks beforehand when the edge of a mark fell inside what you rewrote, or when its whole text was erased (the mark leaves with it), and records the edit in the [Audit trail](#trilha-auditoria) (**Cancel** discards it). You can open another document in the middle of the edit and come back: the text is still there. Do not use text editing to anonymize: that is the job of [redaction codes](#censurar). **delete document** removes the document with its marks, answers and notes. Before editing or deleting material that is already coded, create a [mirror](#espelhos).

---

### Scheme: codes, attributes and code definitions {#esquema}

In **Read and organize ▸ Scheme**, you prepare and review the whole research instrument: the tree of **Codes** (with definitions, colours, map and connections) and the set of document **Attributes**.

#### Creating codes and families {#criar-codigos}

In **Scheme ▸ Codes**, organize the whole tree (the right click on any node opens **Edit code** and **Subcode here**). You can also create codes straight from the **Code** tab (**＋ code (top level)** and **＋ subcode**) or while marking a passage (**+ Create new code**).

**The family rule:** a code either **groups** subcodes or **takes passages**, never both at the same time. A code with children is a **family** (hollow square, it adds up the codings of its descendants); a code without children takes highlights (filled square). A loose code at the top is at **level 0**.

![Scheme tree in Scheme ▸ Codes showing hollow families, filled codes and counts.](manual-img/14-arvore.png)

When a code **that already has passages** gets its first subcode, the **“name” is about to become a family** window asks you to indicate which passages go to the new child; the rest go to **«name» (general)**, a visible pending item for later sorting. Click **Convert** to confirm.

#### Code definition {#verbete}

The **code definition** is the code's memo: definition, what it includes, what it excludes and a tie-breaking rule. Write it in **Scheme ▸ Codes**, in **Memos ▸ Codes** or, without leaving the text, in the **Memos** tab of the right panel (**Code memo**). In the **Code** tab, clicking a code with no text selected shows the definition card below the tree for quick reference.

![Definition of the code Uso na sombra ("shadow use") on the Memos screen.](manual-img/16-verbete.png)

#### Creating and configuring attributes {#esquema-categorias}

Open **Scheme ▸ Attributes** (or **Manage the attribute scheme** at the end of the **Attributes** tab in Coding). Each card has a name, type, values, **Allow “Not informed”** and, for lists, **Allow “Other”**; the **⠿** handle reorders the cards. Drag the values of a list to change their order, which is the one of every list and chart (with the keyboard, `←` and `→`); click **✎** (or double-click the value) to rename an option and carry along every answer already filled in with it (in the cloud, this requires an updated server). The **description / instruction** guides the filling in and goes along with what is sent to the AI. Name and description only take effect when you click **Save** (to avoid changing the rule by accident); type and values take effect immediately, and the app asks first if some document already has an answer that would no longer fit (it is kept, marked as **not in the list**). Deleting an attribute deletes every answer already filled in.

| Type | How it is filled in | Typical use |
|---|---|---|
| **Closed Text** | Drop-down list, one value | Source type, organization, position |
| **Multiple Choice** | Visible buttons, one value | Short classifications or judgments |
| **Checkbox** | Buttons, several values | Several simultaneous attributes |
| **Number** | Numbers only (accepts decimals such as `12,5`) | Age, size, duration |
| **Date** | `DD / MM / AAAA`, optional parts (`//2026`), or **Not informed** | Date of collection or regulation (enables the **Time** chart) |
| **Yes/No** | Two buttons | Binary criterion |
| **Open Text** | Free field; does not enter cross-tabulations | Descriptive summary and observations |

![Attribute scheme as editable cards, with the field type, the instruction and the options of each one.](manual-img/11-esquema-categorias.png)

#### Tree colours {#cores}

The colour comes from the top-level family and gets lighter at each level of the tree. In **Edit code**, adjust **Family colour**, **Saturation**, **grey** (neutral, useful for a code such as "disregard": only the colour changes, the passages still count) or **unused** (a colour far from the ones the other families use); the change spreads to the subcodes. The same editing window also holds the **⦸ Redaction code** option, explained in the next chapter ([Redacting the corpus](#censurar)).

#### Tidying the tree: which gesture to use {#reorganizar}

It all happens in **Scheme ▸ Codes**. Clicking the name of a code opens its **Details** panel, on the right; the **checkboxes** at the left of the names are for acting on several at once.

| I want to… | I do |
|---|---|
| Change the name | Click the code, write in the field at the top of **Details** and click **Save** |
| Put a code inside a family | **Details ▸ Move into family…** |
| Put several at once | Tick the boxes and use **group or merge › ▸ Group** |
| Take a code out of a family | **Details ▸ Promote to level 0**: it goes back to the first level |
| Change the order | Drag by the **⠿** handle (only between siblings, inside the same family) |
| Make two codes one | [Merge](#juntar-codigos) |
| Make one code several | [Split into subcodes](#dividir-codigo) |
| Delete | **✕**, on the row of the code: it also deletes its subcodes and **all its marks** |

#### Renaming and moving codes {#mover-codigos}

**Renaming** touches no passage: they all start showing the new name. You can also do it in Coding, with a right click on the code ▸ **Edit code**.

**Move into family…** asks for the **Parent code**: an existing family, any other code or **＋ create a new one**. Passages, notes and the definition go along. If the destination already had passages of its own, it becomes a family, and the app tells you that those passages go to a **(general)** subcode inside it.

![Details panel of the code Citação emblemática with Move into family open and the family Trabalho e hierarquia chosen.](manual-img/14a-mover-familia.png)

**Taking a code out of a family** is **Promote to level 0** (the first level of the tree). A family that loses all its subcodes goes back to being an ordinary code, which can take passages.

In the [Map](#mapa-conexoes), the same is done with a right click on the bubble ▸ **move inside another one…**.

#### Merging two codes into one {#juntar-codigos}

Use it when two codes say the same thing. In collective projects, only admins merge.

1. Read both. The book icon, in the panel, opens the passages of each code; when you come back, the selection is still there.
2. **Copy the definition** of the code that will disappear, if it says something the other does not: the text **does not pass** to the code that stays.
3. Tick both boxes, click **group or merge ›** and choose **Merge**.
4. Choose the code that **stays** (the most used comes ticked) and click **Merge**.

![Details panel in Merge, with two codes ticked in the tree and the choice of which one stays.](manual-img/17-mesclar.png)

Passages, notes, subcodes and connections of the others pass to it, and so do their boxes in the [canvases](#quadro-conexoes); the others are deleted. A connection that would be repeated, or that would link the code to itself, goes away, and the app says how many. A family cannot be merged into one of its own subcodes.

#### Splitting a code into subcodes {#dividir-codigo}

Use it when a code has grown too big and gathers different things. In the example, *Uso na sombra* ("shadow use") mixes people who use a personal account and people who hide the use from their bosses.

1. Click the code and **⑃ Split into subcodes**.
2. Name each new subcode. Each one gets a column and a number.
3. Go through the passages with `↑ ↓` and press the number of the destination. A passage can go to more than one; **Mutually exclusive** limits it to one, which the comparison between coders usually requires.
4. Click **Split the code**. What was left without a destination goes to **(general)**, inside the family, and waits for you to decide.

![Split screen with the passages of Uso na sombra in rows, two columns of new subcodes and the bar showing how many already have a destination.](manual-img/17a-dividir.png)

> Merging, splitting and deleting **have no Ctrl+Z**. The app keeps a mirror first (one every 10 minutes at most). Before a big tidy-up, make your own: a [manual mirror](#espelhos), with a name.

#### Code map and connections {#mapa-conexoes}

At the top of **Scheme ▸ Codes**, switch between **Tree** and **Map**. In the map, each bubble represents a code (size proportional to the codings, family colour) and its position is saved. Drag bubbles, use **fit** to frame them, **arrange** to recompute the layout and **links** to show the hierarchy. The mouse wheel controls the zoom (from far, only the names of the families show), the **✥** icon (or `Space` + drag) moves the frame, `Ctrl+click` or a lasso selects several nodes and the **right click** on a bubble lets you move, merge, create a subcode and delete.

![Map view of the scheme with Proibição informal ("informal ban") selected and its connections in the Details panel.](manual-img/18-mapa-conexoes.png)

A **connection** records an interpretive relation between two codes (or between a code and an attribute). In the **Details** panel of a code (or an attribute card), open **Connections ▸ + connect** and choose the **Relation** (*is associated with*, *is part of*, *is cause of*, *contradicts*, *is a*, *is property of*, or create one with **new relation…**), the **Arrow** (with an arrow, no arrow, or on both ends) and the target; a **Comment** and a passage as **Evidence** are optional. The sentence at the top of the window shows the whole connection, with the arrow drawn, starting from the code or attribute whose panel is open; in a relation with an arrow, **reverse** swaps the two sides, and the app warns when the connection in the opposite direction already exists. In the panel's list, an incoming connection is written with the other side as the subject (*Pressure from the boss is cause of this code*).

The pencil next to a connection opens the same window to **edit** it: the relation, the arrow, the sides, the comment and the evidence. The arrow belongs to the relation, not to a single connection: changing it changes every connection that uses that relation, and the window says how many before you save. In a [collective project](#coletivos), only whoever created a connection, or an admin, can edit or delete it (one that came from an import, or from somebody who has left the project, belongs to nobody: only an admin changes it); and only an admin can change the arrow of a relation that already exists and open **manage relations…**, where they also rename relations and delete the ones nothing uses.

A connection is a claim of yours, with authorship, not a count (for overlap in the text, use the Co-occurrence chart). Connections travel in `.qualilab` and `QDPX`. To put together the drawing of a hypothesis, with only the codes that matter to it, use the [Connections canvas](#quadro-conexoes): the button **draw boxes and arrows, on the Canvas**, in the same panel, takes you there.

---

### Redacting the corpus {#censurar}

#### Marking redaction codes and applying them to the text {#codigo-censura}

Create a redaction family in the **Scheme** (for example, **Censura**, "Redaction", with **Pessoa**, **Organização** and **Lugar ou caso identificável**: "Person", "Organization" and "Identifiable place or case"), open **Edit code** and turn on **⦸ Redaction code**.

The mark applies to the whole family: any subcode created in it or moved into it is born redacted (the app warns how many passages become masked). Taking a code out of the family does **not** turn redaction off; unmarking requires an explicit action on the code itself. If an imported or older file brings a subcode inside a redaction family **without** the mark, QualiLab treats it as redaction all the same in everything that leaves the app (reports, ready pieces, AI and assistants). Redaction codes stay out of connections and out of AI reorganization.

When you apply a redaction code to identifiers in the text, the passage gets a **hatched box** in the reader and stays readable so you can work (be careful when projecting or sharing your screen).

![Redacted passage with a hatched highlight in the reader, still readable while you work.](manual-img/27-censura.png)

#### Closing every occurrence of a name {#repetir-censura}

Redaction protects only the marked **passage**, not the word across the corpus. To find the other occurrences without relying on AI, use **Code ▸ Auto-coding ▸ Repeat Coding**, in two passes:

1. **What is already marked.** Tick the redaction code in the panel on the right and click **Find matches**: the app looks, in every document, for the same texts you have already redacted.
2. **The variants.** Click **Free text**, write one term per line (*a Castilho*, *Dr. Sérgio*, acronyms), choose the redaction code in **Code to apply** and search again ([steps](#codificar-ocorrencias)).

In both, review each occurrence in context, reject the ones that do not fit and click **Apply N coding(s)**. The app does not identify synonyms or indirect clues: human review is still indispensable.

![Repeat Coding listing identical occurrences of a name not yet redacted, for approval one by one.](manual-img/28-repetir.png)

#### What redaction masks and what it does not {#censura-saidas}

| Where it appears | How the redacted passage comes out |
|---|---|
| Reader (Coding and Reading) | Whole, in the clear, with a hatched box |
| Card previews (`Reading ▸ Documents`) | Masked |
| Standard Report, ATI and W3C | `[trecho censurado]` ("redacted passage"); redaction codes disappear |
| Ready pieces, Evidence board and *Copy as quote* | `[censurado]` ("redacted") in place of the redacted part; redaction codes disappear |
| Analyze with AI and Auto-coding | `[trecho censurado]` (unless explicitly included in Analyze) |
| Explore with AI and *Use in my assistant* | A `█` bar of the same length; redaction codes disappear |
| Charts (*Ignore redaction*) | Out of the counts and masked in the Word cloud |
| **`export ▾`** (`.qualilab`, JSON, CSV, QDPX) | **Whole, in the clear** (on purpose, for lossless interchange) |

One exception protects what the mask hides: the **analytic note** of a passage that touches a redacted stretch stays out of the ATI, the W3C, the Evidence board and everything that goes to an AI model, because next to the `[censurado]` it could give the name away; the screen tells you how many notes were left out. Apart from that, redaction does **not** reach document titles, attribute values, memos or the other passage notes. To turn this technical protection into anonymization that is safe to publish, see [Anonymization and the publication copy](#etica).

---

### Reading, memos, charts and history {#ler-contar}

#### Reading by documents and by passages {#leitura}

In **Read and organize ▸ Reading**, you read the corpus with no risk of creating highlights by mistake, in two ways: a whole document, with the codes in the margin, or every passage of a code, from every document. In [collective projects](#coletivos), the **`View:`** selector at the top chooses the layer shown.

**▤ Documents** opens in folders: **All**, **No attributes yet** and one folder per attribute. Each card shows pages, the number of passages and a preview with redaction already masked.

![Reading ▸ Documents organized in the folders All, No attributes yet and folders by attribute.](manual-img/36-leitura-documentos.png)

Inside the document, the margin on the right carries the **name of each code**, at the height of its passage and with a bracket in its colour:

- **Click the name, or the highlight,** to read the analytic note right there and see who marked it. An icon tells which codes have a note; a click elsewhere closes it. **open it in Coding →** takes you to the passage, to edit.
- **Above the sheet,** **Folders** goes back to the folders and **Code** opens the document in Coding; the arrows **‹ ›**, beside the title, move to the previous and the next one.
- **The highlights box** turns the colours and the names on or off: without it, what is left is the clean text.
- **Right click on a highlight:** **Copy as quote** copies the passage with redaction applied and the reference of the source, ready to paste into Word; **Use in a board** takes the passage to the [Evidence board](#quadro-evidencias), already ticked. With text selected, the right click is still the browser's menu, except in a collective project, where the same menu brings **I agree** and **I disagree**.

![Document open in Reading, with the names of the codes in the margin and the analytic note of a passage open beside it.](manual-img/36a-leitura-margem.png)

In a narrow window there is no margin, and a click on the highlight shows the same below the text.

**✎ Passages** opens one folder per first-level code and lists all the excerpts of a code, grouped by document. Clicking the text opens the document at the exact spot. In the corner of each card, **add a note** opens the analytic note and, where there is one already, an icon shows what was written and by whom. In collective projects, the same stretch marked by several people appears only once, with a balloon per author and the **✓ reference** badge; admins can consolidate right there, with **Accept into the reference →**.

![Reading ▸ Passages with Uso na sombra showing 13 passages and 22 codings, authors and notes.](manual-img/37-leitura-trechos.png)

> **Two units:** a **passage** is a distinct piece of text; a **coding** is each application of a code. In collective projects, *13 passage(s) · 22 codings* means 13 pieces marked 22 times in total across the layers. The tree and the Charts count **codings**.

#### Reading what one group said about a theme {#cruzar}

This is the most common query of a comparative analysis: *what do the partners say about hallucination? And the interns?* There are two ways, depending on where you start.

**You already know what you are looking for.** In **Reading ▸ Passages**, open the code and narrow it down:

- **Filter by attributes**, on the right, chooses the documents (*Posição na hierarquia: Sócio(a)*, "Position in the hierarchy: Partner"). The filters add up.
- **Co-occurrence with:** keeps only the passages that overlap another code. The menu is the same one that applies codes, it takes a whole family, and **and also…** adds a third.

**You want to see where the difference is.** In **Charts ▸ Code × Attribute**, choose the attribute and read the whole table. **Clicking a cell** opens, in Passages, what was coded with that code, in that group.

![Code × Attribute chart crossing the codes with the position on the use of AI; each cell opens the corresponding passages.](manual-img/39-graficos-codigo-categoria.png)

An empty cell also tells you something: it may be the group's silence, or coding still to be done. Read its documents before concluding.

#### Memos {#memos}

**Read and organize ▸ Memos** gathers in the side index (with search by title and content): **Project memo**, **Documents**, **Annotated passages**, **Codes** (code definitions) and, in the AI part, **Saved conversations**, **Memo for the AI**, **Saved prompts** and **Project memory**. Annotated passages come by document, in the order of the text, and **see in the document** opens each one in Reading; the browser's **Back** button brings you back to the note. What you write in a memo is stored when you click **Save** (or `Ctrl+S`); until then you can open other memos and come back. The **Project memo** does not go to the AI automatically: only the **Memo for the AI** (and whatever you tick in **Configure Prompt**) goes into what is sent.

#### Audit trail {#trilha-auditoria}

**Keep track ▸ Audit trail**, the last entry of the menu, is the history of the project, by day, with time and author: the **operations** (imports, consolidations, merges, splits, text edits, batches, mirrors, exports and configuration changes) and **each individual action** (creating, renaming or moving a code, creating or changing an attribute, applying and removing a code, answering an attribute, writing a note).

![Audit trail screen, with the bars per day at the top, the timeline in the centre and the filters on the right.](manual-img/40-trilha-de-auditoria.png)

- **Undo:** your last ten individual actions have the **undo** button, in the same browser and as long as nothing has changed over them. It covers applying and removing a code, answers, notes, codes or attributes created or changed, and document names. Moving a code, marking it as redaction and the operations do not have the button. Undoing becomes one more row of the trail.
- **Bars at the top:** how many actions there were each day (or week, month, year, depending on how long the project has run). Click a bar to see only that period; click it again to go back.
- **Search:** type the name of a code or document to see everything that has happened to it.
- **Filters panel:** **Operations only** hides the actions one by one; and there are filters by type, by person and by the documents and codes most often named. Filters add up, and **Clear filters** undoes them all.
- **Summarised rows:** three or more equal actions in a row, by the same person on the same day, become one row that opens with **see one by one**. The automatic mirror appears as the mark *mirror saved before* on the operation that caused it.
- **Export CSV:** takes the whole trail, even with a filter on.

The trail does not keep the text of passages, notes and free-text answers, nor deleted content, and does not record reading or navigation. To take an operation back, use the [mirrors](#espelhos). In the Report it appears as the **process history**.

#### Charts that lead back to the text {#graficos}

In **Analyze ▸ Charts**, one figure appears at a time, with a number, a title and a declarative **baseline** (*Base · documents · codings · layer · filters*) ready to copy into the caption. **SVG** and **PNG** download the figure. When you come back to Charts, they reopen on the chart you were looking at, and the browser's **Back** button goes from one chart to the previous one.

| Tab | What it shows | Important detail |
|---|---|---|
| **Frequency** | Applications per code (`Top: 10 / 25 / 50 / All`) | Counts codings |
| **Word cloud** | Most frequent words in the coded passages | Click a word to send it to **⦸ Ignored words** (accepts wildcards such as `entrevistad*`) |
| **Co-occurrence** | Matrix of pairs of overlapping codes | Configurable X and Y axes |
| **Code × Attribute** | Distribution of codes across the values of an attribute | With no reference yet, it counts the answer of each person. The `(no value)` column points to documents with no answer |
| **Connections** | The [connections](#mapa-conexoes) of the project. It opens on the **[Canvas](#quadro-conexoes)**, which you put together; **Network**, **Matrix** and **Table** show all of them | With more than 24 connections, the **Network** opens on the **neighbourhood** of the code with the most connections (change the centre in the bar, or choose **see the whole network**); the **Matrix** goes up to 15 nodes; beyond that, use the **Table** or filter by relation type |
| **Coverage** | % of the corpus characters covered by each code | Overlap of the same code is counted only once |
| **Time** | Codings per year | Appears when there is an attribute of type **Date** |
| **Coders** | **Output:** how many codings each person made. **Agreement:** how many people used each code (in [collective projects](#coletivos)) | It is not a percentage of agreement, nor kappa: two coders can use the same code on different passages. Agreement passage by passage is in [Reconciliation](#reconciliacao) |

![Co-occurrence matrix in Charts showing the baseline just below the title.](manual-img/38-graficos-coocorrencia.png)

**Clicking a bar or cell opens the corresponding passages** in **Reading ▸ Passages**, keeping the same filters. The charts come out as images; to have the numbers in a spreadsheet, use **export ▾ ▸ CSV (coded passages)**. In the right panel, **Filter by attributes** narrows the documents, **Ignore redaction** (on by default) excludes redaction codes and masks the text in the Word cloud, and **Patterns on the bars** makes the chart easier to read when printed in black and white.

#### Connections canvas {#quadro-conexoes}

In **Analyze ▸ Charts ▸ Connections**, the **Canvas** is a blank sheet for putting together a hypothesis with only the codes and attributes that matter to it. There are three gestures:

1. **Bring:** drag a code or an attribute from the list on the right to the sheet, or click its name to place it in the middle. If the project already has connections, the button **bring the N that already have connections** sets up the first drawing at once.
2. **Connect:** rest the mouse on a box and pull one of the dots on its edge to the other one (or `Alt` + drag). While the canvas has no arrow yet, the dots stay in sight. The **New connection** window opens with both sides chosen: pick the **Relation** and the **Arrow**, and click **Connect**.
3. **Arrange:** drag a box to move it and the background to pan; the mouse wheel zooms. The **arrange** button brings connected boxes closer; right after it, **undo** appears, which goes back to the previous layout.

![Canvas with five codes of the study connected by arrows, the card of one connection open in the corner and the list of codes on the right.](manual-img/38a-quadro-conexoes.png)

The arrows are the project's [connections](#mapa-conexoes), not a separate drawing: one you create here appears in the **Scheme**, the **Network**, the **Matrix** and the **Table**, and one created in the Scheme appears here when both ends are on the canvas. That is why there are two different gestures: **take off the canvas** (or the `Delete` key, with the box selected) only takes the box out of this drawing, and the code stays in the project; **delete connection**, on the arrow's card (or `Delete`, with the arrow selected), deletes the connection from the whole project, and the app asks first.

Click a box or an arrow to open its card: the comment and the evidence of the connection, the passages of the code and the neighbours left off the canvas (one click brings each of them). A double click on the arrow, or **edit** on its card, opens the window to change the relation, the arrow or the sides. A project can have several canvases, one per hypothesis: **＋ new canvas** creates another, and the pencil next to the name renames it. Redaction codes do not go in. **SVG** and **PNG** download the whole canvas, including what is outside the screen.

In [collective projects](#coletivos), whoever can edit codes arranges the canvases and connects the boxes; renaming or deleting a canvas, and editing or deleting a connection, is up to whoever created it, or an admin. In a group cloud created before 2.0, the **Canvas** only works after **Update the server**. Canvases travel in the `.qualilab` and come out in the `QDPX` (QualiLab does not read the diagrams of a `QDPX` back yet).

---

### Auto-coding, AI and assistants (optional) {#ia}

If you prefer to work without AI, you can skip this whole chapter (the **Repeat Coding** feature, which does not use AI, is in the [redaction chapter](#repetir-censura)).

#### AI in the project {#ia-projeto}

Click the **AI badge** in the header: under **In this project**, you set whether AI is available (in a collective project, only the administration can change this choice):

| Choice | Who sees the AI screens |
|---|---|
| **On** | Everyone (in a team, except the read-only role) |
| **Admins only** | Only the coordination (in collective projects) |
| **Off** | Nobody, administration included |

With AI turned off, **Analyze with AI**, **Explore with AI**, **Use in my assistant** and the four AI assistants of Auto-coding disappear. What stays: **Repeat Coding** (local, without AI) and the conversations and memories already recorded.

#### Key, official models, prices and OpenRouter {#chave-modelos}

Click **set up key** in the header (or the **AI badge**): it is the **Your key and model** part of the window. The key serves all your projects in this browser.

![Artificial intelligence window, with the provider chosen, the key filled in and the Budget, Balanced and Most capable models, with prices.](manual-img/48-minha-conta.png)

1. **Provider:** choose **Google Gemini**, **OpenAI**, **Anthropic**, **OpenRouter**, **Azure OpenAI**, **Custom** (OpenAI-compatible API) or **Ollama (local)** (`http://localhost:11434/v1`, no API cost). A line just below tells you the route of the call.
2. **Key and address:** paste your API key (not needed for Ollama). Azure, Custom and Ollama also ask for the **base URL**.
3. **Models and prices:** on the hosted routes, click **Look up available models and price** to load the **official list** available to your key along with **OpenRouter reference prices** (US$ per million tokens, with the date of the lookup). The three quick-choice buttons then automatically show the **Budget**, **Balanced** and **Most capable** tiers among the most recent models of your key, and the selector offers *Suggested* and *Other available*. If you prefer, type any ID by hand.
4. **Save.** The **Remove the key** button takes it out of the browser.

**There is no default model.** The list always comes from the provider itself, with your key: with no model chosen, QualiLab sends nothing. The **AI** badge in the header shows the state: **amber** while the key or the model is missing, with the **set up key** notice (or **choose a model**) beside it, and **green** once it is set up, with the model in use beside it (with OpenRouter, Ollama or a server of your own, the name of the service too). Clicking the badge, that notice or the model opens this window.

**On OpenRouter:** click **Look up list and prices** to load suggestions as you type `company/model`, and use **Save as favorite** to pin your frequent models at the top under **Favorites** (with price and an indication of tool support; **Remove favorite** undoes it). Models marked **no tools** work in *Analyze with AI* and in *Suggest Coding / Attributes / Organize Codes*, but fail in **Define Attribute** and **Explore with AI**.

> **Key privacy and route:** the key stays **in this browser only**, which talks directly to the chosen provider. Exceptions: **Ollama** processes on your machine (allow the app's address in its `OLLAMA_ORIGINS` variable and, if the browser blocks `localhost`, open the app served locally); **OpenRouter** acts as an intermediary before whoever runs the model; **Azure** and **Custom**, when the model's server does not accept calls made straight from the browser, may go through the connected cloud's `ai-ask` function, which then sees the material; with no cloud connected, there is no second attempt.

**Estimated cost and limits:** each screen shows tokens and an estimate (**≈ R$**) before sending; with no price looked up, **Cost unavailable** appears along with the tokens only. In **Estimated cost (calculator)**, adjust the exchange rate and manual rates for Azure/Custom (the values are an order of magnitude and may not reflect caching or the final bill). Each request accepts about **400 thousand characters per document** (≈133 pages) and **600 thousand in total** (≈200 pages): above that, a warning band tells you exactly what was cut or left out. **Explore with AI** has a limit of its own, 250 thousand characters per conversation, because the AI reads little by little; the counter is at the bottom of the screen.

#### Auto-coding: overview and the five cards {#auto-codificacao}

**Code ▸ Auto-coding** opens on an overview with five cards (with AI turned off, it opens straight on **Repeat Coding**). In all of them, nothing is recorded until you check and click **Apply**. Use the back button in the header to return to the cards, or switch through the tabs at the top.

![Auto-coding overview with the local Repeat Coding card (includes Free text) and the four AI assistants.](manual-img/47-hub-autocodificacao.png)

| Card | AI? | What it does | Main caution |
|---|---|---|---|
| **Repeat Coding** | **No (local)** | Finds, in the whole corpus, text identical to what is already coded, or words you type ([step by step](#codificar-ocorrencias)) | Works offline and without a key; applies as a manual mark |
| **01 · Suggest Coding** | Yes | Proposes passages for existing codes (does not create codes) | Pay special attention to **≈ approximate location**; to change boundaries, refuse and mark by hand |
| **02 · Suggest Attributes** | Yes | **Normal:** suggests empty fields (filter **no value**) or diverging ones. **Blind evaluation:** 1 call per document without showing the reference layer, the Memo for the AI or the Memory | In blind mode, the **Score** separates *agrees / differs / the AI did not answer / no reference* |
| **03 · Define Attribute** | Yes (*tools*) | With at least 6 human answers, separates **training** and **held out**, induces the operational definition and tests the draft blind on the held-out cases | Read **Cases the rule does not explain**, **Points the examples do not settle** and **Cases with nothing in the text supporting the answer** |
| **04 · Organize Codes** | Yes | Analyzes the scheme (with or without samples of passages) and proposes merging, grouping, moving, renaming and promoting | Redaction codes stay out; make a [mirror](#espelhos) before applying |

**How to use each one:**

- **Suggest Coding.** Tick documents and codes in the **Material** panel and ask for the suggestions. Read each one with its reason, open **see in the document** when in doubt, and accept or refuse. It works better with a few codes at a time, and with [definitions](#verbete) written: they are what the model decides by.
- **Suggest Attributes.** In the normal mode, choose attributes and documents (the **no value** filter picks only the empty ones) and approve value by value. **Evaluate blind** is for something else: testing whether the attribute's instruction is clear. Where the AI differs from you, read the instruction again before blaming the AI or yourself; if it is ambiguous, rewrite it and evaluate again.
- **Define Attribute.** For when you classify well but cannot say what the rule is. Choose an attribute already answered, click **Propose a definition**, read the **Cases the rule does not explain** (that is where the criterion you use without noticing lives), edit the text, click **Test the definition** on the documents set aside, and only then **Apply to the attribute**.
- **Organize Codes.** Ask for the analysis and treat each proposal as a question: *are these two really the same thing?* Apply one at a time, starting with those that touch no passages (renaming, moving), and leave the merges for last, after reading the passages of both codes.

The first time you enter any AI tool (*Analyze with AI* or one of the four AI cards of *Auto-coding*), the app reminds you to open **⚙ Configure Prompt** to check instructions, memos, memory and the exact preview of what will be sent. In the **Material** panel on the right, choose documents, codes, attributes and whether text that came from **OCR** goes in or stays out. Every coding accepted from AI suggestions goes into your layer, identified as originating from AI. So does an accepted attribute answer: in **Attributes** and in **Reconciliation** it appears as **AI, accepted by** and the name of whoever accepted it, until somebody changes it by hand. Those accepted before version 2.0 do not carry this mark.

**You can leave the screen in the middle of the work.** While the project is open, the conversation, the suggestions under review and what you picked in **Material** stay as they were, and an answer on its way arrives even with another screen open. **see in the document** opens the excerpt of a suggestion; when you come back, it follows any text you corrected and does not override what you coded or answered by hand. None of this is stored in the project: closing the page, switching projects or signing out discards what was neither saved nor applied, and QualiLab asks first.

#### Analyze with AI {#analisar-ia}

1. **Scope and material:** choose **Documents** (full text), **Passages + Code** (quotations with code definitions, authorship and reference layer) or **Documents + Passages + Code**, and tick the items in the **Material** panel (with a filter by attribute when useful). Redaction codes stay out and redacted passages go out as `[trecho censurado]`.
2. **Task:** write the question at the top or choose a starting point in the **prompt library** (and click **Save** to keep your own).
3. **⚙ Configure Prompt:** choose the **stance** (*Default*, *Inductive*, *Deductive*, *Abductive* or *Custom*), adjust **Your own instructions to the AI** (shared with Auto-coding), **Injected memos**, **Project memory** and **The documents’ attributes**. What you write in the instructions or in the custom stance already goes into the analysis you start; **Save** keeps it in the project, for the next ones and for the team. Inspect the preview section by section, the cut warnings and the cost estimate (or use **Copy prompt**).
4. **Start Analysis:** carry on the conversation with follow-up questions (the initial material stays fixed). **Analyze again** starts another conversation with the current selection; **Save conversation (Memos)** keeps the answers and the configuration; **Suggest memories** proposes short sentences for you to approve before they go into the **Project memory**.

![Configure Prompt with two documents chosen: on the left, the stance; on the right, the preview of what will be sent, with the text already redacted.](manual-img/41-analisar-ia.png)

#### Checking the quotes in the answer {#conferir-citacoes}

An AI model can put between quotation marks a sentence nobody said. So, under each answer of **Analyze with AI** and **Explore with AI**, the app checks the quotes: it compares every text between quotation marks, of 5 words or more, with the material the AI received, and lists the ones that are not there. They may be a rewrite, a translation or an invention.

![Answer of Analyze with AI with three quotes; the box below warns that one of them does not appear in the material the AI received.](manual-img/41a-analisar-resposta.png)

- **The wrong document.** When the answer says which document a quote is from, the app checks that too and, if it is in another one, says which. This works with the name, a piece of it (*Interview 3*), the position in the list (*the second document*) or an attribute that only one document has (*the interview with the judge*). The warning says how it read it.
- **In Auto-coding,** the reason of each suggestion goes through the same check, and the card only gets a warning when something does not match. The memories the AI suggests are checked too, before you approve them.
- **In saved conversations,** the result goes with the text, in **Memos**. Those saved before this version are checked against the project as it is **now**: a document edited later can make a correct quote show as missing.

The check says whether the sentence exists, not whether it supports the argument. Only reading around it answers that.

#### Explore with AI {#explorar-ia}

In **Analyze ▸ Explore with AI**, you ask an open question and the model itself consults the corpus using **read-only tools** (project overview, documents, searches, codes, passages, memos and cross-tabulations).

![Explore with AI showing the question, the trail of tool calls and the answer.](manual-img/42-explorar-ia.png)

The screen opens with **Instructions the AI receives**: the fixed text, word for word, that goes before your question. Right below are the tools, as the AI reads them. After the first question, both stay at the top of the conversation, collapsed. The AI replies in the language of the interface, unless you ask for another, and quotations stay in the language of the material.

Each lookup the AI makes appears as a numbered card (**Lookup 1**, **Lookup 2**…), which you open to see what it asked for and what it received. That is how you know how much of the corpus it read before answering. Guarantees: no tool changes the project, and every redaction arrives masked in `█` blocks of the same length. It requires a model that supports tools, uses more tokens because it makes several calls and does not save on its own: **Save conversation (Memos)** keeps the questions, the answers, the consultations made for each answer and the quote check, in **Memos ▸ Saved conversations**.

#### Use in my assistant (Claude, Codex and others) {#assistente}

If you already subscribe to an AI assistant (**Claude**, **Codex**, **Antigravity (Gemini)**, **Claude Code** or **Gemini CLI**) and prefer to analyze the project there (with no extra subscription and no pay-per-use API key), QualiLab prepares a reduced, masked copy for that assistant to read through the official plugin (MCP). Open **Analyze ▸ Explore with AI** and click **Use in my assistant** (available when the project's AI is on):

1. **Install the plugin (first time only):** choose your assistant in the selector and open **See installation steps ↗** to follow the step by step. There are three main paths, equivalent to each other: **Claude** (app), through the `.mcpb` extension, installed in **Settings ▸ Desktop app ▸ Extensions ▸ Advanced settings ▸ Install extension** (double-clicking the file works on few computers); **ChatGPT** (app), through the plugin marketplace (for Codex in the terminal, install Node.js first); and **Gemini**, in Google Antigravity, by asking the agent to install the plugin from the repository address. In ChatGPT, use a conversation with local execution: the ones that run in OpenAI's cloud do not reach your folder, and the **Sol 6.2 Instant** mode did not call the tools in QualiLab's tests (prefer a mode with reasoning).
2. **Prepare and download the copy:** click **Preview copy** to inspect the content, then **Download analysis copy** (`QualiLab-MCP.qualilab`) and save the file in the **Documents/QualiLab** folder.

![Use in my assistant window after Preview copy, with the content in view and the Download analysis copy button.](manual-img/42a-assistente.png)
3. **Start the conversation:** click **Copy prompt** and paste it into the assistant so it finds the project in the folder and starts answering about the corpus. Before analyzing, it usually confirms the language of the conversation and tells you that you can read the instructions it received.

**What goes (and what stays out):** to reduce data exposure, the copy masks redacted passages with `█`, replaces titles with `D1, D2…` and authors with `P1, P2…`, and leaves out original PDFs, attributes, notes and history. Even so, the rest of the text goes in full and may be received by the assistant's provider; keep the original project separate.

**Bringing suggestions back (optional):** if you ask the assistant for coding suggestions, it can return them in a package of proposals (`propose_codings`). In the same QualiLab window, open **Review coding proposals**, paste the content or choose the `.json` file, click **Check proposals** and decide passage by passage (**Accept and code** or **Dismiss**). Nothing is recorded without your confirmation, and each accepted passage is recorded as coming from AI in the History; if the project changed after the export, download a new copy before accepting proposals.

---

### Report and publication {#relatorio}

The **Publish** group, in the left menu, has three screens: **Ready pieces**, which every project already has without configuring anything; **Evidence board**, to show the evidence for an argument; and **Report**, with the transparency outputs. The shortcut **export ▾ ▸ Publish · redaction masked** opens one of the Report outputs directly.

**If a warning says that quotes hold a text that is no longer in the document.** Each passage keeps a copy of its text and its position. The two stop matching when the document changes under the highlights, usually because OCR was run after coding. The warning, at the top of these screens, lists the quotes; in each one, **open in Reading** shows the current text, for you to code the right passage again.

Until then, it helps to know what each output publishes: the ready pieces, the Evidence board, the Standard Report, **Copy as quote**, the CSV and the JSON carry the **stored copy**; the interactive reader (ATI), W3C and QDPX, **what is at that position today**, redaction marks included. The warning appears in none of them.

#### Which output to choose when writing {#qual-saida}

| I need… | I use |
|---|---|
| One quote, already with its source, to paste into the text | **Right click on the highlight ▸ Copy as quote**, in [Reading](#leitura), or **Ready pieces ▸ Quotes** |
| A board with the quotes that support an argument | [**Evidence board**](#quadro-evidencias) |
| All the quotes, grouped by code, to reread or print | [**Standard Report**](#saidas), with the **Passages by code** section |
| All the passages in a spreadsheet, to filter in Excel or R | [**export ▾ ▸ CSV (coded passages)**](#exportar): document, code, passage, page, author and layer (without redaction) |
| The table of participants, the codebook, the frequency table or a draft of the methods section | [**Ready pieces**](#pecas-prontas) |
| A figure | [**Charts**](#graficos) or the [**Connection canvas**](#quadro-conexoes), as SVG or PNG |
| Supplementary material, for the reader to check the analysis | [**Interactive Report (ATI)**](#saidas) |
| To go on working in another program | [**export ▾ ▸ QDPX**](#exportar) |

#### Ready pieces for your text {#pecas-prontas}

These are what almost every study takes into the dissertation or the article, already assembled from the project. Each piece has **Copy for Word**, and the tables also come out as **CSV**:

- **Participants table:** one document per row, with the attributes you choose as columns. Where there is no consolidated answer and people answered differently, the answers appear separated by a slash: the table shows the divergence, it does not resolve it.
- **Codebook:** the codes in scheme order, with the definition taken from each code's [definition](#verbete) and the number of passages; families in bold. The **include one example of each code** option adds one passage of each code.
- **Quotes:** choose a code and copy any of its passages with **Copy quote**, already with the source reference. In **Source in quotes:**, choose **document name**, **name and attributes** or **attributes only**; with the last one, the document name never appears, and a document with no answer in the chosen attributes comes out as *no attribute*.
- **Code frequency:** passages and documents per code.
- **Charts:** **Open Charts** takes you to the [charts](#graficos), which export as SVG or PNG.
- **Methods text:** a draft with the size of the corpus and the scheme, how many people coded, redaction, the statement on AI use and, when applicable, the one on study design, for you to revise in Word.

The button copies a real table: Word pastes it as an editable table, with a caption, a header that repeats when the table runs onto a new page and rows that do not break; along with it goes the same content as tab-separated text, for programs that do not read tables. Number the caption in Word itself. All the pieces follow the same rule: the reference layer when it exists and, without it, the individual codings; a passage marked by more than one person counts **once**, and a family adds up the passages of its subcodes. The table columns and the reference format are kept per project, in this browser.

> **Clipboard.** What you copy goes to the clipboard like any Ctrl+C. If your system keeps a clipboard history or syncs it with other devices (on Windows, Win+V and cloud sync), the passage goes there too. With confidential material, check this setting.

![The Report's ready-made pieces: participants table, codebook, quotes, frequency and methods text, each with Copy for Word.](manual-img/43a-relatorio-pecas.png)

#### Evidence board {#quadro-evidencias}

To show the evidence for an argument, open **Evidence board** (in the menu, under **Publish**, or in **Build a board**, just below the pieces). There are three steps: **Choose a code** (the list shows each code with its number of passages), **Tick the passages** that go in (the coverage line says how many you ticked, out of how many exist and from how many sources) and **Copy for Word**.

The title is optional: without it, the board is called *Evidence: code name*. By default the board has two columns, **Source** and **Excerpt**. If a passage **contradicts** the argument, tick **contrary** on that row: the board gets the **Role** column, with ● supports and ○ contrary. The board's note states the coverage (for example, *4 of 5 cited*), so readers know from which set the passages were chosen. In **More options**, include the analytic note of each passage (the note of a passage with redacted content stays out, and the screen tells you how many) and change the reference format. The board uses the reference layer when it exists; a passage that exists only in individual coding does not appear there, and, if Reconciliation is not finished yet, a band says how many groups are missing. Besides copying to Word, you can download it as **CSV**.

You can also start from [Reading](#leitura): right click on a highlight ▸ **Use in a board** opens the board on that code, with the passage already ticked. The board in progress is kept while QualiLab is open.

![An evidence board built from one code, with the passages ticked and a preview of how it will come out.](manual-img/43b-relatorio-quadro.png)

#### The three Report outputs {#saidas}

In **Report**, choose in **Options ▸ Output type**:

| Output | For whom | What it delivers | Action |
|---|---|---|---|
| **Interactive Report (ATI)** | Readers, reviewers and supplementary material | A single HTML page that opens without internet, with highlighted documents, clickable notes and code definitions | **export HTML** |
| **Standard Report** | Results section and synthesis | Text in configurable sections (summary, documents, scheme, frequencies, distribution, passages); does not include passage notes | **copy text** or **print / PDF** |
| **Web Annotation (W3C)** | Open repositories and interoperability | A JSON-LD file with each passage as an annotation (position, quotation and note) | **export JSON** |

In the Standard Report, **Passages by code** brings the quotes of **all** the codes. To take only some, build an [Evidence board](#quadro-evidencias) for each one, or filter the passages CSV.

![Preview of the Interactive Report (ATI) with a highlighted document and a redacted passage replaced.](manual-img/43-relatorio-ati.png)

In [collective projects](#coletivos), **ATI** and **W3C** use the **reference layer** when there is one (if there is no reference layer yet, they use the individual marks), while the **Standard Report** follows the **View:** selector chosen. In large projects, click **Build the preview** on demand (exporting does not depend on the preview). **Full screen** shows the output filling the window; close it, or press **Esc**, to return with the selection and the open annotation preserved. In the ATI and the W3C, **Hide authorship** removes the names of the coders for blind review, but does not anonymize the content of the text. In the ATI and the W3C, the analytic note of a passage that touches redacted content stays out, and the **Before publishing** box tells you how many notes were left out. Check the exact reach of the masking in [What redaction masks](#censura-saidas).

**Printing another screen:** `Ctrl+P` prints, whole, what is on the screen: the document with its highlights, a chart, the list of codes. It is a working copy, in which redacted passages can be read (the page itself says so); to show it to other people, use the **Report**.

#### Statements and "Before publishing" {#declaracoes}

In the **Options** panel, check the **Before publishing** box (summary of the active mask, the limits of redaction, statements and authorship) and choose the statements:

- **Include information about AI use:** separates **availability** in the project from **usage records** (conversations, memories, and the codings and attribute answers accepted from the AI), including those from before AI was turned off, if it was. When there are saved conversations with quotes, it also says how many appeared in the material the AI received and how many did not or were attributed to the wrong document (see [Analyze with AI](#analisar-ia)).
- **Include the process history:** summarizes the number of operations recorded, the start date and the kinds of action.
- **Study design:** appears automatically (with no option to turn it off) in collective cloud projects that turned on *Attributes as study-design metadata* under [blind coding](#convites).

![Options panel of the Report with the Before publishing box and the statements on AI and history.](manual-img/44-relatorio-declaracoes.png)

Before sending a report outside the team, go through the ["Before publishing" checklist](#lista-conferencia) and prepare a [publication copy](#laboratorio-copia).

#### How to cite QualiLab {#citar}

To cite the software in articles and reports, note the **version** shown in the status bar and use QualiLab's concept DOI: `10.5281/zenodo.21935682`.

---

### Mirrors, backup and interchange {#guardar-trocar}

#### Mirrors (restore points) {#espelhos}

A **mirror** records a snapshot of the whole project at one instant, kept with the project so you can restore it later. Open the project pill ▸ **Mirrors**, write an optional label and click **Mirror now**.

![Mirrors panel showing a labelled manual mirror and the option to restore.](manual-img/45-espelhos.png)

- **Automatic** (on by default): they fire before deleting a document/code/attribute, merging, splitting, editing text and importing into a project that already has content (at most one every 10 minutes; the 5 most recent are kept) and, always, before clearing the content or converting a cloud project to individual.
- **Restore:** replaces the current state with the chosen snapshot (the project type, individual or collective, too), first creating a mirror of the state being replaced (so the restoration itself can be undone). While it runs, the screens give way to a notice, **import** and **export** wait, and everything comes back with the restored project. If it stops halfway (the network going down, for instance), the app says that the project may be incomplete: restore the same mirror again, which is still whole. In the cloud, it only starts after sending the changes that are still waiting for the network.
- **Limits:** mirrors do not keep **original PDFs**, do not roll back the **Audit trail** and do not change the team or the AI decision. Because they live in the same place as the project, **they do not replace an external copy** made in **export ▾ ▸ .qualilab**.
- **In the cloud, with the server up to date,** the mirror is made on the server itself, without downloading the project to your computer: in a big project, the difference is minutes. If mirroring takes long, [update the server](#servidor-dia).
- **In a cloud project:** the [assignment of documents](#convites) stays as it is now: each document comes back to whoever already had it, and the app counts the assignments that did not come back (the one of a document that is not in the mirror, for instance). Passages, disagreements, connections and canvases come back in the account of whoever made them; those of somebody who has left the project, with the name only. Of the **answers to attributes** and the **AI conversations and memories**, only those of whoever restores go back to that person's account: nobody records an answer in a colleague's place, not even an admin. Everybody else's come back with the name of whoever gave them and, next to it, **mirror restored by** and the name of whoever restored. Under blind coding, a person stops seeing their own answers that came back this way (and, with assigned documents too, the conversations and memories); admins still see them all. If the person answers again, the old answer stays next to the new one, and both count in the comparison between coders.

#### Exporting for work, data and scheme {#exportar}

The **export ▾** menu in the header groups the formats by purpose (remember that work and data exports come out **in the clear**, without masking redaction):

- **Work · lossless:** **`.qualilab`** (complete copy of the project, including PDFs and records; if an original PDF cannot be read, the app says so) and **JSON** (for scripts).
- **Data and scheme:** **CSV (coded passages)**, **CSV (attributes per document)** (comes back via `import ▸ update attributes`), **QDPX** (REFI-QDA, letting you choose to take only the reference layer, marks per person or everything) and **QDC** (codebook only, with each code's definition).
- **Publish · redaction masked:** opens the three [Report](#saidas) outputs directly.

#### Importing: what each entry does {#importar}

In the header, the **import ▾** menu offers two families of input:

| Input | What it does |
|---|---|
| **Documents** | The same as [**add ▾**](#enviar) in Coding |
| **Spreadsheet → documents + attributes** | Each row becomes a document ([form answers](#importar-planilha)) |
| **Spreadsheet → update attributes** | Fills in attributes of documents that already exist ([step by step](#atributos-planilha)) |
| **Spreadsheet → code passages** | Applies codes to passages that are already in a spreadsheet ([layouts](#trechos-planilha)) |
| **Zotero folder** | Each reference with a PDF becomes a document ([how to export](#importar-zotero)) |
| **`.qualilab`** | **Adds** the content of another project to this one. Documents and codes come in as new ones, even if they already exist here: it does not [put a team's copies together](#equipe-arquivo). To continue a project, use **Open an existing file** |
| **QDPX**, **`.sqlite3`** (Taguette), **`.qdc`** | Projects and codebooks [from other programs](#importar-projeto) |

Spreadsheets can be `.xlsx` or `.csv`. Every window shows what will come in before saving, and the **import summary**, at the end, lists what came in, what was ignored and what was not found: always read it. In a project that already has content, the app keeps a [mirror](#espelhos) first.

#### Bringing the answers to a form {#importar-planilha}

This is for Google Forms, Microsoft Forms and any spreadsheet in which **each row is a person** (or a case) and one of the columns is a text to be coded.

1. Download the form's spreadsheet. The first row has to be the titles of the columns.
2. In **import ▾ ▸ spreadsheet (→ documents + attributes)**, choose the file.
3. Check the role of each column. The app suggests one from the content, and you change what you want: one column is the **Text**; another can be the **Document name**; the rest become an **Attribute**, the **Document memo** or **(ignore)**.
4. Click **Import**.

![Import a spreadsheet window with six columns of a form and the role of each: date, name, number, list, checkbox and text.](manual-img/12a-planilha.png)

"Select all that apply" questions become a **Checkbox** attribute, and a column with the name of an attribute of the project answers that attribute. More answers arrived? Import the whole new spreadsheet: only the new rows come in.

> **Several open questions?** Only one column can be the **Text**. Join the answers in a single column, in Excel, before importing, or import once per question. And use a pseudonym as the document name, never the person's name.

#### Filling in attributes from a spreadsheet {#atributos-planilha}

For participant data you already have in Excel (age, position, city) and documents that are already in the project. The safest way is to start from QualiLab's own spreadsheet, which already has the exact name of each document:

1. **export ▾ ▸ CSV (attributes per document)**.
2. Open it in Excel (**Data ▸ From Text/CSV**, if everything shows in a single column), fill in or add columns, and **do not change the names of the documents**. Save as `.xlsx`.
3. **import ▾ ▸ spreadsheet (→ update attributes)**. A new column becomes an attribute: choose **Create attribute** and its type.
4. Read **What will change** and click **Apply**.

![Update attributes from a spreadsheet window creating the attribute Anos de profissão and listing, document by document, the value that will be filled in.](manual-img/12b-atualizar-categorias.png)

A blank cell erases nothing, unless you tick **A blank cell clears the answer**. A value that does not exist in a list is added to its options: check that it is not a typo. In a collective project, **Save to** chooses between the reference and your own answer.

#### Applying codes from a spreadsheet {#trechos-planilha}

**import ▾ ▸ spreadsheet (→ code passages)** finds each excerpt in the document of the same name and applies the code. Two layouts work, and the app recognizes the columns: **one row per passage** (the document, the passage and the name of the code, as in the passages CSV it exports) or **one column per code**, with the excerpt in the cell. The name of the code can be its path (`Family > Code`), and several in one cell are separated with `;`. A code that does not exist is created. The excerpt has to be literal: a summary is not found, and the window says which ones stayed out.

#### Bringing a Zotero collection {#importar-zotero}

In Zotero, right-click the collection ▸ **Export Collection**, format **Zotero RDF**, with **Export Files** ticked. In QualiLab, **import ▾ ▸ Zotero folder** and choose the whole folder. Each reference with a PDF becomes a document; type, year, authors and tags become attributes; the reference, the abstract and the notes go to the document memo.

#### Bringing a project from another program {#importar-projeto}

NVivo, ATLAS.ti, MAXQDA and QualCoder exchange projects through the open **REFI-QDA** format (`.qdpx`). In the program you come from, look for the **REFI-QDA** (or *QDPX*) project export; in QualiLab, **import ▾ ▸ QDPX**, preferably into an empty project.

| Comes in | Comes in differently | Does not come in |
|---|---|---|
| Texts and PDFs, with the original | Attributes of cases and documents become **attributes** of the document | Audio, video and loose images |
| Codes, with hierarchy and colour | Document groups become a **Checkbox** attribute | Code groups (here a family comes from the hierarchy) |
| Coded passages of text | Free notes go to the project memo | Marks made on a region of the page, without text |
| Memos and comments of documents, codes and passages | | Quotations without any code, networks and charts |

**Check right after:** the import summary; the types inferred in **Scheme ▸ Attributes**; and two or three documents in **Reading**, comparing the highlights with those of the program you came from.

**And back:** **export ▾ ▸ QDPX** takes the project to those programs. The window says what is lost: separate layers, disagreements, history and AI conversations only travel in the `.qualilab`. [Connection canvases](#quadro-conexoes) go out but do not come back. The redaction mark comes back when the file is imported here again.

**Taguette:** import the project's `.sqlite3`, with documents, tags and passages. **`.qdc`** brings the codebook only.

---

### Collective projects and the group cloud {#coletivos}

If you work alone, you can skip this section. Everything involving a team, your own cloud on Supabase, separate layers, roles, blind coding and Reconciliation is gathered here. If you received an invitation, go straight to [For those who were invited](#entrar); if you are going to set up the server and the project, continue with [For those who coordinate](#criar-nuvem).

> **Collective example corpus (to test without creating a cloud):** the individual corpus built into the app's draft button leaves out team layers so as not to confuse people working alone. To try separate layers, Reconciliation with pending divergences and the two PDFs of the fictional study (Marina, Rafael and Júlia coding; Beatriz coordinating), download [`QualiLab_synthetic_realistic_legal_ai_7.qualilab`](https://qualilab.app/examples/QualiLab_synthetic_realistic_legal_ai_7.qualilab) and open it with **Open an existing file** in Chrome or Edge.

#### How a collective project works: layers, `View:` and focus {#camadas-coletivo}

The **storage mode** (file, draft or cloud) is independent of the **project type** (individual or collective). A `.qualilab` file can hold a collective project, like the corpus above, and lets you read and reconcile what came from the cloud. But accounts, roles, blind coding and the separation between people only exist in the **group cloud** ([what you can do without it](#equipe-arquivo)).

In a **collective project**, the work is split into two **layers**:

- **Individual layer:** holds each person's codings and attribute answers, without overwriting anyone's work. In the cloud, each participant removes only their own marks.
- **Final layer (the reference layer):** holds what the coordination consolidated in Reconciliation (or sent straight to the reference layer with the **✓** button in the highlight menu). In an individual project, every mark goes straight to the reference layer.

Three extra controls appear in the interface in collective projects:

- **`View:` selector** (in Coding and in Reading): chooses whose highlights are shown (all the individual ones, yours, a colleague's or the reference layer). You always code in your own layer, even while viewing another. Under blind coding, the selector disappears.
- **`admin` button** (in the header, for the administration only): click it, and it becomes **`● focus`**. You start coding with a member's clean view, without changing your permissions (the Scheme screen is hidden meanwhile); another click goes back.
- **Attributes, memos and Charts in a team:** in the **Attributes** tab, each person answers in their own layer, and the colleagues' answers and the reference appear below the field; in **Memos**, all texts are shared with the team (even someone with a read-only role can comment), and, if a colleague saves the same memo while you are writing, the field says so: **see what is stored** shows their text before you decide; in **Charts**, the **Coders** tab always counts the individual layer ([what it measures](#graficos)), and **Code × Attribute** uses the attribute's reference value or, in a document that does not have one yet, each person's answers.

#### A team that cannot use the cloud {#equipe-arquivo}

When the ethics committee or the institution rules out any server, the team can work with a `.qualilab` file, with a limit you had better know **before** designing the study: **in a file, QualiLab counts everybody as one single person.**

- Each person's name (set it in **My account** before starting) is recorded on every mark, answer and note. But Reconciliation and the Coders chart do not tell apart who marked what, and a second person who applies the same code to the same passage adds nothing.
- **Two copies do not come together.** Importing a colleague's `.qualilab` adds their documents and codes as new ones: you end up with everything twice.

**What works:** a single file, in a folder controlled by the institution, with **one person at a time** (close it before passing it on). Divide the corpus by documents, talk about the difficult cases and record the decisions in the memos.

**If the method requires independent coding,** to compare people, use the [group cloud](#criar-nuvem). It is worth telling the committee what it is: a server created in the team's own account, with the data in São Paulo if the team wants, which QualiLab's author cannot reach. The **Where the data lives** panel has that text ready.

#### For those who were invited: joining the cloud and the project {#entrar}

In **With my group ▸ Sign in**, choose a remembered cloud or click **Another cloud…** and type the short name given by the coordination. The first time a short name points to a new server (or when you open a link received from the team), the app shows the address for confirmation (**Check and connect**) before asking for the password: check it with whoever sent the invitation.

Each participant creates their own account (**First time in this cloud? Create an account**); the password can be changed later in **My account**. When the cloud requires a code by email on sign-up or in **Forgot my password**, type all the digits from the most recent email (the code is valid for one hour). If the code does not arrive, see [When someone forgets their password](#senha-esquecida). Once you are in, **My projects** shows your list and the **Join with a code** button to accept the project invitation. Inside the project, you code and answer attributes normally in your own layer.

#### For those who coordinate: creating the cloud and the project {#criar-nuvem}

One person (usually whoever coordinates) creates the cloud a single time; colleagues just join. The cloud is a free Supabase project in that person's account: the database belongs to the group and the material travels straight from the browser to that server, without passing through QualiLab's author.

1. On the start screen, click **With my group ▸ Create my cloud**. Choose a **Short name of the cloud** (3 to 40 unaccented letters, numbers or hyphens; prefer the group's name, not a person's) and the **Region**, which is where the data is stored and cannot be changed later (**São Paulo** keeps it in Brazil; there are also Virginia, Frankfurt, Singapore and Sydney). The app already suggests the closest one, from the computer's time zone; if your research requires another, change it here.
2. Answer **Do you already have a Supabase account?**. With **Yes, I do**, you go straight to step 3. With **No, this is my first time**, the guide shows what to do in the other tab: create the account (with a real email address, because Supabase blocks accounts made with a temporary one) and the organization, on the **Free** plan, which asks for no card. When you reach *Create a new project*, stop and come back: QualiLab is the one that creates the project.
3. Click **Authorize on supabase.com**, check the organization and confirm **Authorize QualiLab**.
4. QualiLab creates the cloud, sets up the database and configures sign-in (about two minutes). Leave the tab open until it finishes.
5. In **Your group cloud is ready**, check the region where the data is kept (if the screen warns that it is not the one you asked for, and that matters for your research, do not start using it: delete the project on the Supabase dashboard and create another one). Keep the **short name** and the **link** (**Send to my email** opens a ready message in your email program). Click **Download a file with the address** to also save the **Emergency database password**, which comes collapsed on the screen and the app does not store. Then click **Enter and create my account**.

![Create your group's cloud wizard with short name, region and the manual setup option.](manual-img/46a-nuvem-criar.png)

![Final screen of cloud creation, with the short name, the link to share and the emergency password collapsed.](manual-img/46d-nuvem-pronta.png)

**Already have a server or prefer to set it up by hand?** Choose **I already have a server, or I prefer to set it up by hand** to follow five steps (*Create*, *Address and key*, *Database*, *Sign-in* and *Check*). Enter only the **public** key (`anon` or `publishable`), never the *service_role* or *secret* one.

> The cloud created by the wizard does not require email confirmation on sign-up (institutional filters often invalidate confirmation links). Nobody sees a project without the invitation code, but an invitation locked to an email protects less than it seems.

**Creating the project in the cloud:** in **My projects ▸ Create a project**, set the name, **Individual project** or **Collective project**, **AI features** and, if collective, **What each role can do** ([Roles and access rules](#papeis)). Click **Create**. The project type can be changed later in the project pill ▸ **General**: going from individual to collective loses nothing; going from **collective to individual** gathers the codings under one person and, of the attributes, keeps only the reference layer (answers nobody disagrees about go into it; the others are deleted). The app keeps a [mirror](#espelhos) first, and restoring it brings back the project type too.

![Create a project form with individual or collective type, AI features and access rules.](manual-img/03-criar-projeto.png)

#### Roles, access rules and study types {#papeis}

In the **group cloud**, the server enforces permissions directly in the database.

| Role | What it does by default |
|---|---|
| **Admin** | Everything; the administration always has exclusive control of the attribute scheme, Reconciliation and the reference layer, deletions, editing the base text, importing other people’s codings, code merges/splits, redaction codes, AI availability, saving AI-generated definitions, invitations, assignment, rules and mirrors |
| **Member** | Codes in their own layer, answers attributes, adds documents, creates and edits codes (without deleting), edits code definitions, comments and uses AI |
| **Read-only** | Reads the project and comments through memos and passage notes (ideal for supervisors and reviewers); does not code and does not see Auto-coding, AI or *Use in my assistant* |

When you create a collective project in the cloud, **What each role can do** adjusts the permissions row by row and includes the **Study design** block (**Blind coding**, **Restrictive assignment** and **Attributes as study-design metadata**). Unticking **Edits code definitions** locks the definitions for the other roles: only the coordination changes definitions, and the project window shows **definitions locked**. Four **Study types** fill everything in at once (and can be adjusted later):

| Study type | What it configures |
|---|---|
| **Open team** | Everyone sees everything (default) |
| **Inter-coder reliability** | Turns on **Blind coding** until Reconciliation |
| **Split the corpus** | Turns on **Restrictive assignment** (each person sees only the documents assigned to them) |
| **Panel of judges** | Blind + **Attributes as study-design metadata** + frozen instrument (members do not create codes, edit definitions or upload documents) |

![What each role can do block with the four study types and rules by role and design.](manual-img/04-regras-de-acesso.png)

To change it later, open the project pill ▸ **Team ▸ Assignment and secrecy ▸ Access rules…**. Each box takes effect as soon as it is clicked.

#### Invitations, assignment and blind coding {#convites}

In the project pill ▸ **Team**:

- **Who is in the project** lists the members; the administration changes each one's role there.
- **Invite** (administration): choose the **Role**, optionally an **Email** (only that person can join with the invite), tick **Reusable** if it is for several people and click **Generate invite**. QualiLab sends no email: you send the link or the code. The invite is valid for 7 days for an administrator and for 30 days for the other roles, and the list shows until when.
- **Project code** (10 characters, seen only by the administration): one for everybody, it grants entry as a **Member** through **My projects ▸ Join with a code**. **Change the code** (administration) creates another one in its place; whoever is already in the team does not have to do anything.

![Team panel, with the invite by role, the optional email lock and the sharing options.](manual-img/05-convite.png)

QualiLab **does not send email**: share with **Copy link** (it already carries the group cloud's address), **Copy code** or **Open email**. The bin icon revokes unused invitations. In **Who is in the project**, change roles or remove participants (the project is never left without an administrator).

**Who leaves and who comes back.** Someone who was **removed** only comes back with a new invite: the project code and the earlier invites stop working for that account. Whoever knows the code (because they came in with it, or have been an administrator) could return with another account, so the app offers to change it right after the removal; also check the list for an open **Reusable** invite. Someone who **left on their own** comes back with the project code, with the role they had and at most as a member. When someone stops being an administrator, the invites that person created stop working.

In **Assign documents…**, tick the document × researcher grid (the **C** badge shows who has already coded; type part of the name to find a document) or use the **automatic round-robin** (it sets how many people per document and replaces the previous plan). Without **Restrictive assignment** (in **Access rules**, in the same window), the grid is only a plan. To compare coders, assign the same document to two or more people and turn on **Blind coding** before the first highlight. While blinding is on, the reference layer, the `View:` selector, Reconciliation and *Use in my assistant* are hidden from members; if **Attributes as study-design metadata** is on, the consolidated attributes remain visible and the Report records this choice automatically.

![Assignment and secrecy window, with the grid of documents per researcher.](manual-img/13-distribuir.png)

#### Reconciliation by folders, I agree and I disagree {#reconciliacao}

Open **Code ▸ Reconciliation** (it only exists in a collective project and is hidden from members under blind coding). Individual marks are never deleted; the coordination builds the **final** layer (the reference layer). A **group** gathers overlapping marks of the same code in the same document, and the bar at the top tracks progress.

![Reconciliation entry screen with progress bar, four folders by decision and folders by document.](manual-img/31-reconciliacao.png)

| Folder | What it gathers | Expected gesture |
|---|---|---|
| **Diverge** | Different cuts, a rival code on the same passage, someone read and did not mark, or there is an **I disagree** | Read, discuss, justify and decide |
| **Everyone agrees** | Same cut and same code by everyone who read the document | Check and use **Consolidate everything** in batch (it only exists here) |
| **Only one person marked** | One person marked and the others who read did not | Decide whether the passage goes into the reference layer |
| **In the reference** | Groups already consolidated | Consult or **remove from the final layer** |

Below appear folders **By document** (the most divergent first) and **By code**. Use **Filters** to narrow by coder and attribute, **all folders** to go back to the entry screen and **previous pending / next pending** to move through the current folder.

In the **Diverge** cards, names in dotted outline show who read the document and did not mark that code, the **character ruler** shows where each cut starts and ends, and a band warns when there is a **rival code** in the same place:

- **I agree:** creates a mark of yours on the passage.
- **I disagree:** records that the code does not apply there, without deleting anyone's mark.
- **justify:** records the argument in the card's **Justifications** section.
- **Consolidate into the final** (administration): takes the decision to the reference layer (**remove from the final layer** undoes it).
- **see in the document:** opens the passage in Reading, with what is around it. The browser's **Back** brings you to the same card.

![Card in Diverge showing the boundary ruler and the participants who did or did not mark.](manual-img/32-divergem.png)

![I disagree verdict with a justification recorded in the divergence card.](manual-img/33-discordo.png)

**Attributes tab:** at the top of Reconciliation, it lists each attribute by number of divergences. Click to compare individual answers (`✓` same as the reference layer, `✗` different, `·` no reference layer) and build the reference layer (coordination): **consolidate**, beside an answer, puts that answer in it; the **Reference** field takes another one. **consolidate where everyone agrees** does it at once for the answers that two or more people gave alike, in the open attribute or, at the entry of the tab, in the whole project. In **Your answer**, each person changes their own. A blank answer does not count as a divergence.

![Attributes tab of Reconciliation with the folder for Posição sobre o uso de IA ("position on AI use") open: each person's answers and the final value, document by document.](manual-img/34-categorias.png)

**Reviewing in the Reading context:** in **Reading ▸ Documents**, the right click on a colleague's highlight also offers **I agree**, **I disagree** and **justify**, and **next pending ↓** takes you to the next highlight without a verdict.

#### When someone forgets their password {#senha-esquecida}

**Forgot my password** sends a code by email. If the cloud does not have its own email service (which is the case for clouds created by the assistant), Supabase only delivers messages to people in the account that created it, so the code never reaches the other colleagues. The **Send password recovery** button in the Supabase dashboard uses the same route and does not help either. In that case, whoever created the cloud sets a temporary password:

1. In the Supabase dashboard, open the cloud’s project and go to **SQL Editor**.
2. Paste the command below, change the password and the email, and click **Run**.

```sql
update auth.users
   set encrypted_password = extensions.crypt('temporary-password', extensions.gen_salt('bf'))
 where email = lower('person@example.com')
returning email;
```

3. If the email appears in the result, the password has changed. If nothing appears, there is no account with that email.
4. Give the password to the person, who signs in with it and changes it in **My account**.

For the codes to reach everyone, set up an email service in Supabase, under **Authentication ▸ Emails ▸ SMTP Settings**.

#### Keeping the server up to date, PDFs in the cloud and offline work {#servidor-dia}

Some versions of QualiLab update the structure of the database. If the server is behind the app, the status bar shows **server out of date**. Whoever administers the Supabase account clicks **Update the server ▸ Update through supabase.com** to apply the update without touching the data (it runs completely or not at all). The manual alternative (**I prefer to do it by hand**) is to run `schema.sql` in the Supabase SQL editor, an operation that is safe to repeat. Do it soon: without it, renaming an attribute option and opening the [Connection canvas](#quadro-conexoes) may not work, and the [mirrors](#espelhos) of big projects take longer.

**Paused cloud.** On the free plan, Supabase pauses a cloud that goes about seven days with almost no use. The data is still kept, but nobody gets in until it is brought back. QualiLab warns that **the cloud is not answering and seems to be paused**: whoever created it clicks **Bring the cloud back ▸ Bring it back through supabase.com**, authorizes and waits a few minutes; the others in the group only have to tell whoever created it. By hand, the button is **Resume project**, on the Supabase dashboard. A cloud can be brought back for up to a year after the pause; before a long break, download a `.qualilab`.

- **Original PDFs in the cloud:** when you upload a PDF, QualiLab asks whether the **original file** also goes up to the server. It contains the whole document (which the database administrator and the team will be able to open); if you do not upload it, the **original** view and OCR on another device are not available.
- **Scheme synchronization:** passage marks and attribute answers show up live for colleagues. New or changed documents, codes and attributes arrive in a few seconds (or in about a minute, if somebody is using an earlier version of the app), and a code that was just created arrives with the first passage marked with it. Connections and canvases require reloading the page (`F5`).
- **Offline work:** if the internet drops while you use the cloud, the project pill warns of the disconnection and day-to-day actions (codings, attributes, verdicts and notes) go into a local queue in this browser; the **N changes waiting to be sent · try now** notice lets you resend when the network is back. Structural changes (documents, code tree, connections, canvases, imports) require a connection and warn immediately if they fail; on the [Canvas](#quadro-conexoes), what could not be saved goes back to what it was. To work offline for a long time, export a `.qualilab` beforehand.

---

## Part 2 — Making the most of QualiLab {#parte-2}

### Before you start: ethics, sensitivity and design {#antes-de-comecar}

#### Classify the material before importing it {#classificar}

| Level | Example | Group cloud | Remote AI | Publication |
|---|---|---|---|---|
| **Public or synthetic** | Public decisions, open data, fictional study | Yes | Yes | Yes |
| **Sensitive** | Interviews without a formal restriction on leaving | Yes, knowing who administers the server (São Paulo region) | With your own key and redaction checked, or a local model | Case by case, via the publication copy |
| **Restricted or confidential** | A committee that forbids the data leaving, identifiable clinical data, sealed court proceedings | **No** (use only a local `.qualilab` file) | **Off**, or **local Ollama** with the app running locally | **No** |

When in doubt, treat the material at the most restrictive level. The group cloud protects the material from third parties and controls roles, but whoever administers the server on Supabase can reach the database. The **Where the data lives** panel, in the project pill, summarizes, in language ready for an ethics committee, where the material is stored and who can access it.

#### Decide early what is expensive to change {#decisoes-caras}

Rigorous qualitative research is not the one that piles up the most codes, but the one that can explain every decision. Four choices are cheap before the first document and expensive afterwards:

- **Question and refutation criterion.** Formulate a question that says what you want to understand, in what situation and with which sources. Instead of *"how is AI used?"*, *"who checks AI answers, in which tasks and with what consequences for deadlines?"* guides concrete searches and makes clear what evidence would contradict the initial hypothesis.
- **Alone or in a team, and what for.** If independent comparison between people is part of the method (reliability or a panel of judges), the project is created collective, in the **group cloud** (in a file it [is not possible](#equipe-arquivo)), and **blind coding** is turned on before the invitations. What someone has already seen cannot be unseen.
- **Sensitivity of the material.** It defines where the project lives and whether remote AI can come in (table above and [Anonymization and the publication copy](#etica)).
- **Unit of coding.** Agree on how much text a passage takes. A practical rule works better than a rigid size: *the smallest portion that, read on its own, supports the code; include the previous sentence when it says who is speaking or what a pronoun refers to*.

#### The project memo as a methods diary {#diario-metodo}

Start the study by opening the **Project memo**: write down the question, the criteria for including documents in the corpus (what went in and what was left out), the unit of coding and the team's position. At every turn, add a dated line saying what changed, why and which earlier documents need to be revisited.

In the example study, the memo records the turning point of the analysis: *"a hipótese inicial apostava em divisão etária. Dois casos negativos (ENT-05, 57 anos; ENT-06, 52 anos) e o debate no GF-01 deslocaram a explicação para a posição na hierarquia."* ("the initial hypothesis bet on an age divide. Two negative cases (ENT-05, 57; ENT-06, 52) and the debate in GF-01 shifted the explanation to position in the hierarchy.") A note written in the heat of reading is worth more in the methods section than a page reconstructed from memory months later.

> **Rule of thumb:** every reading that changed what you think becomes a line in a memo. Rigour is not freezing early; it is making each revision intentional and traceable.

---

### The instrument: attributes and a living codebook {#livro-codigos}

#### Attributes are the axis of comparison {#categorias-comparacao}

Because attributes live in the same project as the codes, you get rid of the parallel spreadsheet and feed the Reading folders, the Reconciliation filters and the **Code × Attribute** chart directly. Make the most of this with discipline:

- **Create an attribute only if you are going to filter, compare or count by it.** Each extra column is work repeated in every document.
- **Choose the type for the analysis to come.** Number lets you sort and export as a number; Date accepts partial dates (`//2026`) without inventing days; Open Text is for reading, not for percentages.
- **Separate observable fact from interpretive judgment.** *Tipo de fonte* ("source type") is study-design metadata (remember that a focus group, a written policy and a field note have different conditions of production, even when they sit side by side in Reading). *Posição sobre o uso de IA* ("position on AI use"), on the other hand, is a judgment: it needs a tie-breaking instruction and reconciliation of the reference layer like any code.
- **The description is the instruction.** In the study, *Posição sobre o uso de IA* ends like this: *"julgue pelo que a pessoa faz ou autoriza, não apenas pelo tom emocional. Fontes institucionais e notas de campo recebem Não se aplica."* ("judge by what the person does or authorizes, not only by the emotional tone. Institutional sources and field notes get Não se aplica", "not applicable".) Changing the description in the middle of a round changes the rule of the work; that is why QualiLab only saves when you click **Save**. Record any revision in the project memo and use **Allow “Not informed”** to separate missing data from a negative answer.

#### Inductive, deductive and abductive {#inducao-deducao}

Choosing between starting to mark directly on the [Coding](#codificar) screen or building the [Scheme](#esquema) first is a choice of method. Know where each part of the scheme comes from and make it explicit in the memo:

- **Deductive:** build families, attributes and code definitions in the **Scheme** before reading, and lock the definitions for the round.
- **Inductive:** read openly, creating codes on the spot (**+ Create new code**), including [in the speaker's own words](#marcar-casos), and organize them later in the Tree or the Map.
- **Abductive (mixed):** start from a few theoretical axes, add empirical subcodes and record each version of the codebook.

Whatever the approach, avoid one code per sentence (a label that appears once is usually a detail of the case, not a theme) and keep the tree shallow, at two or three levels.

#### A code definition that decides hard cases {#verbete-decide}

The codebook is the set of code definitions, and it is what makes the tenth interview get coded with the same criterion as the first. A four-line structure settles most doubts:

> **Definition:** use of AI at work outside the approved channels or hidden from superiors.  
> **Includes:** a personal account on the phone, quickly switching tabs when the partner walks by.  
> **Excludes:** open testing led by someone with decision-making authority (→ *Experimentação de quem autoriza*, "experimentation by those who authorize").  
> **Tie-breaker:** if there is concealment from the hierarchy, it is *Uso na sombra* ("shadow use"), regardless of the device used.

The line that does the most work is **Excludes**, because it names the neighbouring code with which the boundary tends to blur. Families also have a definition, used to guide the choice among their child subcodes.

#### Pilot, adjustment, mirror and freezing {#piloto}

1. **Pilot (2 or 3 contrasting documents):** the same people apply the same definitions and compare in Reconciliation.
2. **Read what the pilot says about the instrument:** different cuts call for a delimitation rule; competing codes on the same passage call for an *Excludes* clause; a code that is never used or used for everything calls for merging or splitting.
3. **Adjust, record and mirror:** correct the definitions, note in the project memo the date, the reason and which documents will be reviewed, and save a **labelled mirror** (*End of pilot*).
4. **Freeze for the round:** in the cloud, untick **Edits code definitions** for the other roles (**definitions locked**); in a local file, record the freezing date in the memo. New ideas during the round go into a separate memo and only come in at the next phase.

---

### From coding to interpretation {#interpretacao}

#### Frequency shows where to look, it does not prove {#caso-negativo}

A number in the Charts is the start of a question, not the conclusion. Twelve codings in one long interview tell a different story from twelve spread across ten participants, and the counts vary with the layer chosen in **`View:`**. Practise the cycle **count → read → contrast → revise**:

1. Look at the pattern in the **Charts** (note that the `(no value)` column in **Code × Attribute** reveals attributes nobody answered; click it to see the passages).
2. **Click the bar or cell** to read the real passages in **Reading ▸ Passages**.
3. **Look for the negative case:** search for where a code *should* have appeared and did not (use the project search and **`≈ similar terms`** too). Explaining the exceptions (like ENT-05 and ENT-06 in the example) strengthens the argument far more than piling up confirming quotations.

#### Reorganizing is formulating an argument {#reorganizar-argumentar}

[Merging](#juntar-codigos) claims that two codes express the same phenomenon; [splitting](#dividir-codigo) claims that the material supports an analytic distinction. Before any structural change, read all the code's passages in a row in **Reading ▸ Passages**, create a mirror and update the code definition while the criterion is fresh. The **(general)** subcode keeps the pending sorting instead of hiding decisions not yet taken.

#### Chain of memos and theoretical connections {#memos-analiticos}

| Where to write | Role in the analysis |
|---|---|
| **Passage note** | Explains why *this* passage got *this* code (goes to the ATI and the W3C) |
| **Document memo** | Summarizes the case, its conditions of production and which other cases it speaks to |
| **Code definition** | Defines the boundaries and rules for applying the code |
| **Project memo** | Records the question, the design, revisions of the instrument and theoretical syntheses |
| **Connection** | Asserts a theoretical relation between codes or attributes (*is cause of*, *contradicts*), anchored in evidence |
| **Project memory (AI)** | Facts and already refuted hypotheses that the AI must respect in the next rounds |

In the study, the memo of ENT-07 records that *"considero que o uso em contas pessoais acabou"* ("I consider that use on personal accounts has ended") is contradicted by ENT-02 and by GF-01: a contradiction that only shows up when the cases are read together. In the same way, comparing a **Connection** (what you argue) with the **Co-occurrence** (what actually overlaps in the text) often reveals gaps or discoveries. To see a whole hypothesis at once, put together a [Connections canvas](#quadro-conexoes) with only its codes.

---

### Rigour in a team: blinding and reconciliation {#cegueira}

#### Independence before the conversation {#por-que-cegar}

Someone who saw a colleague's marks before marking is not being compared: they are being influenced. **Blind coding** guarantees independent readings at the source because the server prevents members from seeing other people's work before Reconciliation ([how to configure it in Part 1](#convites)). Choose the design that fits your goal: **Inter-coder reliability** (the same documents for two or more people, blind), **Split the corpus** (assignment without overlap when the focus is coverage) or **Panel of judges** (blind with a frozen instrument).

If you turn on **Attributes as study-design metadata**, consider first whether knowing the document's consolidated attribute might bias the reading; when it is on under blinding, the Report states this configuration with no option to hide it.

#### Divergence is data, not an error to erase {#divergencia-dado}

Consolidating the **reference layer** never deletes the **individual layers**. You keep both records: what each person saw independently *before* the conversation and what the team stood by *after* deliberating. Before opening reconciliation, save a mirror of the state after the individual reading and go through the folders methodically:

1. **Diverge** first and calmly: identify whether the disagreement came from the boundary of the cut, the border between rival codes, the reading of context or an ambiguous code definition.
2. **Only one person marked:** ask whether the others missed it or one reader had a legitimate perception.
3. **Everyone agrees** last: check a sample before using **Consolidate everything** in batch (the batch only exists here so as not to run over disagreements).
4. **In the reference:** keep it as an auditable record, reopening cases if a rule changes.

**Justify by the evidence, not by seniority.** Use **justify** in the hard cases, citing the code definition and the passage (in the study, Beatriz disagreed with *Uso na sombra* on ENT-04: *"O trecho fala da falta de formação, não de uso escondido."*, "The passage is about the lack of training, not about hidden use."). Include the coders in the deliberation and record divergences that remain when there is no basis for a single synthesis: the reference layer should reflect an explicit decision, not the mark of whoever speaks loudest.

#### Reading and reporting agreement honestly {#concordancia}

- **State the layer:** with `View:` on all layers, frequency grows with the size of the team. For the study's results, analyze the reference layer; to study agreement, analyze the individual layers.
- **Double coding is not divergence:** if everyone applied two codes to the same passage, both groups end up in *Everyone agrees*.
- **The Coders chart does not measure agreement:** it counts how many codings each person made and how many people used each code. If the journal asks for kappa or alpha, start from the **CSV (coded passages)**, which has the author, the layer and the position of each passage, define the unit and the overlap rule and describe the calculation.
- **AI in the individual round changes what is measured:** agree beforehand whether AI suggestions go into the individual layers during a reliability round.

---

### Anonymization and the publication copy {#etica}

#### Structural redaction protects passages; anonymization protects people {#censura-limites}

QualiLab's redaction is structural because the marking follows the passage into every output made for third parties (reports, AI prompts and *Use in my assistant*), while working files go out in the clear for lossless interchange ([full matrix](#censura-saidas)). But QualiLab **does not anonymize on its own**. Think in five layers of protection:

| Layer | What to check |
|---|---|
| **Collection and consent** | Does the participant know where the data is kept, who has access and whether there will be AI or publication? |
| **Storage** | Do the local file, group cloud, synced folders, mirrors and `.qualilab` copies respect the access and disposal protocol? |
| **Body of the text** | Have direct identifiers (names, contacts, places) been redacted and closed with **Repeat Coding** (including **Free text** for acronyms and variants)? |
| **Indirect identification** | Does a combination of rare job title, date, organization size and sequence of events make it possible to recognize someone even without a proper name? |
| **Metadata and screen** | Are document titles, attributes, memos and notes (which redaction does **not** mask) clean? In meetings, remember that redacted passages remain readable in the reader. |

Practise **minimization** (take only the attributes you need) and do an **adversarial reading** of the report preview, asking whether someone from the community studied could recognize the participants. If a passage remains sensitive even when masked, leave it out of the public version and state the access restriction.

#### The lab, the publication copy and the external key {#laboratorio-copia}

Keep three pieces physically separate:

1. **The lab (full `.qualilab`):** where the team works with the data as collected, kept under controlled access for the period set by the ethics committee (remember that mirrors and internal backups also fall under the retention and disposal policy).
2. **The publication copy:** created with **export ▾ ▸ .qualilab** and imported into a new project. In it, replace titles with neutral labels (`ENT-01`), generalize or suppress rare attributes, reread all memos and notes and close the redaction in the body of the text. Generate the ATI, W3C and Standard Report only from this copy.
3. **The identification key** (`ENT-01 = real name`): kept **outside** QualiLab and outside the working files.

---

### Critical and responsible use of AI {#ia-critica}

#### Decide first, declare afterwards {#decidir-declarar}

There are two legitimate reasons to restrict AI: a study that needs to **declare** that it did not use it, and a coordination that does not want model suggestions mixed with human judgment in a reliability round. **Off** blocks even the coordination, to support the claim *"nobody here uses it, me included"*. It is not a technical block against copying text by hand: what the lock prevents is bulk automation, while the Report's statement separates **availability** from **recorded use**.

#### Minimum protocol: the AI proposes, you decide {#ia-propoe}

No screen records anything on its own, but the bigger risk is **automation bias** (approving batches out of fatigue). Six steps preserve your authorship:

1. **Authorization:** check consent, sensitivity and the provider route before turning AI on.
2. **Purpose:** define the task and treat AI as a **second reading**, never as the first interpretation. *Suggest Coding* answers *"what did I miss?"*; *Organize Codes* helps you see redundancies, but does not know the theoretical distinctions of your argument.
3. **Material and prompt:** treat **Configure Prompt** as part of the method. Choose the minimum needed, review redaction, OCR, stance, memos and cuts, and save the record of the selection.
4. **Model and cost:** check the official list, verify tool support when needed and record provider, model and date.
5. **Validation at the source:** every output is a hypothesis. Start from what the app already shows: the [check of the quotes](#conferir-citacoes), under the answer, and the lookup cards, in **Explore with AI**, which say how much of the corpus the model actually read. Then open in **Reading** each quote you intend to use and read around it, more carefully for those with **≈ approximate location**. A fluent answer is not an answer supported by the material.
6. **Record:** save relevant conversations, approve memories with judgment and describe in the text exactly at which stage AI came in and how each finding was verified (including uses through an external assistant via MCP, which do not enter the app's internal statement on their own).

#### Memory against repeated errors, and blind evaluation as a yardstick {#ia-regua}

Use the **Project memory** to record explanations already knocked down by the material. In the study, Beatriz recorded: *"Idade não explica a adoção neste corpus: ENT-05 e ENT-06 são casos negativos. Não use faixa etária como explicação sem citar os dois."* ("Age does not explain adoption in this corpus: ENT-05 and ENT-06 are negative cases. Do not use age group as an explanation without citing both.") This way, the following rounds stop insisting on a hypothesis already refuted. Under blinding or assignment, each person sees only their own memories and those of the reference layer.

Two Auto-coding features serve to **test the clarity of your instrument** as someone from outside the room would:

- **Blind evaluation (Suggest Attributes):** answers without seeing the reference layer, the Memo for the AI or the memory. High divergence proves neither an AI error nor a human success: it signals that the instruction may be ambiguous or that the reference layer deserves review. Do not confuse a missing answer with conceptual divergence.
- **Define Attribute (training + held out):** makes explicit the rule that would explain your answers and tests it on reserved documents. Focus on the **Cases the rule does not explain**: 100% accuracy in training is a sign of overfitting, and repeating cycles over the same set makes the measure optimistic (reserve fresh cases for a clean test). Use both as a yardstick for the instrument, never as an automatic reference layer.

#### Choosing a provider honestly {#provedor}

> **Rule of thumb:** if you would not paste this data into a commercial chat (ChatGPT, Gemini or Claude), do not send it through an API in the cloud. The API changes policy clauses, not the fact that the data goes out to a third party.

Free tiers usually train on the content; paid APIs usually do not train, but keep data for a few days, and policies change: trust the provider institution, not just the clause. **OpenRouter** makes it easy to compare models and prices, but adds an intermediary to the route (a point against it for sensitive data). The **Use in my assistant** feature uses your personal subscription on a reduced, masked copy (`QualiLab-MCP.qualilab`), subject to the policies of the chosen assistant. For **restricted** material, use only **Ollama** running on your machine with the local app, or keep AI **Off** (*Repeat Coding* and `≈ similar terms` keep working offline).

---

### Analytic transparency, ATI and final check {#transparencia}

#### Verifiable evidence alongside the interpretation {#evidencia}

Transparency in qualitative research is not a promise of mechanical replication: it is letting readers and reviewers examine the path from source to interpretation, within the ethical limits of the study. It is gradual and it is yours: you choose what to open, to whom and when.

Work backwards from each claim in the article: locate the passage that supports it, check the analytic note, verify the layer and look for the case that puts it under strain. The **Interactive Report (ATI)** (inspired by *Annotation for Transparent Inquiry*, from the Qualitative Data Repository) delivers an offline page with masked documents, clickable highlights, passage notes and code definitions, ready to attach as supplementary material (Zenodo, OSF, an institutional repository or GitHub Pages). The **W3C** output delivers the same in an open annotation standard. **Finish Reconciliation before exporting:** ATI and W3C take the reference layer, and documents still under review would come out incomplete. In double-blind review, tick **Hide authorship** (knowing that this hides coders, not participants).

#### Every number with its base {#numero-base}

When you take `SVG` or `PNG` figures into the manuscript:

1. **Copy the baseline into the caption:** number of documents, codings, layer and filters applied.
2. **State the unit:** coding (application by a person) or passage (a distinct piece of text).
3. **Click the bar or cell before citing:** no number goes into the text without being checked against the real passages. Turn on **Patterns on the bars** when the publication may be printed in black and white.

#### Combining the trail, the memos and the mirrors {#trilha}

The **Audit trail** tells *what* was done and *when*; the **memo** explains *why*; the **labelled mirror** (and the archived `.qualilab`) fixes *which state* of the project produced the result. Link the three by date or by round: a line in the memo such as *"Rodada 2, após revisar o verbete de Uso na sombra, reavaliamos oito documentos e mantivemos três casos limítrofes"* ("Round 2: after revising the definition of Uso na sombra, 'shadow use', we re-assessed eight documents and kept three borderline cases") gives methodological meaning to the batch listed in the trail. For the methods section, put this trio together with the **Report statements** (AI, history and design), the **trail CSV**, the QualiLab **version** and the software DOI.

#### "Before publishing" checklist {#lista-conferencia}

- [ ] The **Project memo** records the question, the sample, the delimitation rule and every revision of the instrument, with dates.
- [ ] Each code used in the analysis has a **code definition** with definition, includes, excludes and a tie-breaking rule.
- [ ] In a team: there was a pilot, the codebook was frozen before the round and **blind coding** was on before the first highlight.
- [ ] The **Diverge** folder is empty, or whatever remained in it has a recorded justification.
- [ ] Every chart number has a unit (passage or coding), a layer and a baseline in the caption, and was checked against the passages.
- [ ] Negative cases were searched for and recorded in a memo.
- [ ] Every claim coming from AI was verified at the source; the project's AI configuration matches what you declare.
- [ ] The public outputs were generated from the **publication copy**; titles, attributes, memos and notes were reread; redaction was closed with **Repeat Coding** (passages and free text) and search, and went through an adversarial reading.
- [ ] The **Before publishing** box was reviewed and the statements on AI, history and design are consistent with the methods text.
- [ ] The lab `.qualilab` is in a controlled archive, the label × person key is outside it, and the QualiLab **version** and DOI are noted for citation.

---

### Troubleshooting, shortcuts and glossary {#problemas}

#### Troubleshooting {#sintomas}

**Files, saving and recovery**

| Symptom | What to check and do |
|---|---|
| I do not see **New file** or folder backup | Local file features require **Chrome** or **Edge**; in Firefox or Safari, use the draft or the cloud |
| Downloaded app (`index.html`) opens blank | Open it at [qualilab.app](https://qualilab.app), install it as an app or serve the folder (`python -m http.server 8000` and go to `http://localhost:8000`) |
| The project opened empty | Check the app address, the browser, the account and the chosen cloud; in a file, reopen the correct `.qualilab` |
| Red band **"were NOT saved"** | Download the `.qualilab` immediately with the backup button; free up space in the browser or move to a file or the cloud |
| Double-clicking the `.qualilab` opens another program | [Install the app](#onde-mora) and associate the `.qualilab` extension with **QualiLab QDA** in *Open with* |
| I imported a colleague's `.qualilab` and everything is there twice | The app adds, it does not put together ([why](#equipe-arquivo)). Open project pill ▸ **Mirrors** and restore the mirror kept before the import |
| I merged two codes by mistake | Restore the mirror kept before it, in project pill ▸ **Mirrors**. The definition of the absorbed code only comes back this way |
| I deleted a document, code or attribute by mistake | `Ctrl+Z` only undoes passage marks. Open project pill ▸ **Mirrors ▸ Restore** or import an external `.qualilab` copy (a deleted PDF does not come back through the mirror) |

**Documents, screens and import**

| Symptom | What to check and do |
|---|---|
| The PDF came in empty, scrambled or with corrupted characters | Check the **original** view, run **⋯ ▸ ◎ OCR** before coding, use **Code by area** or prefer `.docx`/`.txt` |
| `.xlsx` does not load, or a QDPX attribute came with the wrong type | `.xlsx` needs internet the first time (or save it as `.csv`). Adjust inferred types in **Scheme ▸ Attributes** |
| I cannot apply a code: it does not take the passage | It is a family (hollow square). Open it and apply one of its subcodes, or create one |
| The number next to the code does not match the one in the Charts | In Coding, the tree counts only the open document; in the Scheme and in the Charts, the whole project. And the count is of [codings, not passages](#leitura) |
| The spreadsheet opened in Excel with everything in a single column | Use **Data ▸ From Text/CSV** to open it, or see [Filling in attributes from a spreadsheet](#atributos-planilha) |
| A screen or panel disappeared | In a narrow window, open the drawer in the top left corner; reopen the panel with its button in the bar. Reconciliation only exists in collective projects outside blinding; Scheme disappears in **● focus**; AI depends on the project and the role |
| The Report or an aggregate screen is slow | Reduce filters or the selection; in large projects, use **Build the preview** on demand |

**AI, models and limits**

| Symptom | What to check and do |
|---|---|
| Amber AI badge, or the AI screens disappeared | Click the **AI badge** in the header: the window shows whether AI is on in the project and whether the key or the model is missing |
| The AI left out documents or stopped halfway | Look for the limit warning band (≈400 thousand chars/doc or ≈600 thousand in total) and select fewer documents |
| *Define Attribute* or *Explore with AI* fails on OpenRouter | Choose a model without the **no tools** mark and look up the official list again |

**Cloud, team and synchronization**

| Symptom | What to check and do |
|---|---|
| A colleague does not see new codes or attributes | They arrive in a few seconds, or in about a minute if somebody is using an earlier version of the app. Connections and canvases require reloading the page (`F5`) |
| Sign-up code refused, or "email limit" | Type all the digits from the most recent email (valid for one hour), check spam or try **I already confirmed: let me in**; if the server's hourly quota is reached, wait |
| **"server out of date"** | Whoever administers the Supabase account opens **Update the server ▸ Update through supabase.com** (it does not delete data) |
| **"seems to be paused"**, or nobody can sign in after days without use | Whoever created the cloud clicks **Bring the cloud back** ([Paused cloud](#servidor-dia)); the data is still kept |

When reporting a bug at [github.com/LuizPF42/QualiLab/issues](https://github.com/LuizPF42/QualiLab/issues), give the **version** from the status bar, the browser, the storage mode and the steps to reproduce it. Never attach sensitive data from the corpus.

#### Complete shortcut map {#atalhos}

| Shortcut | What it does |
|---|---|
| `Ctrl+K` (`⌘K`) | Opens the **commands** (go to a screen, to a document, to the passages of a code or to an action, including downloading the `.qualilab`; what you type can also be searched for in the text) |
| `?` | Shows the shortcut map inside the app |
| **Right click** on the selection / on the highlight | Applies a code / opens the mark's menu |
| `1` to `5` | With text selected, applies one of the five recent codes |
| `/` | Goes to the code tree filter (`Enter` applies or creates) |
| `↑` `↓` | Go through trees, lists and menus; `Enter` chooses |
| `←` `→` | Close and open a family, in the tree; go from one screen to another, in the menu on the left |
| `Enter` / `Shift+Enter` | Next / previous occurrence, in **find** |
| `1` to `9` | In the [Split into subcodes](#dividir-codigo) screen, send the focused passage to that column |
| `Ctrl+S` (`⌘S`) | Saves everything that was typed and not saved yet |
| `Ctrl+Z` (`⌘Z`) | Undoes the last mark applied or removed in the session |
| `Delete` / `Backspace` | Removes the focused highlight, with an **undo** notice |
| `Ctrl+P` | Prints the open screen, whole |
| `Esc` | Closes a menu, search, palette, panel open over the screen (narrow window) or window |

#### Essential glossary {#glossario}

| Term | Meaning in QualiLab |
|---|---|
| **ATI** | Interactive Report inspired by *Annotation for Transparent Inquiry*, linking interpretation, notes and sources in an offline page |
| **BYOK** | *Bring your own key*: each researcher sets up and pays for their own AI key in the browser |
| **Layer** | In a collective project, separates each person's **individual** work from the **final** layer (the **reference layer**) |
| **Attribute** | A property of the whole document (metadata or classification of the case); it does not group codes |
| **Mirror** | A restore point of the project saved with it (it does not include original PDFs or replace an external `.qualilab` backup) |
| **Family** | A code with subcodes; it organizes the tree and adds up the children's marks, without taking highlights directly |
| **Reference layer** | The final layer consolidated by the coordination in Reconciliation |
| **Memo** | Analytic text linked to the project, a document, a code or a passage |
| **OCR** | Optical character recognition on scanned pages, run locally in the browser |
| **QDPX / QDC** | Open REFI-QDA formats for exchanging projects (`.qdpx`) and codebooks (`.qdc`) |
| **Reconciliation** | Review, by folders, of the individual layers to discuss divergences and build the reference layer |
| **Passage × coding** | A distinct piece of text × an individual application of a code by a person and layer |
| **Code definition** | The operational definition of a code (definition, includes, excludes and tie-breaker) |
| **W3C Web Annotation** | An open JSON-LD standard used to export passages and notes interoperably |
