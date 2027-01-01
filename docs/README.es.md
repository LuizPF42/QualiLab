<p align="center"><a href="../README.md">Português</a> · <a href="README.en.md">English</a> · <b>Español</b></p>

<p align="center">
  <a href="https://qualilab.app"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="../.github/images/logo-escuro.svg">
    <img src="../.github/images/logo-claro.svg" alt="QualiLab QDA" width="360">
  </picture></a><br>
  <b>tu propio laboratorio de investigación cualitativa</b><br>
  <sub>o seu laboratório de pesquisa qualitativa</sub>
</p>

<p align="center">
  <a href="https://doi.org/10.5281/zenodo.21935682"><img src="https://img.shields.io/badge/DOI-10.5281%2Fzenodo.21935682-1682D4?labelColor=00427A" alt="DOI 10.5281/zenodo.21935682"></a>
  <a href="../LICENSE"><img src="https://img.shields.io/badge/Licencia-MIT-1682D4?labelColor=00427A" alt="Licencia MIT"></a>
  <a href="../CHANGELOG.md"><img src="https://img.shields.io/badge/Versión-2.0.0-1682D4?labelColor=00427A" alt="Versión 2.0.0"></a>
  <a href="https://qualilab.app/manual-es"><img src="https://img.shields.io/badge/Idiomas-PT%20·%20EN%20·%20ES-1682D4?labelColor=00427A" alt="Idiomas PT · EN · ES"></a>
</p>

QualiLab QDA es un software **gratuito y de código abierto** de análisis cualitativo de datos (QDA/CAQDAS), una alternativa a opciones de pago como ATLAS.ti, NVivo y MAXQDA. Es amigable para quien está empezando, sin renunciar a funciones avanzadas. Trabaja por tu cuenta, en tu computadora e incluso sin internet, o en equipo, en la nube del propio grupo. Los datos quedan bajo tu control, y la IA es opcional.

