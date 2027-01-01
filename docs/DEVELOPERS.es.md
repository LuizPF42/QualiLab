<p align="center"><a href="DEVELOPERS.md">Português</a> · <a href="DEVELOPERS.en.md">English</a> · <b>Español</b></p>

# Para quien programa

Referencia técnica de QualiLab, para quien quiere montar la nube a mano, publicar su propia copia, leer un `.qualilab` desde código o contribuir. Para usar el programa, consulta el [README](README.es.md) y el [manual](MANUAL.es.md).

- [Configurar la nube a mano](#configurar-la-nube-a-mano)
- [Estructura del archivo `.qualilab`](#estructura-del-archivo-qualilab)
- [Conformidad con REFI-QDA](#conformidad-con-refi-qda)
- [Seguridad e integridad](#seguridad-e-integridad)
- [Arquitectura y pruebas](#arquitectura-y-pruebas)

## Configurar la nube a mano

Para activar el modo colectivo hace falta un proyecto **Supabase** de tu grupo, que puede ser gratuito. El camino normal es **Crear mi nube**, en la pantalla de entrada: la aplicación hace estos pasos por ti, sin editar ningún archivo. También hay un [paso a paso con capturas de pantalla](https://qualilab.app/manual-es#criar-nuvem), en el manual, desde la creación de la cuenta hasta la conexión de la aplicación. Esta sección es la referencia para quien prefiere hacerlo a mano o publica su propia copia de QualiLab.

### 1. Credenciales

Quien usa la aplicación publicada no edita nada: basta con indicar la dirección y la clave en **Con mi grupo → Entrar → Conectar con dirección y clave**, o abrir el enlace del equipo. Quien publica su propia copia puede fijar las credenciales en el `index.html` (busca `let SUPABASE_URL`):

```js
let SUPABASE_URL  = "https://TU-PROYECTO.supabase.co";
let SUPABASE_ANON_KEY = "TU_ANON_KEY";
```

La `anon key` es pública por diseño y queda protegida por las políticas de RLS. También puedes indicarla en tiempo de ejecución desde la píldora del proyecto → Dónde quedan los datos.

### 2. Base de datos

Abre el **SQL Editor** de Supabase, pega el contenido de [`supabase/schema.sql`](../supabase/schema.sql) y haz clic en **Run**. El script es idempotente (puede ejecutarse más de una vez) y crea todas las tablas, los buckets de Storage (`pdfs` y `snapshots`), las funciones (RPC — incluidas las copias espejo montadas en el servidor y el renombrado atómico de opciones de categoría), los disparadores de integridad, las políticas de RLS y la configuración de realtime. **¿Actualizando un proyecto que ya existe?** Basta con ejecutar el `schema.sql` de nuevo. Por ser idempotente, agrega lo que falte (por ejemplo, la tabla `snapshot_payloads` de las copias espejo en el servidor o la función `rename_category_option`) sin tocar los datos existentes.

### 3. Autenticación

En **Authentication → Providers**:
- Habilita **Email** para el inicio de sesión con correo y contraseña. La **recuperación de contraseña** ("Olvidé mi contraseña") es por **código escrito**, como la confirmación del registro: la plantilla **Authentication → Emails → Reset Password** tiene que mandar solo el `{{ .Token }}`. Con la plantilla por defecto de Supabase llega un enlace, que sigue funcionando si la URL de la aplicación está en **Auth → URL Configuration → Redirect URLs** (la misma entrada `.../**` usada por el inicio de sesión con Google ya sirve).

- ⚠️ **Sin un SMTP propio, Supabase solo entrega correos a quienes pertenecen a la cuenta que creó el proyecto.** Los demás colegas no reciben ningún código, y el botón *Send password recovery* del panel usa el mismo camino. El manual enseña a definir una contraseña provisional: [Cuando alguien olvida la contraseña](https://qualilab.app/manual-es#senha-esquecida).

- ⚠️ **Atención al SMTP incorporado de Supabase: son ~2 correos por hora, y la cuota es del proyecto** (medido en jul/2026), **compartida entre la confirmación de registro y la recuperación de contraseña**. Es decir: dos personas usándolo en la misma hora y la tercera no recibe nada. Para uso real, **configura un SMTP propio** en `Authentication > Emails > SMTP Settings`: ahí el límite empieza en 30/hora y se ajusta en `Authentication > Rate Limits`. Sirve cualquier servicio con SMTP (Brevo, Resend, AWS SES, Postmark, SendGrid, ZeptoMail); **Brevo** no exige dominio propio, porque verifica un remitente individual.

- **No** habilites *Allow anonymous sign-ins*: QualiLab ya no usa el modo visitante. Los tres flujos son **archivo** (en el disco), **nube** (con inicio de sesión) y **borrador** (local, temporal).

- **La confirmación del registro es por CÓDIGO ESCRITO, no por enlace** (v1.4.19). La aplicación abre una pantalla que pide el número que llega por correo, así que la plantilla **Authentication → Emails → Confirm signup** tiene que mandar `{{ .Token }}`, y **no** `{{ .ConfirmationURL }}`. Existe porque los antivirus de enlaces de los correos corporativos (Safe Links y similares) **abren el enlace solos** y lo consumen antes del clic de la persona, lo que daba "enlace inválido o vencido" a quien nunca había hecho clic.

- ⚠️ **Supabase solo permite editar las plantillas con un SMTP propio configurado**: sin él vale su plantilla por defecto, que manda un enlace — es decir, **configura el SMTP antes que la plantilla**, o la pantalla de la aplicación pedirá un número que el correo no trae. El largo del código es del proyecto (**Authentication → Providers → Email**, de 6 a 10 dígitos); la aplicación acepta cualquiera de ellos y no promete una cantidad.

- Alternativa: desactiva **Confirm email** y el registro entra directo, sin código alguno.

### 4. IA (Edge Function `ai-ask`: opcional, solo para clave de servidor y respaldo de CORS)

**Lo normal es BYOK**: cada investigador trae su clave y el **navegador llama directo al proveedor**, sin pasar por ningún servidor. En ese camino la función **no se usa**. Despliégala si vas a (a) ofrecer una **clave de servidor** (guardada fuera del HTML público), para dar acceso a varios investigadores con una misma clave, o (b) dar soporte a endpoints *Personalizado*/*Azure* que no permitan llamadas desde el navegador (CORS) — ahí la función hace de proxy. **Ollama local** nunca la usa (el servidor de Supabase no alcanza el `localhost` del investigador).

1. **(Opcional, solo si vas a ofrecer una clave de servidor)** Genera una clave del proveedor: [Gemini](https://aistudio.google.com/apikey) (gratuito), [OpenAI](https://platform.openai.com/api-keys) o [Anthropic](https://console.anthropic.com/settings/keys). Omite este paso si cada investigador va a usar su propia clave (BYOK).
2. **Secrets** → en *Edge Functions → Secrets*, agrega `GEMINI_API_KEY` y/o `OPENAI_API_KEY` y/o `ANTHROPIC_API_KEY` (configura solo el o los que vayas a usar). Opcional: `GEMINI_MODEL`/`OPENAI_MODEL`/`ANTHROPIC_MODEL` para cambiar el modelo por defecto de cada uno (`gemini-3.6-flash`/`gpt-6.1-terra`/`claude-sonnet-5-5`) sin reeditar el código. Para que la clave de servidor funcione faltan dos pasos: el secret `SHARED_KEY_DOMAINS`, con los dominios de correo autorizados (vacío, nadie usa la clave), y `AI_SHARED_KEY = true` en el `index.html` de tu copia. La aplicación publicada en qualilab.app trabaja solo con clave personal.
3. **Deploy** → en *Edge Functions*, crea/edita la función `ai-ask`, pega el contenido de [`supabase/functions/ai-ask/index.ts`](../supabase/functions/ai-ask/index.ts) y haz clic en **Deploy**. (No hace falta la CLI.)

Sin ninguna clave configurada, las pantallas de IA devuelven un error claro; el resto de la aplicación funciona normalmente.

**Clave personal (BYOK)**. En **configurar clave**, en el encabezado, introduce la clave y elige el modelo. El navegador guarda la clave y ofrece borrarla al cerrar sesión. Con Azure y proveedores personalizados, la clave personal y el material pueden pasar por la función `ai-ask` de la nube conectada si falla la conexión directa por un error de red. Sin una nube conectada no hay segundo intento: la aplicación muestra el error y no envía nada más. La función no almacena la clave personal. **Ollama local** prescinde de toda esta configuración de servidor (mira [IA: apagada por defecto, y con tu clave](README.es.md#ia-apagada-por-defecto-y-con-tu-clave)).

## Estructura del archivo `.qualilab`

El formato nativo es **deliberadamente legible por máquina**, y eso es una respuesta directa a la queja del relevamiento contra los formatos de proyecto cerrados que se vuelven silos de datos. No hay binario propietario, no hay esquema secreto, y **no hace falta tener QualiLab para leer un `.qualilab`**.

Son dos formas, elegidas según el contenido:

- **Sin PDF: JSON puro.** Un proyecto de solo texto se abre en cualquier editor de texto.
- **Con PDF: un zip** con `project.json`, `pdfs/<docId>.pdf` (guardados sin recompresión) y `pdfindex/<docId>.json` (la correspondencia fragmento ↔ página ↔ rectángulo, que es lo que hace que "ver original", el número de página y el OCR sobrevivan a la ida y vuelta).

La lectura decide por el **primer byte** (`PK` = zip), así que los archivos antiguos, anteriores al contenedor, siguen abriendo. El `project.json` tiene estas claves de primer nivel: `_meta`, `documents`, `categories`, `doc_values`, `codes`, `codings`, `memos`, `ia_results`, `ia_memory`, `activity` (el historial), `link_relations` y `links` (las conexiones), `link_graphs` y `link_graph_nodes` (los lienzos de conexiones) y `disagreements` (las discrepancias); las seis últimas pueden faltar en archivos anteriores a ellas. El archivo en el que trabajas guarda también `snapshots`, las copias espejo: traen el texto de antes, incluso lo que se eliminó después. El archivo generado por **exportar** sale sin ellas.

El núcleo de la estructura, simplificado (memos, IA, historial, conexiones y discrepancias quedan fuera del dibujo; un memo se ata al proyecto, a un documento, a un código o a un fragmento mediante el par `scope` + `target_id`):

```mermaid
erDiagram
    codes ||--o{ codings : "rotula"
    documents ||--o{ codings : "tiene fragmentos"
    documents ||--o{ doc_values : "recibe respuestas"
    categories ||--o{ doc_values : "define"

    codes {
        uuid id
        text name
        uuid parent_id "familia"
    }
    codings {
        uuid document_id
        uuid code_id
        int span_start
        int span_end
        text layer "individual o final"
        text author_name
        text quote "porción exacta de content"
    }
    documents {
        uuid id
        text name
        text content "texto plano"
    }
    doc_values {
        uuid document_id
        uuid category_id
        text value
        text layer
        text author_name
        text ai_value "si vino de la IA"
        text restored_by_name "si vino de copia espejo"
    }
    categories {
        uuid id
        text name
        text kind "select, date, number..."
    }
```

**Todo se ancla en posiciones de carácter.** Cada fragmento es `(document_id, span_start, span_end)` sobre el `content` del documento, que es texto plano, y el `quote` grabado es exactamente esa porción. Las posiciones cuentan unidades UTF-16, como en JavaScript: un emoji ocupa dos. La excepción es el documento cuyo texto cambió después de codificado (un OCR rehecho, por ejemplo), en el que el fragmento grabado puede diferir, y la aplicación avisa. Es la misma invariante que verifican el servidor MCP y las pruebas de censura, y es la que permite reprocesar el corpus fuera de la aplicación sin depender de nada propietario.

### Leer y verificar un `.qualilab` en Python, solo con la biblioteca estándar

```python
import json, zipfile

def abrir(ruta):
    with open(ruta, "rb") as f:
        comprimido = f.read(2) == b"PK"
    if comprimido:
        with zipfile.ZipFile(ruta) as z:
            return json.loads(z.read("project.json"))
    with open(ruta, encoding="utf-8") as f:
        return json.load(f)

db = abrir("mi_proyecto.qualilab")
nombre = {c["id"]: c["name"] for c in db["codes"]}
texto = {d["id"]: d["content"].encode("utf-16-le") for d in db["documents"]}

def porcion(t):  # las posiciones cuentan unidades UTF-16, de 2 bytes cada una
    return texto[t["document_id"]][2 * t["span_start"]:2 * t["span_end"]].decode("utf-16-le")

for t in db["codings"]:
    print(nombre[t["code_id"]], "|", t["layer"], "|", t["author_name"], "|", t["quote"])

# la promesa: todo quote es la porción del texto del documento (salvo si el texto cambió después de codificar, p. ej. OCR rehecho)
assert all(t["quote"] == porcion(t) for t in db["codings"])
```

Dos cosas que **no** están en el archivo, y conviene saberlo: la **distribución de documentos** (depende de identificadores de usuario que solo existen en la nube) y las **cachés derivadas**, como el índice de la búsqueda semántica, que se rehace cuando cambia el corpus. Y una que **sí está**: el `.qualilab` es un formato de **trabajo**, así que lleva el texto **sin enmascarar, censura incluida** — enmascarar aquí destruiría datos de forma irreversible. Quienes enmascaran son las salidas del Informe (Estándar, ATI y W3C) y lo que va a la IA.

## Conformidad con REFI-QDA

**Declaración de conformidad** (la versión 1.0 del estándar, §6, pide que el software diga a qué partes reivindica conformidad): QualiLab **importa y exporta las dos** — *Project exchange* (`.qdpx`) y *Codebook exchange* (`.qdc`). Los paquetes generados se validan contra el `Project.xsd` oficial (v1.0) con un banco de pruebas de ida y vuelta mantenido en el repositorio de desarrollo. Dos salvedades honestas, porque conformidad de esquema no es compatibilidad: el estándar no tiene dónde guardar la autoría de atributos por investigador ni la capa de codificación, así que el `.qdpx` siempre pierde algo respecto del `.qualilab` (la aplicación dice qué en el momento en que exportas, y pregunta qué codificaciones llevar); y un esquema válido no reemplaza probar en la herramienta de destino real.

## Seguridad e integridad

La política de divulgación, el alcance y lo que el software **deliberadamente no garantiza** están en [`SECURITY.md`](../.github/SECURITY.md). En términos técnicos, el diseño descansa sobre cuatro líneas de defensa, todas cubiertas por pruebas automatizadas:

- **Autoridad en el servidor (Postgres y RLS):** en el modo nube, la interfaz nunca es barrera de seguridad. Toda tabla tiene RLS activa con políticas separadas por comando (`SELECT`, `INSERT`, `UPDATE`, `DELETE` — ninguna política `FOR ALL` de escritura), las funciones privilegiadas (`SECURITY DEFINER`) corren con `search_path` fijo y privilegios revocados de `public`/`anon`, y el código de ingreso del proyecto queda fuera del `SELECT` de miembros comunes (permisos por columna en `projects`). Quien es removido del equipo queda en `member_exits` y no vuelve con el código anterior; las invitaciones vencen y se revocan cuando su creador deja de ser administrador; `join_project` limita los intentos por hora.
- **Integridad en la propia base:** claves foráneas compuestas y disparadores impiden mezclar filas entre proyectos distintos (`trg_project_id_guard`), crear ciclos en el árbol de códigos (`codes_acyclic_guard`), quitar censura o cambiar colores raíz sin permiso de administrador (`codes_color_guard`) o falsificar marcas de origen (`origin_marks_guard`). Las copias espejo en el servidor (`snapshot_payloads` y el bucket `snapshots`) solo son legibles por administradores; al restaurar una copia espejo, las respuestas y registros de IA ajenos vuelven sin cuenta y marcados con quien restauró (`restored_by`), nunca a nombre de la cuenta del colega.
- **Censura *fail-closed* y contenido hostil:** la censura se propaga por toda la subrama y falla hacia el lado seguro — cuando el ancla de un fragmento censurado ya no coincide con el texto del documento, las salidas enmascaran u omiten el documento entero en lugar de arriesgar exponer texto en claro; las notas analíticas que tocan un tramo censurado quedan fuera de ATI, W3C, el Cuadro de evidencias y los envíos a la IA. Los archivos importados pasan por limpieza de caracteres de control inválidos (como `U+0000`), rechazo de claves reservadas (`__proto__`, `constructor`) en identificadores, límite de descompresión contra *zip bombs* y escape contra XSS en el lector ATI exportado.
- **Sesión, red y cadena de dependencias:** cada ventana pertenece a una cuenta (`accountFetch` comprueba el `sub` del JWT antes de enviar solicitudes); en `ai-ask`, se bloquean redirecciones que llevarían credenciales y se filtran destinos contra IP internas/privadas (protección contra SSRF). El núcleo de la interfaz (Preact + htm), las fuentes (`woff2` incorporadas) y el formateador del manual (`marked`) viajan dentro de la propia aplicación con verificación de hash, evitando código de terceros en el origen de la aplicación al arrancar; las bibliotecas bajo demanda usan import map con SRI más verificación de hash para el *worker* de `pdf.js` y el `.wasm` de `sql.js`.

## Arquitectura y pruebas

Sin compilación, sin bundler, sin framework pesado.

- **Interfaz**: [Preact](https://preactjs.com/) + [htm](https://github.com/developit/htm), **incorporados en el `index.html`** (UMD, ~17 KB) — es lo que permite que la aplicación se muestre sin depender de la red
- **PDF y OCR**: [pdf.js](https://github.com/mozilla/pdf.js) y [tesseract.js](https://github.com/naptha/tesseract.js) (OCR local en el navegador)
- **DOCX y hojas de cálculo**: [mammoth](https://github.com/mwilliamson/mammoth.js) y [SheetJS](https://sheetjs.com/) (`.xlsx` / `.csv`)
- **QDPX**: [JSZip](https://stuk.github.io/jszip/)
- **Importación de Taguette (`.sqlite3`)**: [sql.js](https://github.com/sql-js/sql.js) (SQLite compilado a WASM)
- **Búsqueda semántica**: [transformers.js](https://github.com/huggingface/transformers.js) + el modelo de *embeddings* [`paraphrase-multilingual-MiniLM-L12-v2`](https://huggingface.co/Xenova/paraphrase-multilingual-MiniLM-L12-v2) (ONNX, descargado bajo demanda y ejecutado **en el navegador**; ninguna clave, ninguna llamada a un servidor de IA)
- **Almacenamiento local**: File System Access API + IndexedDB (nativos del navegador)
- **Nube** (opcional): [Supabase](https://supabase.com/)
- **Entrega de las dependencias**: import map con **SRI** (`integrity` por URL), servido desde **jsdelivr** con `esm.sh` de respaldo (la biblioteca de hojas de cálculo viene del sitio del fabricante, sin respaldo). El hash cubre el módulo de primer nivel, el *worker* de pdf.js y el `.wasm` de sql.js; los archivos del OCR (*worker*, WebAssembly e idiomas) y el modelo de la búsqueda semántica, que las bibliotecas buscan por su cuenta, quedan declaradamente fuera. Es defensa en profundidad, no una garantía.

El **núcleo del front-end (Preact + htm) viene incorporado** en el propio `index.html`, así que la aplicación abre y llega a la pantalla de inicio **incluso sin red**. Las demás bibliotecas (pdf.js, mammoth, JSZip, sql.js, XLSX, tesseract.js, transformers.js y supabase-js) se cargan **por CDN y bajo demanda**: cada una solo se descarga cuando usas el recurso que depende de ella, y la falta de red tumba **ese recurso**, con un mensaje, en lugar de la aplicación entera.

El `docs/index.html` de este repositorio es el **artefacto publicado**: un archivo único, sin bundler, sin npm y sin etapa de compilación de tu lado. Se **genera** a partir de una fuente modular (más de un centenar de fragmentos concatenados byte a byte, sin transformación alguna) mantenida en el repositorio de desarrollo.

La sección [Responsabilidad y límites](README.es.md#responsabilidad-y-límites) dice que hay verificación a cada cambio. La integración continua (CI) corre en **dos capas**:

### 1. CI de este repositorio público (a cada push)

Puedes inspeccionar el `ci.yml` directamente aquí:

| Verificación | Qué demuestra |
|---|---|
| `check_index.py` + `node --check` | invariantes del archivo único (un solo `<script type="module">`, sin BOM, sin comillas tipográficas en atributos, sin `</script>` literal dentro del módulo) y sintaxis del módulo |
| `sri.py` + `sri_selftest.py` | las dependencias de CDN coinciden con el hash declarado en el import map (además de la autoprueba sin red del propio verificador) |
| verificación de credenciales | la aplicación publicada no incorpora nube de datos de desarrollo y solo lleva la dirección pública que crea nubes de grupo y cuenta el uso |

### 2. CI del repositorio de desarrollo (a cada push, en cuatro frentes)

- **Estático, invariantes y funciones puras:** verifica que `index.html` es la suma binaria exacta de `src/`, ejecuta guardas de estructura, ESLint sobre el módulo montado, paridad de catálogos de idioma (PT/EN/ES), integridad de las fuentes incorporadas, de `marked` y de las páginas estáticas del manual, SRI en línea y cientos de pruebas de funciones puras — incluidas **pruebas de propiedad** de censura (nada que salga contiene un fragmento censurado), anclas W3C/ATI, entrada hostil, *zip bombs*, filtrado contra SSRF en `ai-ask`, reanclaje de texto editado y diagnóstico del servidor.
- **Base de datos real (`pgTAP`):** levanta un Postgres limpio, aplica `supabase/schema.sql` **dos veces** (prueba de idempotencia) y ejecuta las baterías de contrato del esquema, seguridad de funciones/políticas, RLS por rol, codificación ciega (incluidos censura y aislamiento de IA), integridad entre proyectos, copias espejo en el servidor, registro de auditoría, invitaciones/remoción y renombrado atómico de opciones de categoría.
- **Servidor MCP y paquetes (Linux, Windows y macOS; Node 18 y 24):** comprueba la sincronía del núcleo extraído con la aplicación, ejercita el servidor con un cliente MCP oficial (sobre, paginación, censura y rechazo de lectura fuera de la carpeta configurada) y valida el empaquetado `.mcpb` y del marketplace.
- **Navegador real (Chromium vía Playwright):** decenas de baterías que manejan la interfaz completa — arranque sin solicitudes externas, renderizado de todas las pantallas (incluida la aplicación pública generada y la interfaz en español), ausencia de nombres no declarados en el módulo, XSS en el lector ATI, modo ciego, inducción de IA, verificación de citas, copias espejo y restauración bajo fallas simuladas de red/servidor, escritura optimista, reglas por rol, hojas de cálculo, PDFs, Zotero e intercambio REFI-QDA (`.qdpx`/`.qdc`). El banco de pruebas de ida y vuelta contra el `Project.xsd` oficial también vive allí y se ejecuta bajo demanda fuera del CI.

Además, el código pasa periódicamente por una **revisión adversarial de modelos de lenguaje, la mayoría sin participación en el desarrollo**, en busca de fallas de seguridad y errores; lo que se confirma se corrige, o queda registrado como pendiente en el changelog. Las revisiones más recientes incluyeron la versión 2.0.0 y estuvieron a cargo de Claude Opus 5.6, Kimi K3.1 Pro, ChatGPT 6.3 Astra y Gemini Carbon. Esto no reemplaza una auditoría de seguridad independiente, que el proyecto todavía no tuvo (mira [Responsabilidad y límites](README.es.md#responsabilidad-y-límites)).