Ábrelo en Chrome o Edge, sin instalación ni suscripción, [instálalo gratis desde Microsoft Store](https://apps.microsoft.com/detail/9pd7qqgp75g2) o [descarga el `index.html`](https://github.com/LuizPF42/QualiLab/releases/download/stable/index.html) para usarlo sin internet.

<p align="center">
  <a href="https://qualilab.app"><b>Abrir QualiLab</b></a> &nbsp; · &nbsp; <a href="https://apps.microsoft.com/detail/9pd7qqgp75g2"><b>Microsoft Store</b></a> &nbsp; · &nbsp; <a href="https://qualilab.app/manual-es"><b>Manual de uso</b></a> &nbsp; · &nbsp; <a href="https://github.com/LuizPF42/QualiLab-plugin"><b>Plugin (Claude, ChatGPT, Gemini)</b></a>
</p>

<p align="center">
  <img src="manual-img/00-codificar-e-categorias.png" alt="Codificación de una entrevista en QualiLab, con la interfaz en portugués: fragmentos resaltados en colores, el menú de códigos abierto sobre la frase seleccionada y, a la derecha, las categorías del documento respondidas." align="top"><br>
  <sub>QualiLab en el navegador, con menús, códigos y categorías (interfaz en portugués).</sub><br>
  <sup>Pruébalo con el corpus de arriba (ficticio) en modo borrador.</sup>
</p>

| En la investigación | Qué puedes hacer |
| --- | --- |
| Análisis cualitativo | Combina fragmentos codificados, categorías por documento y memos de análisis. |
| Análisis visual y relaciones | Establece conexiones entre códigos o categorías, y visualiza frecuencias, nubes de palabras, coocurrencias y más. |
| Búsqueda semántica | Encuentra palabras de sentido parecido en todos los documentos. El modelo se ejecuta en tu navegador, sin enviar ningún texto por internet. |
| Trabajo en equipo | Codifica de forma independiente, compara decisiones y resuelve discrepancias. |
| Privacidad y propiedad de los datos | Trabaja en local o usa una nube propia de tu grupo, configurada con las reglas de seguridad y privacidad por el propio QualiLab. |
| IA opcional, con verificación de citas | La IA está desactivada por defecto. Si la activas, elige el modelo y revisa el prompt. QualiLab comprueba si reprodujo fielmente los fragmentos citados y, cuando es posible, si indicó el documento correcto. |
| Escritura científica | Incorpora tablas editables, citas con referencia, gráficos y un borrador de la sección de métodos a tu artículo o tesis. |
| Cuadros de evidencias | Reúne fragmentos que respaldan o contradicen un argumento e indica cuántos seleccionaste del conjunto analizado. |
| Ciencia abierta | Publica materiales suplementarios interactivos, documenta el proceso de análisis y declara el uso de IA. |
| Portabilidad | Guarda el proyecto en un archivo `.qualilab` e intercambia datos con otras herramientas mediante QDPX. |

> [!NOTE]
> QualiLab es desarrollado por [**Luiz Pimenta Filho**](https://luizpf42.github.io/) en el ámbito del [**LabDados / FGV Direito SP**](https://direitosp.fgv.br/nucleos-de-pesquisa/laboratorio-dados-pesquisa-empirica-direito-labdados). El código se escribe con [**Claude Code**](https://claude.com/claude-code), de Anthropic, bajo la dirección y revisión del autor.
>
> Inspirado en **[Taguette](https://www.taguette.org/about.html)**, **[Magnolia](https://www.caledavis.eu/magnolia.html)**, **[QualCoder](https://github.com/ccbogel/qualcoder) (y [Exegete](https://github.com/nicotem/exegete))** y **[OpenQDA](https://openqda.org/)** — proyectos que merecen tu apoyo; los créditos están [al final](#créditos-referencia-y-licencia).

> [!IMPORTANT]
> Antes de usar datos reales, consulta [Dónde se guardan los datos y tu privacidad](#dónde-se-guardan-los-datos-y-tu-privacidad) y la sección [Responsabilidad y límites](#responsabilidad-y-límites). QualiLab no representa la posición institucional de la FGV, que no tiene ninguna responsabilidad por el software.

[Transparencia](#transparencia-y-visibilidad-para-tu-investigación) · [Funciones](#qué-hace) · [Privacidad](#dónde-se-guardan-los-datos-y-tu-privacidad) · [Instalación](#ejecutar-localmente) · [Colaboración](#equipo-y-proyecto) · [IA](#ia-apagada-por-defecto-y-con-tu-clave) · [Interoperabilidad](#formatos-e-interoperabilidad) · [Cómo citar](#cómo-citar-qualilab)

---

## Por qué existe

Un relevamiento sistemático de 28 herramientas de análisis cualitativo, publicado en 2025 por Jan Küster y Karsten D. Wolf (Universidad de Bremen), concluye que **"el estado actual del CAQDAS es insuficiente para sostener plenamente prácticas de investigación cualitativa de ciencia abierta"**.

Entre los principales hallazgos, el campo está dominado por software propietario con licencias caras. La mayoría de las herramientas no ofrece colaboración en tiempo real ni un registro de auditoría del proceso. Solo **2** tienen una política de seguridad pública. De las que integran IA, **ninguna muestra al usuario el *prompt*** que precede a las llamadas y pocas permiten usar un modelo local. En palabras de los autores, las herramientas veteranas **"evolucionaron hacia aplicaciones grandes, complejas y pesadas, con interfaces a veces confusas".**

QualiLab busca ser lo más intuitivo posible: cargas un documento, seleccionas un fragmento y ya puedes codificarlo, sin configuración previa. Al mismo tiempo, ofrece un esquema de categorías nativo que se integra con la codificación de fragmentos en el mismo entorno, sin tener que alternar entre el software y las hojas de cálculo y permitiendo realizar análisis cruzados.

QualiLab también busca un buen equilibrio entre lo individual y lo colectivo: un modo 100% local y sin conexión para investigaciones propias, con todas las funciones esenciales de análisis, y una nube propia para las colectivas, con capas de codificación por investigador, Reconciliación y roles de administrador, miembro y solo lectura. Todo está integrado, sin necesidad de intercambiar archivos por correo electrónico o mediante nubes personales ni de realizar fusiones complicadas.

> Küster, J.; Wolf, K. D. **The Current State of CAQDAS is Insufficient for Open Science Qualitative Research.** *Electronic Communications of the EASST*, v. 85 (deRSE25), 2025. DOI [10.14279/eceasst.v85.2709](https://doi.org/10.14279/eceasst.v85.2709), licencia CC-BY 4.0.

### Dónde está QualiLab en esa escala

La columna central muestra cuántas de las 28 herramientas cumplían cada criterio en 2025 (antes de la creación de QualiLab).

| Criterio | Relevamiento (n=28) | QualiLab |
|---|---|---|
| Licencia libre | 12 libres, 13 propietarias, 3 sin licencia | ✅ MIT |
| Costo por usuario/año | €95 a €430 en las propietarias | ✅ €0 |
| Funciona sin competencia técnica para instalar | señalado como **el** cuello de botella del software abierto del campo | ✅ es una URL, sin instalación y sin compilación; instalación opcional (PWA vía MS Store), con ventana propia, ícono en los archivos y apertura con doble clic |
| Windows · macOS · Linux · Web | 13 · 12 · 7 · 18 | ✅ los cuatro |
| Interoperabilidad REFI-QDA completa | 9 (7 de ellas propietarias) | ✅ QDPX (validado contra el `Project.xsd` oficial) + QDC, y la exportación avisa [lo que el formato no guarda](#formato-de-intercambio) |
| Colaboración en tiempo real | 5 | ✅ |
| Sin servidor obligatorio | 20 ofrecen alguna forma de *on-premise* | ✅ el modo Archivo no tiene servidor alguno; la nube es la de tu grupo, en una cuenta propia |
| Exportación sin pérdida para revisión | "la pérdida de datos en la exportación imposibilita la reproducción" | ✅ el `.qualilab` es *round-trip* completo |
| **`system prompt` de la IA visible al usuario** | **0** | ✅ el prompt entero se puede leer antes de enviar, en **⚙ Configurar Prompt**; en Explorar con IA, las instrucciones fijas aparecen en la apertura, y cada consulta, en la conversación |
| **`system prompt` editable** | 0 | ✅ postura, instrucciones y memos inyectados |
| Modelo de IA local o propio | 2 | ✅ Ollama local, endpoint propio, Azure |
| Análisis con IA sin pasar por un servidor del proveedor de la herramienta | 0 entre las propietarias | ✅ BYOK, el navegador llama directo al proveedor |
| Codificar texto · PDF | 26 · 6 | ✅ los dos (en el PDF, texto **y** región) |
| Codificar hoja de cálculo · audio · video · imagen | 2 · 11 · 12 · 11 | ✅ hoja de cálculo: importa `.csv` y `.xlsx`, y cada fila se convierte en un documento codificable; solo no codifica dentro de la cuadrícula · ❌ audio, video e imagen: fuera de alcance (abajo) |
| **Registro de auditoría del proceso** | 7 | ✅ desde la 2.0.0: cada acción individual, con autor y hora, junto a las operaciones del proyecto (registradas desde la 1.4.51), y las diez últimas acciones de cada persona reversibles (Seguimiento ▸ Registro de auditoría); de solo agregado en la nube, exportable en CSV, con resumen en el Informe |
| Metadato de cita (`CITATION.cff`) | 3 | ✅ |
| Política de seguridad pública | 2 | ✅ [`SECURITY.md`](../.github/SECURITY.md) |
| Archivado con DOI (Zenodo) | 4 | ✅ [`10.5281/zenodo.21935682`](https://doi.org/10.5281/zenodo.21935682) |
| Arquitectura de plugins · scripts | 1 · 3 | ½ ☑️ solo el [QualiLab Plug-in](https://github.com/LuizPF42/QualiLab-plugin); los demás, excluidos por decisión (abajo) |

**Fuera del alcance.** QualiLab es una herramienta de análisis de **texto**. El audio, el video y las imágenes requieren anotaciones sobre una línea de tiempo o sobre píxeles, lo que supone otro producto y no una funcionalidad más. Para eso, consulta [QualCoder](https://github.com/ccbogel/qualcoder) o [Magnolia](https://www.caledavis.eu/magnolia.html).

**Extensibilidad por datos, no por plugins.** QualiLab no tiene arquitectura de plugins porque funciona sin instalación desde un único archivo `index.html`. En su lugar ofrece dos interfaces abiertas: el formato **`.qualilab`**, legible por un [**plug-in de solo lectura para asistentes de IA**](https://github.com/LuizPF42/QualiLab-plugin) con tu propia suscripción (que conserva las censuras), y la exportación en formatos de estándar abierto ([**REFI-QDA**](https://www.qdasoftware.org/) y [**W3C Web Annotation**](https://www.w3.org/TR/annotation-model/)).

---

<a name="del-análisis-a-la-publicación"></a>

## Transparencia y visibilidad para tu investigación

La investigación cualitativa no termina en la codificación. Tu análisis gana fuerza al presentar los hallazgos, mostrar cómo se llegó a ellos y presentar las evidencias a otros investigadores.

- **Para escribir.** Copia tablas de participantes, libros de códigos y frecuencias en Word como tablas editables o exporta los datos en CSV. Guarda gráficos en SVG o PNG.
- **Para sustentar argumentos.** Prepara un cuadro con fragmentos a favor y en contra, referencias de las fuentes y notas analíticas.
- **Para documentar el método.** Revisa un borrador que describe el corpus, la codificación, el uso de IA y, cuando corresponde, el diseño del estudio.
- **Para compartir.** Exporta un informe interactivo con evidencias en las que puedes hacer clic, imprime el informe estándar en PDF o publica anotaciones en formato abierto.

![QualiLab en portugués. A la izquierda, la nube de palabras de los fragmentos codificados; a la derecha, las piezas listas: tabla de participantes, libro de códigos, frecuencia de los códigos y texto de métodos.](manual-img/00a-nuvem-e-pecas.png)

---

## Qué hace

Una línea por recurso: esto es el inventario. El **paso a paso** de cada uno está en el [manual de uso](MANUAL.es.md).

<a name="material"></a>
<details>
<summary><strong>Material y formatos de entrada</strong></summary>

| Recurso | Qué es |
|---|---|
| **Formatos de entrada** | `.txt`, `.md`, `.docx`, `.pdf` y pegar texto. Hoja de cálculo (`.csv`/`.xlsx`): cada fila se convierte en un documento. Carpeta de **Zotero** (RDF): cada referencia con PDF se convierte en un documento, los metadatos en categorías y la referencia en memo |
| **Reflujo de PDF** | detecta **columnas** (un artículo a dos columnas deja de salir mezclado), quita encabezados, pies y números de página repetidos, rearma los párrafos sin depender del interlineado, corrige la división de palabras a fin de línea y elimina la sobreimpresión duplicada |
| **`.docx` sin basura** | títulos, listas y tablas se vuelven texto limpio mediante saltos de línea y sangría, **sin marcadores inyectados** (que se volverían contenido codificable) |
| **PDF original** | la página real, con tus resaltados dibujados encima; se puede seleccionar y codificar ahí mismo. Recorre el PDF con las miniaturas, el índice y el filtro de páginas codificadas. |
| **OCR en el navegador** | la página entera o **por área** (arrastra un rectángulo, revisa el texto leído, codifica). Corre en el navegador, sin servidor (descarga el motor la primera vez; después funciona sin conexión) |
| **Página del fragmento** | la correspondencia fragmento ↔ página sobrevive a la ida y vuelta y aparece en la Lectura, en el Informe y en las exportaciones (CSV/JSON/W3C) |
| **Editar el texto extraído** | corrige la extracción y **reancla automáticamente los resaltados** ya hechos |
| **Señal de calidad** | avisa cuando un documento probablemente se extrajo mal (vacío, sin espacios entre palabras, glifos rotos, OCR de baja confianza) |

</details>

<a name="codificación-y-esquema"></a>
<details>
<summary><strong>Codificación y categorías</strong></summary>

| Recurso | Qué es |
|---|---|
| **Codificar fragmentos** | selecciona y aplica con el botón derecho; **Ctrl+Z** deshace la última |
| **Códigos jerárquicos** | color por familia y tono por profundidad; matiz y saturación personalizables, propagados al subárbol |
| **Familia × código** | una sola regla: quien tiene subcódigos **agrupa** y no recibe fragmentos; el conteo de la familia suma los de sus hijos |
| **Categorías del documento** | siete tipos (texto cerrado, texto abierto, número, fecha, sí/no, opción múltiple, casilla de verificación). La descripción de cada una es la **instrucción de codificación** — el mismo texto que lee la persona y que entra en el prompt de la IA |
| **Esquema en lote** | agrupar, fusionar, promover a Jerarquía 0, **dividir** un código en subcódigos, y un **mapa espacial** de los códigos |
| **Conexiones** | registra cómo se relacionan dos códigos, dos categorías o un código y una categoría: *Activismo judicial* **contradice** *Deferencia al legislador*. Usa una de las seis relaciones listas o crea la tuya, con dirección, comentario y, si quieres, un fragmento como evidencia. Es una anotación tuya, no una medida ([manual](https://qualilab.app/manual-es#mapa-conexoes)) |
| **Lienzo de conexiones** | una hoja en blanco para armar una hipótesis: arrastra sus códigos y categorías y tira de las flechas. Cada proyecto puede tener varios lienzos, exportados como figura (SVG, PNG) y en el `.qdpx`. Red, Matriz y Tabla muestran todas las conexiones ([manual](https://qualilab.app/manual-es#quadro-conexoes)) |
| **Búsqueda** | literal (expresión regular, mayúsculas, palabra completa) y global en todo el corpus |
| **Búsqueda semántica (≈)** | haz clic en **≈**, junto al cuadro de búsqueda en lo alto de la pantalla, y escribe una idea: la aplicación sugiere términos de tu corpus con sentido cercano: *miedo* trae **temor**, **aterrador**, **insegura**. El [modelo](https://huggingface.co/Xenova/paraphrase-multilingual-MiniLM-L12-v2) funciona en el navegador, sin clave y sin servidor, en todos los modos. La primera vez descarga unos 113 MB (224 MB con WebGPU) |
| **Censura** | un código especial marcado con ⦸ y un rayado en el texto, que enmascara los fragmentos en las salidas de Publicar y en lo que va a la IA; tu pantalla y los archivos de trabajo siguen con el texto completo |

</details>

<a name="pantallas"></a>
<details>
<summary><strong>Pantallas de análisis y visualización</strong></summary>

El menú lateral agrupa las pantallas por etapa. Usa **Ctrl+K** para ir a una pantalla.

| Pantalla | Para qué |
|---|---|
| **Codificación** | el lector con los resaltados, más los paneles de categorías y de códigos |
| **Reconciliación** | *(colectivo)* agrupa las codificaciones superpuestas, muestra quién está de acuerdo y quién discrepa, con la justificación de cada uno, filtra por codificador y por categoría del documento, y consolida la referencia. Explora las decisiones por tipo de discrepancia, documento o código. |
| **Lectura** | releer el resultado: el documento entero con los resaltados en contexto, o todos los fragmentos de un código. Las carpetas agrupan los documentos por categoría y valor. |
| **Gráficos** | frecuencia, nube de palabras, coocurrencia, código × categoría, cobertura, tiempo, concordancia entre codificadores y conexiones. Hacer clic en una barra abre la Lectura en ese código. Cada figura está numerada e indica la base y la fuente. |
| **Memos** | nota analítica por proyecto, documento, código **o fragmento**, compartida y coeditable |
| **Esquema** | organizar códigos y categorías en lote |
| **Registro de auditoría** | qué cambió en el proyecto, cuándo y por quién, en una línea de tiempo con filtros y con tus diez últimas acciones reversibles |
| **Publicar** | Piezas listas, Cuadro de evidencias e Informe |

</details>

<a name="equipo-y-proyecto"></a>
<details>
<summary><strong>Investigación en equipo</strong></summary>

| Recurso | Qué es |
|---|---|
| **Capas** | cada investigador codifica en la suya (`individual`); el equipo consolida una referencia (`final`) en la Reconciliación. Vale también para las respuestas de categoría |
| **Roles** | administración, miembro y solo lectura. Lo que puede hacer cada rol (comentar, codificar, agregar documentos, crear códigos, usar IA) se decide punto por punto al crear el proyecto. Las reglas valen en el servidor, y no solo en la pantalla |
| **Distribución de documentos** | matriz documentos × investigadores, con rotación: cada uno solo **ve** lo que se le asignó |
| **Codificación ciega** | cada persona ve solo su propio trabajo, sin la referencia ni las conversaciones de IA de sus colegas. Las marcas de censura de todos siguen a la vista |
| **Definición bloqueada** | opcional: solo la administración edita la definición de los códigos, para que el instrumento no cambie en medio de una ronda |
| **Tipos de proyecto** | individual (todo va directo a la referencia) o colectivo |
| **Tiempo real** | las codificaciones, respuestas de categoría, memos, documentos, códigos, categorías y cambios del equipo se sincronizan en vivo (con una verificación de respaldo cada ~1 min si el canal oscila; los memos, cuando vuelve o al cambiar de pantalla). Las conexiones y los lienzos piden recargar la página |
| **Nube del grupo** | un servidor propio del equipo, en una cuenta propia de **Supabase**: **Crear mi nube**, en la pantalla de entrada, crea el servidor (con todas las reglas de seguridad y privacidad aplicadas) después de que autorizas en supabase.com, y proporciona el enlace para el equipo |

</details>

<a name="ia-apagada-por-defecto-y-con-tu-clave"></a>
<details>
<summary><strong>Inteligencia artificial</strong></summary>

**La IA viene apagada.** Al crear un proyecto, decides si queda disponible para nadie, solo para la administración o para todos. Incluso activada, no se envía nada sin un clic tuyo.

Para usarla, haz clic en **configurar clave**, en el encabezado, escribe tu clave y elige un modelo. El navegador habla directamente con el proveedor (con Azure o un servidor propio, puede pasar por la nube de tu grupo si falla la conexión directa, sin guardar la clave).

| Recurso | Qué es |
|---|---|
| **Autocodificación** | cinco asistentes: **Repetir Codificación** (sin IA), **Sugerir Codificación**, **Sugerir Categorización**, **Definir Categoría** y **Organizar Códigos**. Apruebas o rechazas uno por uno, y nada se guarda sin confirmación |
| **Analizar con IA** | conversación sobre el material que tú recortas (documentos, fragmentos por código, o ambos), citando las fuentes, con postura metodológica elegible y prompts guardados |
| **Explorar con IA** | se le dan a la IA 17 herramientas de solo lectura para que **pida** el material en lugar de recibir un recorte listo; **cada llamada aparece en pantalla**, leída del dato y no de la narración del modelo, y las instrucciones que recibe la IA quedan a la vista en la apertura |
| **Verificación de citas** | QualiLab busca en el material enviado cada cita entre comillas de cinco palabras o más, muestra las que no encontró y, cuando la IA dice de qué documento vienen, también lo comprueba |
| **Revisión de sugerencias** | si la IA cambia las palabras de un fragmento, ves su versión junto al texto original. El resaltado se hace siempre en el original |
| **Prompt visible y editable** | en **⚙ Configurar Prompt**, mira y ajusta lo que se va a enviar, con el modelo, la estimación de tokens y el costo en reales brasileños, antes de enviar |
| **Modo ciego** | la IA responde sin ver tu referencia, y el panel muestra cuánto coinciden |
| **Memoria del proyecto** | notas que pasan de una conversación a otra. La IA propone, tú apruebas y puedes desactivar cada una |
| **Proveedores** | Gemini, OpenAI, Anthropic, Azure OpenAI o cualquier API en el formato clásico de OpenAI (DeepSeek, Mistral, Qwen, vLLM), directamente o vía **OpenRouter** (una clave para cientos de modelos; es un intermediario, y el material pasa por su servidor), y **Ollama local**, en el que nada sale de tu máquina |
| **Recorte de material avisado** | si el material supera el límite, una franja dice cuántos documentos quedaron fuera o entraron solo en parte |

> Apagar la IA no impide que alguien copie un fragmento a otra herramienta. Por eso el Informe **relata** lo que pasó por QualiLab, en lugar de prometer que nada pasó por fuera.

</details>

<a name="publicación-y-transparencia"></a>
<details>
<summary><strong>Piezas listas para artículos y tesis</strong></summary>

En **Publicar → Piezas listas**, cada pieza sale de tu proyecto lista para el texto:

| Pieza | Qué trae | Cómo llevarla |
|---|---|---|
| **Tabla de participantes** | los documentos del estudio, con las categorías que elijas | Word o CSV |
| **Libro de códigos** | los códigos y sus definiciones, con un ejemplo de cada uno, si quieres | Word o CSV |
| **Frecuencia de los códigos** | el número de fragmentos y de documentos por código | Word o CSV |
| **Texto de métodos** | un borrador que describe el corpus, la codificación y el uso de IA, para que lo revises | Word |
| **Citas** | cualquier fragmento codificado, con la referencia de la fuente | copiar y pegar |
| **Gráficos** | las figuras de la pantalla Gráficos | SVG o PNG |

Las piezas usan la referencia cuando existe y, en su ausencia, las marcas individuales. Un fragmento marcado por varias personas cuenta una sola vez.

</details>

<a name="cuadros-de-evidencias-y-citas"></a>
<details>
<summary><strong>Cuadros de evidencias y citas</strong></summary>

En **Lectura**, haz clic derecho en un fragmento resaltado. **Copiar como cita** incluye la referencia y enmascara las partes censuradas. **Usar en un cuadro** abre el código con el fragmento seleccionado.

Marca un fragmento como **contrario** para distinguir las evidencias a favor y en contra del argumento. La nota muestra la proporción de fragmentos citados. Si hay una referencia, el cuadro solo incluye sus fragmentos. Copia el cuadro en Word o expórtalo en CSV.

![Cuadro de evidencias en portugués con la selección de fragmentos a la izquierda y la vista previa de la tabla a la derecha.](manual-img/00b-quadro-de-evidencias.png)

En la imagen, hecha con el estudio ficticio sobre IA generativa en la abogacía, el cuadro cita **3 de los 7 fragmentos** del código «Uso na sombra» (uso en la sombra), de **3 fuentes**. La nota de la tabla indica cuántos fragmentos se seleccionaron.

</details>

<a name="informes-y-materiales-suplementarios"></a>
<details>
<summary><strong>Informes y materiales suplementarios</strong></summary>

| Salida | Qué es |
|---|---|
| **Informe Interactivo (ATI)** | página HTML **autocontenida** (sin servidor) con los fragmentos resaltados clicables; al hacer clic se abre la nota analítica en un panel lateral. Equivale al *overlay* de la **Annotation for Transparent Inquiry** del QDR, y puedes alojarla tú |
| **Informe Estándar** | armado por secciones, con vista previa en vivo, **copiar texto** e **imprimir / PDF** |
| **Web Annotation (W3C)** | las anotaciones en el [estándar abierto del W3C](https://www.w3.org/TR/annotation-model/) (JSON-LD), el mismo lenguaje de datos que usan ATI, [hypothes.is](https://web.hypothes.is/), Anno-REP y Dataverse |

En proyectos colectivos, **ATI y W3C** usan la referencia cuando existe y las marcas individuales cuando no la hay. El **Informe Estándar** sigue el selector **Ver**. Las tres salidas enmascaran los fragmentos censurados.

En ATI y W3C, **Ocultar autoría** quita los nombres de quienes codificaron para la revisión a ciegas. El contenido sigue requiriendo revisión para anonimizarlo. El cuadro de evidencias, ATI y W3C omiten las notas analíticas de fragmentos que se superponen con contenido censurado.

</details>

<a name="transparencia-metodológica-y-declaración-de-uso-de-ia"></a>
<details>
<summary><strong>Transparencia metodológica y declaración de uso de IA</strong></summary>

En **Antes de publicar**, revisa la censura, la autoría y las declaraciones que acompañan al informe.

- **Uso de IA.** La declaración distingue la disponibilidad de IA de los registros de uso, incluidos los anteriores a su desactivación. Para las conversaciones guardadas con citas, indica cuántas se encontraron en el material enviado a la IA y cuántas faltaban o se atribuyeron al documento equivocado. También cuenta las codificaciones y las respuestas de categoría aprobadas a partir de sugerencias de IA.
- **Historial.** Incluye la fecha inicial, el número de operaciones registradas y los tipos de acción.
- **Diseño del estudio.** La declaración aparece automáticamente en proyectos colectivos en la nube que usan categorías como metadatos del diseño en la codificación a ciegas.

Si el texto guardado de una cita difiere del documento actual, el **Informe** avisa y permite abrir el fragmento en **Lectura**. Comprueba la cita antes de exportar. El aviso queda en la aplicación y no modifica el archivo exportado.

</details>

<a name="registro-de-auditoría-y-copias-espejo"></a>
<details>
<summary><strong>Registro de auditoría y copias espejo</strong></summary>

El **registro de auditoría** guarda qué cambió en el proyecto, cuándo y por quién. La **copia espejo** es un retrato del proyecto entero, que se puede restaurar.

| Registro de auditoría | |
|---|---|
| **Lo que entra** | las operaciones (importar, fusionar, eliminar, consolidar, exportar) y, desde la 2.0.0, cada acción individual (codificar, responder una categoría, renombrar, anotar), con fecha, autor, nombres y conteos |
| **Lo que no entra** | el texto del corpus, de las notas y de las respuestas libres; la lectura, la navegación y el tiempo de pantalla |
| **Dónde se lee** | en **Seguimiento ▸ Registro de auditoría**, con filtros, búsqueda y exportación en CSV. El Informe puede incluir un resumen |
| **Deshacer** | vale para tus diez últimas acciones individuales, en el mismo navegador y mientras nada haya cambiado sobre ellas |
| **Garantías** | en la nube, ni el administrador edita o borra una línea desde la interfaz de la base de datos. No es una prueba forense: quien opera el servidor, o el dueño del archivo, puede alterarlo |
| **Portabilidad** | viaja en el `.qualilab`; el QDPX no tiene dónde guardarlo |

| Copia espejo | |
|---|---|
| **Qué guarda** | documentos, categorías, códigos, codificaciones, memos, conexiones, lienzos, discrepancias, conversaciones y memorias de IA (y, en la nube, la distribución de documentos). No guarda los PDF originales |
| **Cuándo se crea** | cuando quieras, con etiqueta, y sola antes de importar, vaciar, eliminar, fusionar, dividir, editar texto, pasar un proyecto de la nube de colectivo a individual o restaurar (como máximo una cada 10 minutos, salvo al vaciar, al cambiar el modo y al restaurar; quedan las 5 automáticas más recientes) |
| **Límite** | vive en el mismo lugar que el proyecto, así que no reemplaza un respaldo externo |

Más detalles en el manual: [registro de auditoría](https://qualilab.app/manual-es#trilha-auditoria) y [copias espejo](https://qualilab.app/manual-es#espelhos).

</details>

<a name="apuntar-tu-asistente-al-corpus"></a>
<details>
<summary><strong>Integración con asistentes de IA</strong></summary>

*No forma parte de la aplicación y es opcional: vive en un repositorio propio, desde donde cualquiera lo instala.*

Si ya tienes una suscripción de Claude, ChatGPT o Gemini, puedes usarla en lugar de una clave de IA: con el [**QualiLab Plug-in**](https://github.com/LuizPF42/QualiLab-plugin), el propio asistente consulta tu proyecto.

| Plug-in | |
|---|---|
| **Qué puede hacer el asistente** | consultar el proyecto con las herramientas de la pantalla **Explorar con IA** (salvo la búsqueda semántica `suggest_terms`, cuyo índice queda en el navegador) y las mismas reglas de conducta. Solo lee: no cambia nada |
| **Qué proyectos lee** | los `.qualilab` de las carpetas `QualiLab` (en Documentos y en el directorio personal), sin subcarpetas, o solo el archivo que indiques |
| **Censura** | aplicada en todo lo que entrega el Plug-in. Atención: un asistente con acceso propio al disco puede abrir el archivo original, sin enmascarar |

</details>

---

<a name="dónde-quedan-tus-datos"></a>

## Dónde se guardan los datos y tu privacidad

Es la pregunta que decide cuánto de la herramienta puedes usar, y la respuesta depende del modo. La regla de oro: **el material solo sale de tu dispositivo si tú lo permites.**

| Modo | Almacenamiento | Indicador | Cuándo usarlo |
|---|---|---|---|
| **Archivo** | Archivo `.qualilab` en el disco (solo en **Chrome** y **Edge**) | icono de archivo, verde | Trabajo individual continuo, datos sensibles, uso sin conexión |
| **Nube** | El Supabase de tu grupo (Postgres + Auth) | icono de nube, azul | Equipos que colaboran, varios dispositivos |
| **Borrador** | `localStorage` del navegador | icono de matraz, sin color | Solo probar rápido, sin compromiso (efímero) |

El **borrador** desaparece si borras los datos del sitio. Para no perderlo, un clic en el panel del proyecto lo pasa a archivo o a la nube. Un archivo ya abierto **se reabre solo** en la sesión siguiente, con el permiso del navegador.

- **Nube**: la empresa Supabase aloja la base de datos, bajo sus propios términos, y quien administra el proyecto puede leer el contenido. El autor de QualiLab no tiene acceso a él.
- **Antigua nube pública**: salió de la aplicación en la versión 2.0.0. Si dejaste un proyecto en ella, escribe a [contato@qualilab.app](mailto:contato@qualilab.app).
- **IA**: **viene apagada** — todo proyecto nace sin ella, y activarla es un acto ([arriba](#ia-apagada-por-defecto-y-con-tu-clave)). Una vez activada, los fragmentos que **pidas** analizar se envían al **proveedor de IA** que uses (Gemini/OpenAI/Anthropic/Azure…), bajo su política; **Ollama local** es la excepción (corre en tu máquina, nada sale de ella). La censura se enmascara antes del envío; solo en Analizar con IA puedes incluir, código por código, un fragmento censurado como contexto.
- **Publicación** (Informe Interactivo / Web Annotation): lo que divulgues queda **público**.

**QualiLab no anonimiza por sí solo.** La **censura** enmascara solo los fragmentos que marcaste, y los archivos de trabajo (`.qualilab`, QDPX, QDC, CSV y JSON) salen con el texto completo. Para encontrar otras apariciones de un nombre, usa **Repetir Codificación**, que funciona con la IA apagada, y revisa antes de aplicar.

<details>
<summary><strong>Recuento de uso y servicio de QualiLab</strong></summary>

**Recuento de uso.** Por defecto, crear un archivo con conexión a internet en la aplicación publicada suma una creación al total diario. El aviso solo envía el tipo de evento, sin nombre de archivo, contenido del proyecto ni identificador personal. Desmarca **Contar la creación de este proyecto** antes de crear el archivo para desactivar el envío. El navegador recuerda la preferencia. Abrir o reabrir archivos, usar el borrador y entrar en una nube no cuentan.

**Por qué contar.** QualiLab opta por tu privacidad y no usa telemetría tradicional. Para saber cuántos proyectos se crean y mostrar que la herramienta se usa, guarda solo el total de cada día, sin nombre, IP ni ninguna otra información.

**Por qué la nube pasa por un servicio de QualiLab.** Supabase no acepta que una página como la de QualiLab cree, actualice o reactive una nube directamente. Un pequeño servicio lo hace por ti y también encuentra la nube por su nombre corto. No recibe tu investigación ni guarda la autorización. Cada nube creada así se cuenta, sin opción de desactivarlo; la configuración a mano no pasa por él.

**¿Y la dirección IP?** Todo sitio web recibe la IP de quien lo visita. Supabase, que aloja ese servicio y el recuento, guarda el registro de accesos durante algunos días. QualiLab no usa esa dirección ni la une al recuento.

</details>

<a name="modo-borrador-copia-de-seguridad-automática-en-carpeta"></a>
<details>
<summary><strong>Modo borrador</strong></summary>

Guarda en el propio navegador, hasta ~5 MB, y sirve para probar. Para trabajar de verdad, usa **Guardar como archivo** en el panel del proyecto.

Si sigues en el borrador, activa la **copia de seguridad automática en carpeta** (Chrome y Edge): la aplicación mantiene una copia `.qualilab` actualizada en tu computadora. Está en **píldora del proyecto → Dónde quedan los datos**. Si el navegador no logra guardar, un aviso rojo ofrece la descarga en el momento.

</details>

<a name="modo-archivo-para-datos-sensibles"></a>
<details>
<summary><strong>Modo archivo</strong></summary>

El proyecto es un archivo `.qualilab` tuyo, en cualquier carpeta, disco externo, volumen cifrado o servidor institucional. No hace falta enviar nada para guardarlo. Funciona en **Chrome** y **Edge**; en Firefox y Safari, usa el borrador (para trabajar en local) o la nube.

También funciona sin internet: PDF, Word, OCR y hojas de cálculo solo piden red la primera vez. Para datos sensibles, prueba esos recursos antes de desconectarte y comprueba que la carpeta elegida no se sincronice con un servicio en la nube.

</details>

<a name="modo-nube-la-nube-es-de-tu-grupo"></a>
<details>
<summary><strong>Modo nube</strong></summary>

**Cada grupo usa su propia nube**, en una cuenta de Supabase del grupo. La base de datos pertenece a quien investiga, las claves quedan con quien esté autorizado, y el material no pasa por el autor de QualiLab.

| Nube del grupo | |
|---|---|
| **Crear** | **Crear mi nube**, en la pantalla de entrada: da un nombre corto, elige la región y autoriza en supabase.com. La aplicación devuelve el **enlace para el equipo**. La autorización no se guarda ([paso a paso](https://qualilab.app/manual-es#criar-nuvem)) |
| **Entrar** | con el enlace del equipo o el **nombre corto**, que queda en un registro abierto: usa el nombre del grupo, no el de una persona |
| **Invitar** | el enlace de invitación ya lleva el código del proyecto. Antes de cambiar de servidor, la aplicación muestra la dirección y pide confirmación |
| **Actualizar** | la aplicación avisa cuando el servidor está desactualizado y ofrece la actualización. A mano, ejecuta de nuevo [`supabase/schema.sql`](../supabase/schema.sql): no borra proyectos ni datos |
| **Sin conexión** | las codificaciones, respuestas, notas y conversaciones de IA esperan en una cola y se suben solas, incluso si cierras la pestaña. Los cambios en documentos, en el esquema y en el equipo avisan en el momento si fallan |

**Lo que la nube no resuelve:**

- **No hay cifrado de extremo a extremo**: quien administra el proyecto puede leer el contenido. Para material sensible, usa el modo Archivo.
- Quien tiene la dirección de la nube puede crear una cuenta en ella, sin confirmar el correo, pero no ve ningún proyecto sin el código de invitación.
- Las copias de seguridad y los límites del plan corren por cuenta del grupo ([mantenimiento del servidor](https://qualilab.app/manual-es#servidor-dia)).

</details>

---

## Instalación y configuración

<a name="ejecutar-localmente"></a>
<details>
<summary><strong>Ejecutar en local e instalar como aplicación</strong></summary>

**En el navegador:** abre [qualilab.app](https://qualilab.app) en Chrome o Edge. No hay nada que instalar.

**Como aplicación:** en Windows, instálala desde [Microsoft Store](https://apps.microsoft.com/detail/9pd7qqgp75g2), donde se llama **QualiLab QDA** (el "QualiLab" sin apellido es otro programa). En los demás sistemas, usa "Instalar QualiLab" en la barra de direcciones. La aplicación se abre sin internet, tiene ventana propia y abre tus `.qualilab` con doble clic.

**En un solo archivo:** [descarga el `index.html`](https://github.com/LuizPF42/QualiLab/releases/download/stable/index.html) y haz doble clic. Funciona sin servidor. PDF, Word, OCR y hojas de cálculo piden internet la primera vez. Para asegurar que sigan disponibles sin conexión después, prefiere la aplicación instalada (que conserva la caché sin conexión). Si tu navegador bloquea archivos locales, abre la carpeta con un servidor simple, como `python -m http.server 8000`.

</details>

<a name="configuración-de-la-nube-supabase"></a>
<details>
<summary><strong>Configuración de la nube (Supabase)</strong></summary>

El camino normal es **Crear mi nube**, en la pantalla de entrada: la aplicación monta el servidor por ti, y el [manual](https://qualilab.app/manual-es#criar-nuvem) muestra cada pantalla.

**Un cuidado para cualquier nube:** el correo que viene con Supabase solo llega a quienes pertenecen a la cuenta dueña del proyecto. Para que tus colegas recuperen la contraseña por correo, configura un servicio de envío (SMTP) propio, o [define una contraseña provisional](https://qualilab.app/manual-es#senha-esquecida).

Para montar el servidor a mano o publicar tu propia copia, consulta [Para quien programa](DEVELOPERS.es.md#configurar-la-nube-a-mano).

</details>

---

## Formatos e interoperabilidad

Nada de lo que produces aquí queda atrapado aquí. Esta sección reúne lo que entra, lo que sale, y lo que cada formato conserva o pierde.

<a name="importación-y-exportación"></a>
<details>
<summary><strong>Importación y exportación</strong></summary>

| Formato | Importa | Exporta | Notas |
|---|:---:|:---:|---|
| **`.qualilab`** (nativo) | ✅ | ✅ | El proyecto entero, sin pérdida de análisis, en cualquier modo. Al importar en un proyecto colectivo, **conserva la respuesta de cada investigador** de origen. Formato abierto y documentado ([abajo](#el-qualilab-no-es-un-formato-mágico)) |
| **QDPX** ([REFI-QDA](https://www.qdasoftware.org/)) | ✅ | ✅ | Intercambio con ATLAS.ti, MAXQDA, NVivo, Quirkos, QualCoder. El paquete generado se **valida contra el `Project.xsd` oficial (v1.0)** con un banco de pruebas de ida y vuelta mantenido en el repositorio de desarrollo — lo que es **un intento de intercompatibilidad, no una garantía**. Importa `.qdpx` de ATLAS.ti con los PDF |
| **QDC** (libro de códigos [REFI-QDA](https://www.qdasoftware.org/)) | ✅ | ✅ | Solo el libro de códigos (es lo que tiene el formato). Compatible con el libro de códigos de Taguette |
| **`.sqlite3`** (Taguette) | ✅ | ✕ | El proyecto nativo de Taguette, leído directo en el navegador mediante [sql.js](https://github.com/sql-js/sql.js): documentos, etiquetas con jerarquía y fragmentos |
| **Zotero RDF** (carpeta) | ✅ | ✕ | Colección exportada con archivos. Eliges qué metadatos se vuelven categorías y lo que se lista, por nombre, antes de entrar |
| **Hoja de cálculo** (`.csv`/`.xlsx`) | ✅ | ✅ | Importa `.csv` y `.xlsx`, exporta `.csv`. Importa documentos (una fila por documento), reimporta el **CSV de atributos** y también importa fragmentos codificados desde hojas de cálculo, siempre con vista previa de lo que cambia antes de grabar |
| [**Web Annotation (W3C)**](https://www.w3.org/TR/annotation-model/) · **Lector ATI** | ✕ | ✅ | En la pestaña Informe. Censura enmascarada |
| **CSV de fragmentos** | ✅ | ✅ | Un fragmento por fila (documento, código, página, autor, capa); también se puede reimportar mediante la importación de fragmentos por hoja de cálculo, pero el autor y la capa de cada fila no vuelven: todo entra a nombre de quien importa, en la capa que esa persona elija (para conservar ambos, usa el `.qualilab`) |
| **JSON** | ✕ | ✅ | Documentos, categorías (y respuestas), códigos y codificaciones con capa, autor y página, sin memos, IA, historial ni conexiones (para eso, el `.qualilab`) |

> Los formatos de **trabajo y migración** salen **sin enmascarar, censura incluida**: es por ellos que llevas tu material a otra herramienta y lo traes de vuelta, y enmascarar ahí sería una pérdida irreversible. Quienes enmascaran son las salidas de **transparencia**. El menú de exportación lo avisa en el momento.

</details>

<a name="el-qualilab-no-es-un-formato-mágico"></a>
<details>
<summary><strong>Estructura del archivo <code>.qualilab</code></strong></summary>

El `.qualilab` es un formato abierto: **no hace falta tener QualiLab para leerlo**. Sin PDF, es un archivo JSON, que se abre en cualquier editor de texto. Con PDF, es un zip con el proyecto y los originales.

Guarda el texto completo, incluido el censurado. Al exportar, quedan fuera la distribución de documentos, las copias espejo y lo que la aplicación rehace sola, como el índice de la búsqueda semántica.

El esquema completo y un ejemplo en Python están en [Para quien programa](DEVELOPERS.es.md#estructura-del-archivo-qualilab).

</details>

<a name="formato-de-intercambio"></a>
<details>
<summary><strong>Formato de intercambio</strong></summary>

**QDPX** (proyecto completo) y **QDC** (libro de códigos) siguen el estándar abierto [REFI-QDA](https://www.qdasoftware.org/), de la *Rotterdam Exchange Format Initiative*, a quien corresponde el crédito por el formato. QualiLab importa y exporta ambos, y los archivos generados se validan contra el esquema oficial.

El QDPX no tiene dónde guardar quién respondió cada categoría ni la separación entre la referencia y las codificaciones individuales. Al exportar, la aplicación dice qué se pierde y pregunta qué codificaciones llevar. Comprueba el resultado en la herramienta de destino. La [declaración de conformidad](DEVELOPERS.es.md#conformidad-con-refi-qda) está en Para quien programa.

</details>

<a name="transparencia-activa-da-rt--qdr--ati"></a>
<details>
<summary><strong>Transparencia activa</strong></summary>

QualiLab adopta las prácticas de **transparencia de la investigación cualitativa** del movimiento **DA-RT** y del [Qualitative Data Repository (QDR)](https://qdr.syr.edu/). El método del QDR, la **Annotation for Transparent Inquiry (ATI)**, une cada afirmación del texto a las fuentes que la sustentan.

En la pestaña **Informe**, generas el **Informe Interactivo (ATI)**, una página que puedes publicar donde quieras, y la exportación en [**W3C Web Annotation**](https://www.w3.org/TR/annotation-model/), un estándar abierto que leen otras herramientas.

</details>

---

## Para quien programa

¡[Invitamos a contribuir al código](https://github.com/LuizPF42/QualiLab/issues) (con mejoras o nuevas implementaciones)!

El código de la aplicación ya es abierto (licencia MIT) y está completo en este repositorio. El repositorio de desarrollo, con las pruebas y el historial, es privado por ahora por seguridad, porque registra fallas aún en corrección. Con la evolución del proyecto y el uso real, el objetivo es abrirlo también.

**[Para quien programa](DEVELOPERS.es.md)** trae la configuración de la nube a mano, la estructura del archivo `.qualilab`, la arquitectura y las pruebas.

Al informar un problema, indica la **versión en uso**, que aparece al pie de la aplicación y en la pantalla de entrada.

<a name="pendientes"></a>
<details>
<summary><strong>Pendientes</strong></summary>

Lo que está en estudio hoy, sin fecha prometida. La lista completa, con lo que se descartó y por qué, queda en el repositorio de desarrollo.

- **Cifrado de extremo a extremo con passkey**: trabajar en equipo en la nube sin que quien opera el servidor pueda leer el corpus. Hay una versión en revisión, todavía fuera de la aplicación.
- **Conexiones entre fragmentos**, hechas durante la lectura ("esta afirmación contradice aquella"). Hoy unen dos códigos, dos categorías o un código y una categoría.
- **Conexiones en más pantallas**: en la Lectura, en el Informe y en la exportación W3C.
- **Deshacer en lote**: revertir una importación o una aplicación de sugerencias entera. Hoy puedes deshacer tus diez últimas acciones individuales o restaurar todo el proyecto desde una [copia espejo](#registro-de-auditoría-y-copias-espejo).
- **Mejoras en el intercambio de datos con otros programas abiertos**, como [Magnolia](https://www.caledavis.eu/magnolia.html), [labiia_quali_magnolia](https://github.com/cardososampaio/labiia_quali_magnolia) e [IRaMuTeQ](http://www.iramuteq.org/).
- **Adopción de nuevos formatos abiertos de intercambio de datos cualitativos**, como [`qda.md`](https://github.com/MiiL-UCLouvain/qdamd-format), de [adoqQDA](https://github.com/MiiL-UCLouvain/adoqQDA).

</details>

---

<a name="límites-y-responsabilidad"></a>

## Responsabilidad y límites

QualiLab es gratuito, de código abierto y está en desarrollo activo. Antes de usarlo con datos reales, conviene conocer algunos cuidados.

- **Los datos son tuyos, y las decisiones también.** Anonimizar, obtener el consentimiento y seguir las reglas de tu investigación (protección de datos, comité de ética, confidencialidad) corresponde a quien investiga. Para material sensible, prefiere el modo **Archivo**, sin internet, antes que la nube.
- **Lo que ya se revisó.** Modelos de IA (Claude Opus 5.6, Kimi K3.1 Pro, ChatGPT 6.3 Astra y Gemini Carbon) revisaron la seguridad y el rendimiento de QualiLab, incluida la versión 2.0.0. Todavía no hubo revisión por pares ni auditoría independiente.
- **Sin garantía.** Como todo software con licencia MIT, QualiLab se ofrece tal como está, y el autor no responde por pérdidas de datos, filtraciones o uso indebido. No representa a la FGV ni a ninguna otra institución, que no tienen responsabilidad por él.

<details>
<summary><strong>Límites técnicos</strong></summary>

| Tema | Qué esperar |
|---|---|
| **Navegador** | el modo Archivo funciona en Chrome y Edge. En Firefox y Safari están disponibles el modo Nube y el borrador |
| **Trabajo en vivo** | las codificaciones, respuestas, memos, documentos, códigos, categorías y cambios del equipo (rol, modo a ciegas y distribución) llegan en vivo (con una verificación de respaldo cada ~1 min si el canal oscila; los memos, cuando vuelve o al cambiar de pantalla). Las conexiones y los lienzos piden recargar la página |
| **Sin internet** | en la nube, lo que escribes espera a que vuelva la conexión, pero abrir otro documento o proyecto puede exigir red. Para trabajar sin conexión, usa el modo Archivo |
| **Tamaño de la nube** | el plan gratuito de Supabase ofrece unos 500 MB ([compruébalo](https://supabase.com/pricing)) y pausa la nube tras cerca de una semana casi sin uso. Los datos quedan, y quien la creó la reactiva desde QualiLab |
| **Censura** | enmascara los fragmentos que marcaste, en las salidas de Publicar y en lo que va a la IA. No encuentra por sí sola lo sensible ni cubre títulos, valores de categoría, memos y archivos de trabajo (`.qualilab`, QDPX, QDC, CSV, JSON). Consulta en el manual [cómo preparar una copia para publicar](https://qualilab.app/manual-es#laboratorio-copia) |
| **Volver atrás** | el botón deshacer vale para tus diez últimas acciones. Para operaciones mayores, restaura una copia espejo, que no incluye los PDF |
| **Intercambio con otras herramientas** | el QDPX no guarda la diferencia entre la referencia y las codificaciones individuales, ni quién respondió cada categoría. Comprueba el resultado en la herramienta de destino |
| **PDF en la nube** | el original solo se sube si lo autorizas. A partir de ahí, quien administra la base de datos puede abrirlo |
| **Libro de códigos** | los miembros pueden crear y renombrar códigos, salvo que la administración lo restrinja. Eliminar, fusionar y censurar son solo de la administración |
| **Distribución y codificación ciega** | existen solo en la nube, en proyectos colectivos, y no van en el `.qualilab` |

</details>

**¿Y si el proyecto se detiene?** QualiLab lo mantiene una sola persona, sin financiamiento, con pruebas automáticas en cada cambio. Tu material no queda atrapado: la aplicación es un único archivo, que funciona sin conexión, y todo se puede exportar en cualquier momento en formatos abiertos (`.qualilab`, REFI-QDA, W3C, CSV, JSON).

---

## Cómo citar QualiLab

Si QualiLab ayudó en tu investigación, cítalo así, con la versión que usaste (aparece al pie de la aplicación):

<a name="citar-apa"></a>
<details>
<summary><strong>APA</strong></summary>

> Pimenta Filho, L. C. (2026). *QualiLab QDA* (Versión 2.0.0) [Software de computadora]. Zenodo. [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682)

</details>

<a name="citar-mla"></a>
<details>
<summary><strong>MLA</strong></summary>

> Pimenta Filho, Luiz Cláudio. *QualiLab QDA*. Versión 2.0.0, Zenodo, 2026, [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682).

</details>

<a name="citar-abnt"></a>
<details>
<summary><strong>ABNT</strong> (Brasil)</summary>

> PIMENTA FILHO, Luiz Cláudio. **QualiLab QDA**. Versão 2.0.0. [*S. l.*]: Zenodo, 2026. Programa de computador. DOI: 10.5281/zenodo.21935682. Disponível em: [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682). Acesso em: dia mês ano.

</details>

**BibTeX** (el archivo [`CITATION.cff`](../CITATION.cff) sirve para gestores como Zotero):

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

### Referencia

El encuadre de la [motivación](#por-qué-existe) y la tabla [Dónde está QualiLab en esa escala](#dónde-está-qualilab-en-esa-escala) se apoyan en:

> Küster, J.; Wolf, K. D. *The Current State of CAQDAS is Insufficient for Open Science Qualitative Research.* **Electronic Communications of the EASST**, v. 85 (deRSE25: Selected Contributions of the 5th Conference for Research Software Engineering in Germany), 2025. DOI [10.14279/eceasst.v85.2709](https://doi.org/10.14279/eceasst.v85.2709). Licencia CC-BY 4.0.

Los datos del relevamiento están publicados en dominio público (CC-0) en Zenodo y en Harvard Dataverse, y la metodología se mantiene en el repositorio [zemki/state-of-caqdas](https://github.com/zemki/state-of-caqdas), que acepta contribuciones de la comunidad.

---

<a name="créditos-referencia-y-licencia"></a>

## Créditos y agradecimientos

Las principales inspiraciones fueron:

- **[Taguette](https://www.taguette.org/about.html)**: herramienta de QDA abierta, pionera en simplicidad y funcionamiento en línea, con soporte para múltiples formatos de importación de documentos y exportación del libro de códigos en REFI-QDA (`.qdc`).
- **[Magnolia](https://www.caledavis.eu/magnolia.html)**: QDA centrada en la potencia y la intuición, con codificación de audio, video e imágenes, transcripción de audio y video y análisis de encuestas. Un proyecto impresionante y totalmente gratuito que merece tu atención.
- **[QualCoder](https://github.com/ccbogel/qualcoder)**: QDA madura y completa (codificación de texto, imagen, audio y video; informes y medidas de concordancia), libre y de código abierto. Una referencia sólida para quien necesita una herramienta de escritorio completa.
- **[Exegete](https://github.com/nicotem/exegete)** permite analizar proyectos en el formato de QualCoder conversando con un asistente de IA. Su uso del Model Context Protocol (MCP) inspiró la creación de **[QualiLab-plugin](https://github.com/LuizPF42/QualiLab-plugin)**, que da al asistente acceso de solo lectura a los documentos, códigos, fragmentos codificados y memos del proyecto.
- **[OpenQDA](https://openqda.org/)** ([código](https://github.com/openqda/openqda), AGPL-3.0): QDA abierta y colaborativa, hecha en la Universidad de Bremen, con una arquitectura pensada desde el comienzo para recibir extensiones de la comunidad. Es el proyecto de Jan Küster y Karsten D. Wolf, los autores del relevamiento que enmarca la [motivación](#por-qué-existe) de este README: la crítica que abre el texto viene de quienes también están construyendo una respuesta a ella.

Todas demuestran que es posible hacer herramientas de calidad sin cobrarles a las personas que más las necesitan, y que vale la pena apoyarlas.

Agradecemos también a la [**Rotterdam Exchange Format Initiative (REFI)**](https://www.qdasoftware.org/about) por desarrollar el estándar abierto [REFI-QDA](https://www.qdasoftware.org/), que permite intercambiar proyectos (`.qdpx`) y libros de códigos (`.qdc`) entre QualiLab y otras herramientas de análisis cualitativo.

ATLAS.ti, NVivo y MAXQDA son marcas de sus respectivos dueños. QualiLab no tiene vínculo con ellos ni cuenta con su respaldo.

<details>
<summary><strong>Sobre el idioma y esta traducción</strong></summary>

> 🤖 **Traducción hecha con IA.** Este texto se tradujo del portugués con inteligencia artificial. Si algo suena extraño o parece incorrecto, la [versión en portugués](../README.md) es la referencia.

<strong>🌐 <b>Una nota sobre el idioma</b> — la interfaz está en español; algunas cosas quedan en portugués a propósito</strong>

Desde la v1.4.70 la **interfaz de la aplicación existe en español**, y sigue a tu navegador: un navegador en español abre QualiLab en español, uno en portugués lo abre en portugués, y cualquier otro idioma lo abre en inglés; el selector en **Mi cuenta → Idioma** tiene prioridad sobre eso. Las solicitudes que QualiLab envía a la IA siguen la lengua de la interfaz desde la v2.0.0, y las citas quedan en la lengua del material. Lo que queda en portugués es deliberado: el marcador de fragmento censurado dentro de los archivos exportados (para que el mismo archivo no cambie de contenido según quién lo exportó). Las **capturas de pantalla siguen mostrando la interfaz en portugués**. El [`CHANGELOG.md`](../CHANGELOG.md) sigue en portugués, igual que la guía para colaboradores, que vive en el repositorio de desarrollo.

</details>

<a name="licencia"></a>
<details>
<summary><strong>Licencia MIT y licencias de terceros</strong></summary>

Licencia MIT: libre para usar, modificar y distribuir, con o sin fines comerciales, siempre que se mantenga el aviso de copyright.

```
Copyright (c) 2026 Luiz Pimenta Filho
```

### Licencias de terceros

Que QualiLab sea MIT no cambia lo que piden las licencias de las bibliotecas que usa — y las dos
cosas conviven sin conflicto. La lista completa, con quién es quién, está en
**[`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md)**.

Lo que decide la obligación es una sola distinción: **lo que está incorporado en el `docs/index.html`
lo redistribuye QualiLab; lo que viene de CDN, no** (ahí QualiLab solo apunta una URL, y quien
descarga el archivo es el navegador del investigador). Por eso los avisos de los componentes
incorporados — Preact y preact/hooks (MIT), htm (Apache-2.0) y las tres tipografías (SIL Open Font
License 1.1) — **viajan dentro del propio archivo**, y no solo en un archivo del repositorio: la
copia que la persona descarga es el `index.html` solo, y la OFL pide el aviso en *cada copia*. Los
avisos de htm y de las tipografías son una **invariante del archivo**, y la verificación corre **en
este repositorio**, a cada push: [`check_index.py`](../.github/scripts/check_index.py) rechaza un
`docs/index.html` del que haya desaparecido cualquiera de ellos.

</details>
