# Manual de QualiLab

QualiLab es un laboratorio de investigación cualitativa gratuito y de código abierto (licencia MIT) que funciona en el navegador en [qualilab.app](https://qualilab.app), sin instalar nada. La **Parte 1** enseña a manejar cada pantalla de la herramienta en el orden en que usas la app; la **Parte 2** muestra cómo convertir esos recursos en un análisis cualitativo más riguroso, ético y transparente.

No hace falta leerlo en orden. Para resolver una cosa ahora, ve a [¿Qué quieres hacer?](#tarefas). Si ya usas NVivo, ATLAS.ti o MAXQDA, mira [cómo cambian los nombres](#de-outros-programas).

### ¿Quieres probar en 5 minutos? ¡Haz clic aquí! {#cinco-minutos}

1. Abre [qualilab.app](https://qualilab.app), haz clic en **Solo probar (borrador)** y elige **Continuar sin IA**.
2. En la pantalla vacía, haz clic en **probar con un corpus de ejemplo**: entra el estudio ficticio individual (*IA generativa na advocacia*, «IA generativa en la abogacía»), ya con once documentos, códigos y categorías.
3. Elige un documento y haz los **dos gestos** de la pantalla principal: **selecciona** una frase y aplícale un código (clic derecho o barra flotante); después, abre la pestaña **Categorías** en el panel derecho y responde una categoría del documento.
4. En el menú de la izquierda, abre **Lectura ▸ ✎ Fragmentos** y **Gráficos** para ver los fragmentos reunidos y los recuentos.

El borrador vive solo en el navegador y usa un corpus individual reducido para que pruebes lo esencial sin distracciones. Para probar también el trabajo en equipo, la Reconciliación y los PDF originales, usa el corpus colectivo presentado en [Proyectos colectivos y nube del grupo](#coletivos).

## Parte 1 — Presentar la herramienta {#parte-1}

### ¿Qué quieres hacer? {#tarefas}

Busca la tarea; el enlace lleva al paso a paso.

| Momento de la investigación | Tarea |
|---|---|
| **Armar el corpus** | [Subir entrevistas, PDF y subtítulos](#enviar) · [Importar las respuestas de un formulario](#importar-planilha) · [Llenar edad, cargo y otros atributos desde una hoja de cálculo](#atributos-planilha) · [Traer un proyecto de NVivo, ATLAS.ti o MAXQDA](#importar-projeto) · [Traer artículos de Zotero](#importar-zotero) |
| **Codificar** | [Aplicar un código a un fragmento](#marcar) · [Usar las palabras de la persona como código (*in vivo*)](#marcar-casos) · [Corregir el comienzo o el final de un resaltado](#marcar-casos) · [Codificar todas las apariciones de una palabra](#codificar-ocorrencias) · [Guardar las mejores citas](#marcar-casos) |
| **Ordenar los códigos** | [Renombrar](#mover-codigos) · [Mover a una familia, o sacar de ella](#mover-codigos) · [Unir dos códigos en uno](#juntar-codigos) · [Dividir un código demasiado grande](#dividir-codigo) · [Escribir la definición](#verbete) |
| **Leer y comparar** | [Leer todos los fragmentos de un código](#leitura) · [Leer lo que dijo un grupo sobre un tema](#cruzar) · [Ver qué códigos aparecen juntos](#graficos) · [Dibujar una hipótesis](#quadro-conexoes) |
| **Escribir** | [Elegir la salida adecuada para el texto](#qual-saida) · [Armar un cuadro de citas](#quadro-evidencias) · [Describir el método](#pecas-prontas) |
| **Proteger y guardar** | [Ocultar nombres](#censurar) · [Hacer una copia de seguridad](#salvar) · [Volver atrás](#espelhos) |
| **Trabajar en equipo** | [Invitar a colegas](#convites) · [Comparar a quienes codificaron](#reconciliacao) · [Un equipo que no puede usar la nube](#equipe-arquivo) |

---

### Empezar, guardar y reconocer la pantalla {#comecar}

#### Tres palabras que evitan confusiones {#palavras-base}

- **Documento:** una fuente completa, como una entrevista, una nota de campo, un grupo focal o una norma.
- **Código:** un tema aplicado a uno o más **fragmentos** del texto. Cada aplicación es una **codificación** (o resaltado).
- **Categoría:** una pregunta sobre el documento entero (por ejemplo, tipo de fuente, organización o año). Equivale a atributo o variable de documento en otros programas: mientras el código marca pasajes, la categoría describe el caso entero.

Los ejemplos de este manual siguen el estudio ficticio *IA generativa na advocacia* (once documentos, de ENT-01 a ENT-08, GF-01, NC-01 y DOC-01), en una versión individual ya incluida en la app para una prueba rápida y en una versión colectiva completa en la sección de [proyectos colectivos](#coletivos).

#### ¿Vienes de NVivo, ATLAS.ti o MAXQDA? {#de-outros-programas}

Casi todo lo que ya haces existe aquí, con otro nombre:

| Lo que buscas | Dónde está en QualiLab |
|---|---|
| Clasificación de casos, atributos, variables de documento | [**Categorías**](#preencher-categorias), que también puedes llenar [desde una hoja de cálculo](#atributos-planilha) |
| Grupos, carpetas o conjuntos de documentos | Las mismas **Categorías**: la [Lectura](#leitura) crea una carpeta para cada valor, y la lista de documentos agrupa por ellas |
| Nodos, códigos y grupos de códigos | [**Códigos** y **familias**](#criar-codigos), en un solo árbol. La familia agrupa y no recibe fragmentos |
| Recuperar segmentos codificados | [**Lectura ▸ Fragmentos**](#leitura) |
| Consulta de codificación (un código, en un grupo, junto a otro) | [**Lectura ▸ Fragmentos** con filtros](#cruzar) |
| Matriz de codificación, *crosstab* | [**Gráficos ▸ Código × Categoría** y **Coocurrencia**](#graficos): cada celda abre los fragmentos |
| Búsqueda léxica con autocodificación | [**Repetir Codificación ▸ Texto libre**](#codificar-ocorrencias), sin IA |
| Bandas de codificación en el margen | Los nombres de los códigos junto al texto, en [**Lectura ▸ Documentos**](#leitura) |
| Redes, mapas conceptuales | [**Lienzo de conexiones**](#quadro-conexoes), para una hipótesis; [**Mapa**](#mapa-conexoes), para ordenar el esquema |
| Memos vinculados a todo | [**Memos**](#memos) del proyecto, del documento y del código, y la [nota del fragmento](#nota-trecho) |
| Prueba de concordancia entre codificadores | [**Reconciliación**](#reconciliacao), fragmento por fragmento. El kappa se calcula fuera, [a partir del CSV](#concordancia) |

Para traer un proyecto terminado, consulta [Traer un proyecto de otro programa](#importar-projeto).

Tres diferencias que suelen sorprender: QualiLab **no codifica audio, video ni imágenes sueltas** (trae la transcripción, los subtítulos o el PDF); **no se arrastra el borde de un resaltado** para corregirlo ([así se hace](#marcar-casos)); y un código que agrupa a otros no recibe fragmentos propios.

#### Dónde vive el proyecto {#onde-mora}

La pantalla de entrada pregunta **¿Con quién vas a trabajar?** y ofrece dos puertas y un atajo.

![Pantalla de entrada con las opciones Solo, en esta computadora, Con mi grupo y Solo probar (borrador).](manual-img/01-tela-de-entrada.png)

| Dónde vive | Cómo empezar | Cuándo usarlo | Atención |
|---|---|---|---|
| **Archivo `.qualilab`** en tu disco | **Solo, en esta computadora ▸ Nuevo archivo** o **Abrir archivo existente** | Trabajo individual, material sensible o vedado, uso sin internet | Solo Chrome y Edge graban directamente en el archivo; el navegador puede pedir permiso de lectura y escritura |
| **Nube del grupo** (Supabase propio del equipo) | **Con mi grupo ▸ Entrar** o **Crear mi nube** | Equipo, varias computadoras, roles y codificación a ciegas ([sección dedicada](#coletivos)) | Quien administra el servidor en Supabase alcanza los datos almacenados allí |
| **Borrador** en el navegador | **Solo probar (borrador)** | Probar la herramienta | Empieza individual; el límite es el del navegador (~5 MB). Al llegar a él, **Guardar como archivo** lleva el proyecto adelante |

Al elegir **Nuevo archivo** o **Solo probar (borrador)**, la ventana pregunta solo por los **Recursos de IA**: el proyecto nace individual y con **Sin IA** marcado (activarla no envía ningún dato, solo habilita las pantallas de IA; consulta [IA en el proyecto](#ia-projeto)). La antigua nube pública ya no existe: para trabajar en grupo, usa la [nube de tu grupo](#coletivos).

**Instalar como aplicación (opcional).** En Windows, usa el botón **Microsoft Store** de la pantalla de entrada; en los demás sistemas, el icono de instalar en la barra de direcciones de Chrome o de Edge. QualiLab gana una ventana propia, se abre sin internet después del primer acceso, y el doble clic en un `.qualilab` pasa a abrirlo.

#### Guardar, hacer copias de seguridad y continuar después {#salvar}

**Lo que se guarda solo.** Lo que haces con **un clic** (aplicar un código, elegir una opción, marcar una casilla, concordar) se guarda al instante. Lo que **escribes** (un memo, una nota, una respuesta escrita, un nombre, una instrucción) espera el botón **Guardar**, justo debajo del campo; `Ctrl+S` guarda de una vez todo lo pendiente. Cambiar de pantalla no pierde el texto: espera donde lo dejaste, y la barra de estado dice cuántos faltan por guardar.

**Continuar después.** En la próxima visita, **Continuar donde lo dejaste ▸ Reabrir** retoma el proyecto; el borrador aparece en la misma lista (**Continuar**). Para abrir otro proyecto, haz clic en la **píldora del proyecto** y en **Volver a la pantalla inicial**.

**Tres protecciones, para tres peligros:**

| Contra qué | Qué usar |
|---|---|
| Un error tuyo, de ahora mismo | `Ctrl+Z`, para códigos aplicados o quitados; **deshacer** en el [Registro de auditoría](#trilha-auditoria), para lo demás |
| Un cambio grande que salió mal (fusionar, eliminar, importar) | Una [copia espejo](#espelhos): la foto del proyecto, para volver a ese punto |
| Una computadora perdida, un archivo dañado, un navegador limpiado | Una copia fuera de él: **exportar ▾ ▸ .qualilab**, guardada en otro lugar. En el borrador, en Chrome o Edge, píldora del proyecto ▸ **Dónde quedan los datos ▸ Copia de seguridad automática en carpeta ▸ Elegir carpeta…** mantiene un `backup-automatico.qualilab` siempre actualizado; si el permiso caduca, elige la carpeta de nuevo |

**En dos computadoras.** Con un archivo guardado en Google Drive u OneDrive, cierra el proyecto en un equipo, espera a que termine la sincronización y solo entonces ábrelo en el otro; nunca trabajes en los dos al mismo tiempo. Si el archivo cambia por fuera mientras está abierto, QualiLab no lo sobrescribe: muestra la versión nueva y avisa si hay que rehacer tu último cambio.

**Lo que sale de tu computadora.** En un archivo, nada del proyecto. Lo único que se envía es un recuento anónimo, al crear el archivo, que la casilla **Contar la creación de este proyecto** desactiva.

#### Reconocer la pantalla, la píldora del proyecto y Mi cuenta {#a-tela}

![Pantalla de Codificación con menú lateral, encabezado, lector central, minimapa, panel derecho y barra de estado.](manual-img/19-codificacao.png)

La interfaz mantiene cinco áreas fijas:

- **Menú de la izquierda**, en cinco grupos que reflejan el flujo de la investigación: **Codificar** (*Codificación*, *Autocodificación*), **Leer y organizar** (*Lectura*, *Memos*, *Esquema*), **Analizar** (*Gráficos*, *Analizar con IA*, *Explorar con IA*), **Publicar** (*Piezas listas*, *Cuadro de evidencias*, *Informe*) y **Seguimiento** (*Registro de auditoría*). Solo aparece lo que vale para el proyecto (en [proyectos colectivos](#coletivos) entran también *Reconciliación* y el control de roles); en una ventana estrecha el menú se convierte en un cajón.
- **Encabezado:** logotipo y cambio de tema (claro u oscuro), **píldora del proyecto** (indica el modo: borrador, archivo, nube o sin conexión), **sello de IA**, la caja **buscar en todos los documentos…** (en Codificación y Lectura; en Memos, **buscar en todos los memos…**), **exportar ▾**, **importar ▾** y **Mi cuenta** (tus iniciales).
- **Área central:** en la Codificación, el lector trae selector de documento, navegación anterior/siguiente, **subir ▾**, búsqueda, menú **⋯**, embudo de código, opciones **Aa** (fuente, ancho y tema del lector) y un **minimapa** en el borde derecho que marca dónde hay resaltados y resultados de búsqueda.
- **Panel de la derecha:** cambia según la pantalla. Se abre y se cierra con el botón que lleva su nombre; el divisor se arrastra (doble clic restaura el ancho estándar).
- **Barra de estado (pie):** muestra **guardado HH:MM** o el estado de la nube, los **textos sin guardar** (haz clic para ver cuáles son y guardarlos o descartarlos desde ahí), avisos de fallo, **nueva versión disponible**, atajos (`?`), enlace al manual y la **versión** de la app.

Haz clic en la **píldora del proyecto** para abrir la ventana de gestión: **General** (nombre y tipo), **Equipo** (solo en la nube: quién está en el proyecto, invitaciones y distribución), **Dónde quedan los datos** (quién los alcanza, en un texto listo para el comité de ética, y cómo guardar en un archivo, enviar a la nube o hacer una copia de seguridad), **Espejos** y **Vaciar o eliminar** (solo para la administración).

Haz clic en el **sello de IA** para abrir la ventana **Inteligencia artificial**: arriba, si la IA está disponible en este proyecto; abajo, **tu** clave y tu modelo ([cómo configurarla](#chave-modelos)).

Haz clic en tus iniciales, en la esquina superior derecha, para abrir **Mi cuenta** (funciona en todos los modos): ajusta tu **Nombre** (es el que queda grabado en tus marcas, respuestas y notas; revísalo antes de empezar), el **Idioma** (*automático*, Português, English o Español, también seleccionable con `?lang=pt|en|es` sin alterar los textos del proyecto) y, en la nube, la contraseña y la lista **Mis proyectos**. En una computadora compartida, usa **Salir y quitar la clave**.

Los cuatro atajos más usados en el día a día son `Ctrl+K` (**comandos**: ir a una pantalla, a un documento, a los fragmentos de un código o a una acción), **clic derecho** sobre la selección o el resaltado, `Ctrl+Z` (deshacer marca) y `?` (ver todos los atajos en la app; consulta también el [mapa completo de atajos](#atalhos)). La dirección del navegador acompaña la pantalla, la subpestaña y el documento abierto: copia el enlace para volver al mismo punto. **Cada pantalla vuelve como la dejaste** mientras el proyecto está abierto: filtros, carpetas y familias abiertas, códigos marcados y el punto de la lista.

---

### Codificar y categorizar {#codificar}

La pantalla de **Codificación** es la mesa de trabajo principal de QualiLab. En ella colocas tus documentos y haces los **dos gestos** sobre cada uno: **codificar fragmentos** (marcar pasajes del texto con códigos) y **categorizar el documento** (responder atributos del caso entero en la pestaña **Categorías** del panel derecho). Los dos gestos se pueden hacer directamente desde aquí, incluso creando códigos en el momento de la lectura.

> **¿Ya tienes un libro de códigos o categorías definidas?** Se pueden crear y organizar de antemano en **[Esquema](#esquema)** (próximo capítulo) antes de empezar a marcar. Si prefieres descubrir temas durante la lectura, sigue directamente en esta pantalla y organízalo todo después en el Esquema.

#### Subir o pegar documentos {#enviar}

En la barra del lector de la **Codificación**, haz clic en **subir ▾** (o arrastra archivos directamente a la pantalla):

- **subir archivo(s)…** acepta `.txt`, `.md`, `.pdf`, `.docx` y subtítulos (`.srt`, `.vtt`), incluso varios a la vez.
- **pegar texto…** pide título y contenido y agrega el documento con **Agregar**.

| Tu material | Qué hacer |
|---|---|
| Una entrevista o un grupo focal grabado | QualiLab no transcribe ni codifica audio y video. Transcríbelo antes y sube el texto o los subtítulos (`.srt`, `.vtt`) |
| Texto en `.docx` o `.txt` | Súbelo directamente: se conservan párrafos y listas, y se reconocen los acentos de programas antiguos de Windows y Mac |
| PDF con texto | Súbelo directamente: la app reorganiza columnas, limpia encabezados repetidos y guarda el original junto al documento |
| PDF escaneado, con el aviso **`⚠︎ extracción`** o anotado a mano | Súbelo y resuelve el [OCR o la codificación por área](#pdf-ocr) **antes** de empezar a marcar |
| Una foto o imagen suelta | Ponla en un PDF y usa la [codificación por área](#pdf-ocr) |
| Respuestas de formulario, hoja de cálculo, Zotero, proyecto de otro programa | Entran por [**importar ▾**](#importar) |

Lo que no es texto queda fuera, igual que los archivos vacíos y los que ya están en el proyecto con el mismo nombre y el mismo texto; un aviso dice el nombre de cada uno.

> Pon títulos genéricos desde el principio (*ENT-04 · Pasante · Despacho B*). El título aparece en todas las salidas y la censura no lo alcanza. Para renombrar un documento, usa **⋯ ▸ editar título y texto** o el lápiz junto al nombre, en **Memos**. Antes de importar datos reales, comprueba la sensibilidad del material en [Clasifica el material antes de importarlo](#classificar).

#### Marcar, cambiar y deshacer códigos {#marcar}

1. **Selecciona** el pasaje en el lector. Aparece la **barra flotante** con los códigos recientes y **aplicar código ▾** (el clic derecho abre el mismo menú; con una selección activa, hacer clic en un código del árbol de la derecha también lo aplica).
2. En el menú, **buscar código…** busca por el nombre o por la ruta completa (*riscos* encuentra **Riscos e barreiras ▸ Alucinação e erro factual**, «Riesgos y barreras ▸ Alucinación y error factual»); `↑ ↓` y `Enter` aplican.
3. Si el código todavía no existe, escribe su nombre en la búsqueda del menú y pulsa `Enter` dos veces; o elige **+ Crear nuevo código**, indica el nombre y la posición y haz clic en **Crear y aplicar** (o usa **＋ código (primer nivel)** y **＋ subcódigo** en el panel derecho).

![Menú de aplicar código abierto sobre una frase seleccionada, con la búsqueda de sigilo y el código Confidencialidade e sigilo destacado.](manual-img/21-aplicar.png)

Un mismo fragmento puede recibir varios códigos. Una **línea bajo el resaltado** señala dos o más marcas superpuestas; en el mismo fragmento, el color es el del último código aplicado.

- **Clic derecho sobre el resaltado:** lista cada marca de ese lugar con **⇄** (cambiar el código conservando fragmento y nota), **✎** (abrir la nota; **✎●** cuando ya hay nota) y **✕** (quitar solo esa). En proyectos colectivos, la administración ve también **✓**, que lleva la marca a la referencia.
- **Clic en el resaltado + `Delete` / `Backspace`:** quita la marca enfocada con un aviso de **deshacer**.
- **`Ctrl+Z` (`⌘Z`):** deshace los códigos aplicados y quitados en la sesión, del más reciente hacia atrás. Las otras acciones (respuestas, notas, nombres) se deshacen en el [registro de auditoría](#trilha-auditoria).

![Menú contextual de un resaltado con las acciones cambiar código, nota y quitar para cada marca.](manual-img/22-grifo-menu.png)

Los números junto a los códigos, en el árbol de la Codificación, cuentan solo el documento abierto (es lo que dice el aviso **en este doc.**). Los totales del proyecto están en el Esquema y en los Gráficos.

#### Situaciones comunes al marcar {#marcar-casos}

- **El resaltado quedó corto o largo.** No se puede arrastrar el borde. Selecciona el pasaje con los límites correctos, aplica el mismo código y quita el resaltado anterior con clic derecho ▸ **✕**. Si tenía nota, copia antes su texto.
- **Dos códigos en la misma frase, o un código solo para una palabra dentro de un fragmento ya marcado.** Selecciona encima del resaltado, como si no estuviera ahí. Las marcas conviven, y el clic derecho muestra cada una por separado.
- **Código *in vivo*: las palabras de la persona se vuelven el nombre del código.** Selecciona la expresión, cópiala (`Ctrl+C`), abre el menú con el clic derecho, pégala en la búsqueda (`Ctrl+V`) y pulsa `Enter` dos veces: el código nace con esas palabras, ya aplicado. En el estudio de ejemplo, *Trabalho invisível de verificação* («trabajo invisible de verificación») nació así, de algo dicho en la ENT-02.
- **Guardar las citas más fuertes.** Crea un código para eso (en el ejemplo, *Citação emblemática*, «cita emblemática») y aplícalo encima del código temático. Al escribir, **Lectura ▸ Fragmentos** las reúne todas; cruzadas con un tema, en **Coocurrencia con**, quedan las mejores de ese tema.
- **Leer con menos resaltados en la pantalla.** En la Codificación, el [embudo](#buscar) muestra solo los códigos que elijas. Para el texto limpio, abre el documento en la [Lectura](#leitura) y desmarca **resaltados**.
- **Cambié de idea sobre el código, no sobre el fragmento.** Clic derecho ▸ **⇄** cambia el código y conserva el fragmento y la nota.

#### Completar las categorías del documento {#preencher-categorias}

Mientras un código marca pasajes, una **categoría** responde una pregunta sobre el documento entero (tipo de fuente, organización, fecha, posición general) y alimenta los filtros, las carpetas de la Lectura y el cruce **Código × Categoría**.

En la pantalla de **Codificación**, abre la pestaña **Categorías** del panel derecho y completa los campos del documento abierto. Arriba, **Atributos de este documento** explica el panel: viene abierto la primera vez y, una vez que lo contraes, sigue contraído en este navegador. La barra justo debajo indica cuántas categorías ya respondiste, y **solo pendientes** oculta las completadas.

La definición de cada categoría (la instrucción de llenado) viene contraída, para que la lista quepa en la pantalla: haz clic en el nombre, junto a la flecha, para leerla, y otra vez para contraerla. El campo de respuesta queda siempre a la vista. Elegir en una lista, marcar una casilla o hacer clic en **Sí** o **No** ya guarda; el texto, el número y la fecha esperan **Guardar** (o `Enter`). Una categoría que todavía no respondiste muestra **sin respuesta** junto al nombre. En proyectos colectivos, las respuestas de los colegas y la **Referencia** aparecen debajo del campo, que sigue vacío: guarda **tu** respuesta.

![Pestaña Categorías de la ENT-04 con dos respuestas dadas, la instrucción de Posição na hierarquia abierta y, debajo de cada campo, las respuestas de los colegas y la referencia.](manual-img/10-categorias-ent04.png)

Para crear categorías, cambiar valores o escribir instrucciones, haz clic en **Gestionar esquema de categorías** al final de la pestaña (o abre [Esquema ▸ Categorías](#esquema-categorias)). Si los datos ya están en Excel, [impórtalos](#atributos-planilha) en lugar de escribirlos.

#### Nota del fragmento {#nota-trecho}

Haz clic en un resaltado para abrir su nota en la pestaña **Memos** del panel derecho (en superposiciones, usa el **✎** de la marca deseada en el menú del resaltado). Escríbela y haz clic en **Guardar**. La nota aparece al pasar el ratón, acompaña al fragmento en la Lectura y sale junto con la cita en el **ATI** y en el **W3C**. Usa la nota para explicar *este* pasaje; el memo del documento para el caso; el memo del proyecto para lo que vale para todo el estudio.

#### Buscar, términos parecidos y filtro {#buscar}

- **localizar**, en la barra del lector: busca en el documento abierto, a partir de donde estás leyendo (`Enter` / `Shift+Enter` avanzan y retroceden).
- **buscar en todos los documentos…**, en el encabezado de Codificación y Lectura: abre la búsqueda en el proyecto, que agrupa las coincidencias con contexto por documento; al hacer clic vas al punto exacto, y la ventana se reabre en la coincidencia donde te detuviste. Admite mayúsculas, palabra completa y expresión regular.
- **`≈ términos parecidos`**, al lado de esa caja (solo el `≈` en una ventana más pequeña) y también dentro de la búsqueda en el proyecto: sugiere palabras **del propio corpus** con un sentido cercano (por ejemplo, buscar *medo* («miedo») sugiere *receio*, *susto*, *risco*, *pânico* y *preocupação*). Haces clic en los términos que sirvan y los fragmentos que traen aparecen marcados con `≈ término` en la lista. Funciona 100 % en el navegador (descarga un modelo ligero la primera vez), sin enviar datos fuera.
- **Embudo (filtro de código):** muestra solo los resaltados de los códigos seleccionados; elegir una familia incluye sus hijos. Si aplicas un código fuera del filtro activo, la marca se guarda normalmente, pero solo aparece al limpiar o ajustar el filtro.

La búsqueda muestra dónde está la palabra. Para **codificar** lo que encontró, mira lo que sigue.

![Buscar en todos los documentos con ≈ términos parecidos activo para medo, sugerencias receio y preocupação seleccionadas y resultados marcados con ≈ receio.](manual-img/26-termos-parecidos.png)

#### Codificar todas las apariciones de una palabra {#codificar-ocorrencias}

Es la búsqueda léxica con autocodificación de otros programas: tú das las palabras, la app encuentra las apariciones en todo el corpus, y tú apruebas. No usa IA y funciona sin internet, con la IA del proyecto desactivada.

1. Abre **Codificar ▸ Autocodificación ▸ Repetir Codificación** y haz clic en **Texto libre**, arriba.
2. Escribe un término por línea (*pasante*, *becario*, *júnior*). La palabra completa viene activada; puedes distinguir mayúsculas y usar expresiones regulares, como `pasant.*`.
3. En **Código a aplicar**, a la derecha, elige el destino y haz clic en **Buscar ocurrencias**.
4. Lee cada aparición en su contexto, rechaza las que no sirven y haz clic en **Aplicar N codificación(es)**.

Sin activar **Texto libre**, la misma pantalla parte de los códigos marcados a la derecha: busca, en el resto del corpus, texto idéntico al que ya codificaste con ellos. Así se [cierra la censura de un nombre](#repetir-censura).

> La marca queda del tamaño del término, no de la frase que lo rodea. Sirve bien para nombres, siglas y expresiones fijas. Para un tema, usa las apariciones como **pista de lectura**: abre cada una, lee el entorno y marca el pasaje que tiene sentido.

#### Cuando el documento es un PDF difícil: vista original, OCR y área {#pdf-ocr}

En la mayoría de los textos (`.txt`, `.md`, `.docx` y `.pdf` nativos), los subes y ya empiezas a codificar. Cuando un PDF vino escaneado, mal extraído o contiene anotaciones visuales, el lector ofrece cuatro recursos a medida (si quieres probarlos sin subir un PDF propio, el [corpus colectivo de ejemplo](#coletivos) trae dos PDF listos; sobre el envío de PDF originales a la nube del grupo, consulta [Mantener el servidor al día](#servidor-dia)):

- **original / texto:** en la barra del lector, alterna entre la página real del PDF (con zoom y los resaltados dibujados sobre ella) y el texto codificable, en el mismo punto de la lectura. En la página, seleccionas, codificas, haces clic en los resaltados y usas **localizar** como en el texto; `PageDown`, la barra espaciadora y la rueda del ratón bajan y, al final, pasan la página, y **Páginas** abre las miniaturas y el índice del PDF. El encabezado, el pie y el número de página repetidos aparecen en la página y no están en el texto, y por eso no reciben código. Cada fragmento conserva el número de la página de origen (**p. N**).
- **Aviso `⚠︎ extracción`:** señala texto sospechoso (documento vacío, casi sin espacios, caracteres corruptos como `Ɵ` o caracteres sustituidos, u OCR de baja confianza). Pasa el ratón para leer el motivo.
- **OCR en el navegador:** abre **⋯ ▸ ◎ OCR: leer páginas escaneadas o ilegibles**. El reconocimiento se ejecuta localmente en tu computadora, página a página, conservando las páginas nativas legibles (descarga el modelo solo la primera vez y necesita red en esa etapa). Después, las palabras leídas se pueden seleccionar sobre la propia imagen de la página. Ejecuta el OCR **antes** de codificar: cambiar el texto puede desplazar marcas, y la app avisa cuántas se verían afectadas.
- **Codificar por área:** útil para anotaciones al margen, sellos, cuadros o tablas que no se convirtieron en texto corrido. En la vista **original**, haz clic en **Codificar por área**, arrastra un rectángulo sobre la región, corrige el texto reconocido en **Revisar texto del área** y haz clic en **Aplicar y codificar** (`Ctrl+Enter`). El texto entra en el documento vinculado a la página y al código; el rectángulo sigue siendo clicable en la página.

![Nota de campo escaneada en la vista original, con el aviso de extracción en la barra y Codificar por área activo sobre una anotación al margen.](manual-img/08-nc01-area.png)

#### Editar el título, limpiar el texto y eliminar el documento {#editar}

Para correcciones puntuales en el texto importado (errores de OCR, saltos de línea o pies de página residuales), abre **⋯ ▸ editar título y texto**. Al hacer clic en **Guardar**, QualiLab **vuelve a anclar** automáticamente los resaltados existentes, pregunta antes cuando el borde de una marca quedó dentro de lo que reescribiste, o cuando se borró todo su texto (la marca sale con él), y registra la edición en el [Registro de auditoría](#trilha-auditoria) (**Cancelar** descarta). Puedes abrir otro documento en medio de la edición y volver: el texto sigue ahí. No uses la edición de texto para anonimizar: esa es la función de los [códigos de censura](#censurar). **eliminar documento** borra el documento con sus marcas, respuestas y notas. Antes de editar o eliminar material ya codificado, crea una [copia espejo](#espelhos).

---

### Esquema: códigos, categorías y definiciones {#esquema}

En **Leer y organizar ▸ Esquema** preparas y revisas todo el instrumento de la investigación: el árbol de **Códigos** (con definiciones, colores, mapa y conexiones) y el conjunto de **Categorías** de los documentos.

#### Crear códigos y familias {#criar-codigos}

En **Esquema ▸ Códigos**, organiza el árbol entero (el clic derecho en cualquier nodo abre **Editar código** y **Subcódigo aquí**). También puedes crear códigos directamente desde la pestaña **Codificar** (**＋ código (primer nivel)** y **＋ subcódigo**) o en el momento de marcar un fragmento (**+ Crear nuevo código**).

**La regla de las familias:** un código **agrupa** subcódigos o **recibe fragmentos**, nunca las dos cosas al mismo tiempo. El que tiene hijos es una **familia** (cuadrado hueco, suma las codificaciones de sus descendientes); el que no tiene hijos recibe resaltados (cuadrado lleno). Un código suelto en el nivel superior está en **Jerarquía 0**.

![Árbol del esquema en Esquema ▸ Códigos con familias huecas, códigos llenos y recuentos.](manual-img/14-arvore.png)

Cuando un código **que ya tiene fragmentos** recibe su primer subcódigo, la ventana **"nombre" se va a convertir en familia** te pide indicar qué fragmentos van al nuevo hijo; los demás van a **«nombre» (general)**, un pendiente visible para clasificarlo después. Haz clic en **Convertir** para confirmar.

#### Definición del código {#verbete}

La **definición** es el memo del código: qué es, qué incluye, qué excluye y la regla de desempate. Escríbela en **Esquema ▸ Códigos**, en **Memos ▸ Códigos** o, sin salir del texto, en la pestaña **Memos** del panel derecho (**Memo del código**). En la pestaña **Codificar**, hacer clic en un código sin texto seleccionado muestra la tarjeta de la definición debajo del árbol para una consulta rápida.

![Definición del código Uso na sombra en la pantalla Memos.](manual-img/16-verbete.png)

#### Crear y configurar categorías {#esquema-categorias}

Abre **Esquema ▸ Categorías** (o **Gestionar esquema de categorías** al final de la pestaña **Categorías** de la Codificación). Cada tarjeta trae nombre, tipo, valores, **Permitir "No informado"** y, en las listas, **Permitir "Otros"**; el asa **⠿** reordena las tarjetas. Arrastra los valores de una lista para cambiar su orden, que es el de todas las listas y gráficos (con el teclado, `←` y `→`); haz clic en **✎** (o haz doble clic en el valor) para renombrar una opción llevando junto todas las respuestas ya completadas con ella (en la nube, requiere tener el servidor actualizado). La **descripción / instrucción** orienta el llenado y acompaña los envíos a la IA. El nombre y la descripción solo se aplican al hacer clic en **Guardar** (para evitar cambiar la regla sin querer); el tipo y los valores se aplican al instante, y la app pregunta antes si algún documento ya tiene una respuesta que dejaría de caber (se conserva, marcada como **fuera de la lista**). Eliminar una categoría borra todas las respuestas ya completadas.

| Tipo | Cómo se completa | Uso típico |
|---|---|---|
| **Texto Cerrado** | Lista desplegable, un valor | Tipo de fuente, organización, cargo |
| **Opción Múltiple** | Botones visibles, un valor | Clasificaciones cortas o de juicio |
| **Casilla de Verificación** | Botones, varios valores | Varios atributos simultáneos |
| **Número** | Solo números (acepta decimales como `12,5`) | Edad, tamaño, duración |
| **Fecha** | `DD / MM / AAAA`, partes opcionales (`//2026`), o **No informada** | Fecha de la recolección o de la norma (activa el gráfico **Tiempo**) |
| **Sí/No** | Dos botones | Criterio binario |
| **Texto Abierto** | Campo libre; no entra en cruces | Síntesis descriptiva y observaciones |

![Esquema de categorías en tarjetas editables, con el tipo de campo, la instrucción y las opciones de cada una.](manual-img/11-esquema-categorias.png)

#### Colores del árbol {#cores}

El color viene de la familia de primer nivel y se aclara en cada nivel del árbol. En **Editar código**, ajusta **Color de la familia**, **Saturación**, **gris** (neutro, útil para un código como "descartar": solo cambia el color, los fragmentos siguen contando) o **inédito** (un color lejos de los que usan las otras familias); el cambio se propaga a los subcódigos. En la misma ventana de edición está también la opción **⦸ Código de censura**, detallada en el capítulo siguiente ([Censurar el corpus](#censurar)).

#### Ordenar el árbol: qué gesto usar {#reorganizar}

Todo ocurre en **Esquema ▸ Códigos**. Hacer clic en el nombre de un código abre su panel **Detalles**, a la derecha; las **casillas** a la izquierda de los nombres sirven para actuar sobre varios a la vez.

| Quiero… | Hago |
|---|---|
| Cambiar el nombre | Clic en el código, escribo en el campo de arriba de **Detalles** y hago clic en **Guardar** |
| Poner un código dentro de una familia | **Detalles ▸ Mover a familia…** |
| Poner varios de una vez | Marco las casillas y uso **agrupar o fusionar › ▸ Agrupar** |
| Sacar un código de la familia | **Detalles ▸ Promover a Jerarquía 0**: vuelve al primer nivel |
| Cambiar el orden | Arrastro por el tirador **⠿** (solo entre hermanos, dentro de la misma familia) |
| Hacer de dos códigos uno solo | [Fusionar](#juntar-codigos) |
| Hacer de un código varios | [Dividir en subcódigos](#dividir-codigo) |
| Borrar | **✕**, en la fila del código: borra también sus subcódigos y **todas sus marcas** |

#### Renombrar y mover códigos {#mover-codigos}

**Renombrar** no toca ningún fragmento: todos pasan a mostrar el nombre nuevo. También se puede hacer en la Codificación, con clic derecho en el código ▸ **Editar código**.

**Mover a familia…** pregunta el **Código padre**: una familia que ya existe, cualquier otro código o **＋ crear nuevo**. Los fragmentos, las notas y la definición van con él. Si el destino ya tenía fragmentos propios, se convierte en familia, y la app avisa que esos fragmentos van a un subcódigo **(general)**, dentro de él.

![Panel Detalles del código Citação emblemática con Mover a familia abierto y la familia Trabalho e hierarquia elegida.](manual-img/14a-mover-familia.png)

**Sacar de la familia** es **Promover a Jerarquía 0** (el primer nivel del árbol). Una familia que pierde todos sus subcódigos vuelve a ser un código común, que puede recibir fragmentos.

En el [Mapa](#mapa-conexoes), lo mismo se hace con clic derecho en la burbuja ▸ **mover dentro de otro…**.

#### Unir dos códigos en uno {#juntar-codigos}

Úsalo cuando dos códigos dicen lo mismo. En proyectos colectivos, solo la administración fusiona.

1. Lee los dos. El icono de libro, en el panel, abre los fragmentos de cada código; al volver, la selección sigue ahí.
2. **Copia la definición** del código que va a desaparecer, si dice algo que el otro no dice: el texto **no pasa** al código que queda.
3. Marca las dos casillas, haz clic en **agrupar o fusionar ›** y elige **Fusionar**.
4. Elige el código que **queda** (viene marcado el más usado) y haz clic en **Fusionar**.

![Panel Detalles en Fusionar, con dos códigos marcados en el árbol y la elección de cuál queda.](manual-img/17-mesclar.png)

Los fragmentos, notas, subcódigos y conexiones de los demás pasan a él, sus cajas en los [lienzos](#quadro-conexoes) también, y los demás se eliminan. Una conexión que quedaría repetida, o que uniría el código consigo mismo, sale, y la app dice cuántas. No se puede fusionar una familia dentro de un subcódigo suyo.

#### Dividir un código en subcódigos {#dividir-codigo}

Úsalo cuando un código creció demasiado y reúne cosas distintas. En el ejemplo, *Uso na sombra* («uso en la sombra») mezcla a quien usa una cuenta personal y a quien le oculta el uso a la jefatura.

1. Haz clic en el código y en **⑃ Dividir en subcódigos**.
2. Ponle nombre a cada subcódigo nuevo. Cada uno recibe una columna y un número.
3. Recorre los fragmentos con `↑ ↓` y pulsa el número del destino. Un fragmento puede ir a más de uno; **Mutuamente excluyente** lo limita a uno solo, lo que la comparación entre codificadores suele exigir.
4. Haz clic en **Dividir código**. Lo que quedó sin destino va a **(general)**, dentro de la familia, y espera tu decisión.

![Pantalla Dividir con los fragmentos de Uso na sombra en filas, dos columnas de subcódigos nuevos y la barra que muestra cuántos ya tienen destino.](manual-img/17a-dividir.png)

> Fusionar, dividir y eliminar **no tienen Ctrl+Z**. La app guarda antes una copia espejo (como máximo una cada 10 minutos). Antes de un cambio grande, haz la tuya: una [copia espejo manual](#espelhos), con nombre.

#### Mapa de códigos y conexiones {#mapa-conexoes}

Arriba en **Esquema ▸ Códigos**, alterna entre **Árbol** y **Mapa**. En el mapa, cada burbuja representa un código (tamaño proporcional a las codificaciones, color de la familia) y su posición queda guardada. Arrastra las burbujas, usa **ajustar** para encuadrar, **organizar** para recalcular la disposición y **líneas** para mostrar la jerarquía. La rueda del ratón controla el zoom (de lejos solo aparecen los nombres de las familias), el icono **✥** (o `Espacio` + arrastrar) desplaza el cuadro, `Ctrl+clic` o el lazo seleccionan varios nodos y el **clic derecho** en una burbuja permite mover, fusionar, crear un subcódigo y eliminar.

![Vista Mapa del esquema con Proibição informal seleccionado y sus conexiones en el panel Detalles.](manual-img/18-mapa-conexoes.png)

Una **conexión** registra una relación interpretativa entre dos códigos (o entre un código y una categoría). En el panel **Detalles** de un código (o en la tarjeta de una categoría), abre **Conexiones ▸ + conectar** y elige la **Relación** (*está asociado a*, *es parte de*, *es causa de*, *contradice*, *es un(a)*, *es propiedad de*, o crea una con **nueva relación…**), la **Flecha** (con flecha, sin flecha o en los dos lados) y el destino; el **Comentario** y un fragmento como **Evidencia** son opcionales. La frase en lo alto de la ventana muestra la conexión entera, con la flecha dibujada, a partir del código o la categoría cuyo panel está abierto; en una relación con flecha, **invertir** intercambia los dos lados, y la app avisa cuando ya existe la conexión en el sentido contrario. En la lista del panel, la conexión que llega aparece con el otro lado como sujeto (*Presión del jefe es causa de este código*).

El lápiz junto a una conexión abre la misma ventana para **editarla**: la relación, la flecha, los lados, el comentario y la evidencia. La flecha es de la relación, y no de una sola conexión: cambiarla cambia todas las conexiones que usan esa relación, y la ventana dice cuántas son antes de que guardes. En un [proyecto colectivo](#coletivos), solo quien creó una conexión, o la administración, la edita o elimina (la que vino de una importación, o de alguien que ya no está en el equipo, no tiene dueño: solo la administración la cambia); y solo la administración cambia la flecha de una relación que ya existe y abre **gestionar relaciones…**, donde también renombra las relaciones y elimina las que nadie usa.

La conexión es una afirmación tuya con autoría, no un recuento (para la superposición en el texto, usa el gráfico de Coocurrencia). Las conexiones viajan en `.qualilab` y `QDPX`. Para armar el dibujo de una hipótesis, solo con los códigos que le importan, usa el [Lienzo de conexiones](#quadro-conexoes): el botón **dibujar con cajas y flechas, en el Lienzo**, en el mismo panel, lleva hasta él.

---

### Censurar el corpus {#censurar}

#### Marcar códigos de censura y aplicarlos en el texto {#codigo-censura}

Crea una familia de censura en el **Esquema** (por ejemplo, **Censura**, con **Pessoa**, **Organização** y **Lugar ou caso identificável**, «Persona», «Organización» y «Lugar o caso identificable»), abre **Editar código** y activa **⦸ Código de censura**.

La marca vale para la familia entera: cualquier subcódigo creado o movido dentro de ella nace censurado (la app avisa cuántos fragmentos pasan a estar enmascarados). Sacar un código de la familia **no** desactiva la censura; desmarcarla exige una acción explícita en el propio código. Si un archivo importado o antiguo trae un subcódigo dentro de una familia de censura **sin** la marca, QualiLab lo trata igualmente como censura en todo lo que sale de la app (informes, piezas listas, IA y asistentes). Los códigos de censura quedan fuera de las conexiones y de la reorganización por IA.

Al aplicar un código de censura a identificadores en el texto, el fragmento recibe una **caja rayada** en el lector y sigue legible para que puedas trabajar (ten cuidado al proyectar o compartir la pantalla).

![Fragmento censurado con resaltado rayado en el lector, todavía legible durante el trabajo.](manual-img/27-censura.png)

#### Cerrar todas las apariciones de un nombre {#repetir-censura}

La censura protege solo el **fragmento** marcado, no la palabra en todo el corpus. Para encontrar las otras apariciones sin depender de la IA, usa **Codificar ▸ Autocodificación ▸ Repetir Codificación**, en dos pasadas:

1. **Lo que ya está marcado.** Marca el código de censura en el panel de la derecha y haz clic en **Buscar ocurrencias**: la app busca, en todos los documentos, los mismos textos que ya censuraste.
2. **Las variantes.** Haz clic en **Texto libre**, escribe un término por línea (*a Castilho*, *Dr. Sérgio*, siglas), elige el código de censura en **Código a aplicar** y busca de nuevo ([paso a paso](#codificar-ocorrencias)).

En las dos, revisa cada aparición en su contexto, rechaza las inadecuadas y haz clic en **Aplicar N codificación(es)**. La app no identifica sinónimos ni pistas indirectas: la revisión humana sigue siendo indispensable.

![Repetir Codificación con coincidencias idénticas de un nombre todavía sin censura para aprobar una a una.](manual-img/28-repetir.png)

#### Qué enmascara la censura y qué no {#censura-saidas}

| Dónde aparece | Cómo sale el fragmento censurado |
|---|---|
| Lector (Codificación y Lectura) | Entero, en claro, con caja rayada |
| Vistas previas de tarjetas (`Lectura ▸ Documentos`) | Enmascarado |
| Informe Estándar, ATI y W3C | `[trecho censurado]` («fragmento censurado»); los códigos de censura desaparecen |
| Piezas listas, Cuadro de evidencias y *Copiar como cita* | `[censurado]` en lugar de la parte censurada; los códigos de censura desaparecen |
| Analizar con IA y Autocodificación | `[trecho censurado]` (salvo inclusión explícita en Analizar) |
| Explorar con IA y *Usar en mi asistente* | Franja `█` del mismo tamaño; los códigos de censura desaparecen |
| Gráficos (*Ignorar censura*) | Fuera de los recuentos y enmascarado en la Nube |
| **`exportar ▾`** (`.qualilab`, JSON, CSV, QDPX) | **Entero, en claro** (a propósito, para un intercambio sin pérdida) |

Una excepción protege lo que la máscara oculta: la **nota analítica** de un fragmento que toca una franja censurada queda fuera del ATI, del W3C, del Cuadro de evidencias y de todo lo que va a un modelo de IA, porque al lado del `[censurado]` podría decir el nombre; la pantalla indica cuántas notas salieron. Fuera de eso, la censura **no** alcanza los títulos de los documentos, los valores de las categorías, los memos ni las demás notas de fragmento. Para convertir esta protección técnica en una anonimización segura para publicar, consulta [Anonimización y copia de publicación](#etica).

---

### Lectura, memos, gráficos e historial {#ler-contar}

#### Lectura por documentos y por fragmentos {#leitura}

En **Leer y organizar ▸ Lectura**, lees el corpus sin riesgo de crear resaltados por error, de dos maneras: un documento entero, con los códigos en el margen, o todos los fragmentos de un código, de todos los documentos. En [proyectos colectivos](#coletivos), el selector **`Ver:`** de arriba elige la capa que se muestra.

**▤ Documentos** se abre en carpetas: **Todos**, **Sin categoría** y una carpeta por categoría. Cada tarjeta muestra páginas, número de fragmentos y una vista previa ya con la censura enmascarada.

![Lectura ▸ Documentos organizada en las carpetas Todos, Sin categoría y carpetas por categoría.](manual-img/36-leitura-documentos.png)

Dentro del documento, el margen derecho trae el **nombre de cada código**, a la altura del fragmento y con un corchete de su color:

- **Haz clic en el nombre, o en el resaltado,** para leer ahí mismo la nota analítica y ver quién lo marcó. Un icono avisa qué códigos tienen nota; un clic fuera la cierra. **abrir en Codificación →** lleva al fragmento, para editar.
- **Sobre la hoja,** **Carpetas** vuelve a las carpetas y **Codificar** abre el documento en Codificación; las flechas **‹ ›**, junto al título, pasan al anterior y al siguiente.
- **La casilla resaltados** activa o desactiva los colores y los nombres: sin ella, queda el texto limpio.
- **Clic derecho en un resaltado:** **Copiar como cita** copia el fragmento con la censura aplicada y la referencia de la fuente, listo para pegar en Word; **Usar en un cuadro** lleva el fragmento al [Cuadro de evidencias](#quadro-evidencias), ya marcado. Con texto seleccionado, el clic derecho sigue siendo el menú del navegador, excepto en un proyecto colectivo, donde el mismo menú trae **De acuerdo** y **Discrepo**.

![Documento abierto en la Lectura, con los nombres de los códigos en el margen y la nota analítica de un fragmento abierta a su lado.](manual-img/36a-leitura-margem.png)

En una ventana estrecha no hay margen, y el clic en el resaltado muestra lo mismo debajo del texto.

**✎ Fragmentos** abre una carpeta por código de primer nivel y lista todos los extractos de un código, agrupados por documento. Hacer clic en el texto abre el documento en el punto exacto. En la esquina de cada tarjeta, **anotar** abre la nota analítica y, donde ya hay nota, un icono muestra lo que se escribió y quién lo hizo. En proyectos colectivos, el mismo recorte marcado por varias personas aparece una sola vez, con un globo por autor y el sello **✓ referencia**; la administración puede consolidar desde ahí mismo, con **Aceptar en la referencia →**.

![Lectura ▸ Fragmentos con Uso na sombra mostrando 13 fragmentos y 22 codificaciones, autores y notas.](manual-img/37-leitura-trechos.png)

> **Dos unidades:** un **fragmento** es un trozo distinto de texto; una **codificación** es cada aplicación de un código. En proyectos colectivos, *13 fragmento(s) · 22 codificaciones* significa 13 trozos marcados 22 veces en total entre las capas. El árbol y los Gráficos cuentan **codificaciones**.

#### Leer lo que dijo un grupo sobre un tema {#cruzar}

Es la consulta más común de un análisis comparado: *¿qué dicen los socios sobre la alucinación? ¿Y los pasantes?* Hay dos caminos, según el punto de partida.

**Ya sabes lo que buscas.** En **Lectura ▸ Fragmentos**, abre el código y restringe:

- **Filtrar por categorías**, a la derecha, elige los documentos (*Posição na hierarquia: Sócio(a)*, «Posición en la jerarquía: Socio(a)»). Los filtros se suman.
- **Coocurrencia con:** deja solo los fragmentos que se superponen con otro código. El menú es el mismo de aplicar, acepta una familia entera, y **y también…** agrega un tercero.

**Quieres ver dónde está la diferencia.** En **Gráficos ▸ Código × Categoría**, elige la categoría y lee la tabla entera. **Hacer clic en una celda** abre en Fragmentos los pasajes de ese código, en ese grupo.

![Gráfico Código × Categoría que cruza los códigos con la posición sobre el uso de la IA; cada celda abre los fragmentos correspondientes.](manual-img/39-graficos-codigo-categoria.png)

Una celda vacía también informa: puede ser silencio del grupo, o falta de codificar. Lee sus documentos antes de concluir.

#### Memos {#memos}

**Leer y organizar ▸ Memos** reúne en el índice lateral (con búsqueda por título y contenido): **Memo del proyecto**, **Documentos**, **Fragmentos anotados**, **Códigos** (definiciones) y, en la parte de IA, **Conversaciones guardadas**, **Memo para la IA**, **Prompts guardados** y **Memoria del proyecto**. Los fragmentos anotados vienen por documento, en el orden del texto, y **ver en el documento** abre cada uno en la Lectura; el **Atrás** del navegador te trae de vuelta a la nota. Lo que escribes en un memo se graba al hacer clic en **Guardar** (o `Ctrl+S`); hasta entonces puedes abrir otros memos y volver. El **Memo del proyecto** no va automáticamente a la IA: solo el **Memo para la IA** (y lo que marques en **Configurar Prompt**) entra en los envíos.

#### Registro de auditoría {#trilha-auditoria}

**Seguimiento ▸ Registro de auditoría**, la última entrada del menú, es el historial del proyecto, por día, con hora y autor: las **operaciones** (importaciones, consolidaciones, fusiones, divisiones, ediciones de texto, lotes, copias espejo, exportaciones y cambios de configuración) y **cada acción individual** (crear, renombrar o mover un código, crear o cambiar una categoría, aplicar y quitar un código, responder una categoría, escribir una nota).

![Pantalla Registro de auditoría, con las barras por día arriba, la línea de tiempo en el centro y los filtros a la derecha.](manual-img/40-trilha-de-auditoria.png)

- **Deshacer:** tus diez últimas acciones individuales tienen el botón **deshacer**, en el mismo navegador y mientras nada haya cambiado sobre ellas. Vale para aplicar y quitar un código, respuestas, notas, códigos o categorías creados o cambiados y nombres de documento. Mover un código, marcarlo como censura y las operaciones no tienen el botón. Deshacer se convierte en una fila más del registro.
- **Barras de arriba:** cuántas acciones hubo cada día (o semana, mes, año, según la duración del proyecto). Haz clic en una barra para ver solo ese período; haz clic otra vez para volver.
- **Búsqueda:** escribe el nombre de un código o documento para ver todo lo que ya le ocurrió.
- **Panel Filtros:** **Solo operaciones** oculta las acciones una por una; y hay filtros por tipo, por persona y por los documentos y códigos más citados. Los filtros se suman, y **Limpiar filtros** los quita todos.
- **Filas resumidas:** tres o más acciones iguales seguidas, de la misma persona en el mismo día, se convierten en una fila que se abre con **ver una por una**. La copia espejo automática aparece como la marca *espejo guardado antes* en la operación que la motivó.
- **Exportar CSV:** lleva el registro entero, incluso con un filtro activo.

El registro no guarda el texto de los fragmentos, las notas y las respuestas libres, ni el contenido borrado, y no anota la lectura ni la navegación. Para volver atrás una operación, usa las [copias espejo](#espelhos). En el Informe aparece como **historial del proceso**.

#### Gráficos que vuelven al texto {#graficos}

En **Analizar ▸ Gráficos** aparece una figura a la vez, con número, título y una **línea de base** declarativa (*Base · documentos · codificaciones · capa · filtros*) lista para copiar en la leyenda. **SVG** y **PNG** descargan la figura. Al volver a los Gráficos, se reabren en el gráfico en el que estabas, y el botón **Atrás** del navegador pasa de un gráfico al anterior.

| Pestaña | Qué muestra | Detalle importante |
|---|---|---|
| **Frecuencia** | Aplicaciones por código (`Top: 10 / 25 / 50 / Todos`) | Cuenta codificaciones |
| **Nube** | Palabras más frecuentes en los fragmentos codificados | Haz clic en una palabra para enviarla a **⦸ Palabras ignoradas** (acepta comodines como `entrevistad*`) |
| **Coocurrencia** | Matriz de pares de códigos superpuestos | Ejes X e Y configurables |
| **Código × Categoría** | Distribución de los códigos por los valores de una categoría | Sin referencia, cuenta la respuesta de cada persona. La columna `(sin valor)` señala los documentos sin respuesta |
| **Conexiones** | Las [conexiones](#mapa-conexoes) del proyecto. Se abre en el **[Lienzo](#quadro-conexoes)**, que armas tú; **Red**, **Matriz** y **Tabla** las muestran todas | Con más de 24 conexiones, la **Red** se abre en la **vecindad** del código con más conexiones (cambia el centro en la barra, o pide **ver la red entera**); la **Matriz** llega hasta 15 nodos; por encima, usa la **Tabla** o filtra por tipo de relación |
| **Cobertura** | % de caracteres del corpus cubierto por cada código | La superposición del mismo código se cuenta una sola vez |
| **Tiempo** | Codificaciones por año | Aparece cuando hay una categoría de tipo **Fecha** |
| **Codificadores** | **Producción:** cuántas codificaciones hizo cada persona. **Concordancia:** cuántas personas usaron cada código (en [proyectos colectivos](#coletivos)) | No es un porcentaje de acuerdo ni un kappa: dos codificadores pueden usar el mismo código en fragmentos distintos. El acuerdo fragmento por fragmento está en la [Reconciliación](#reconciliacao) |

![Matriz de coocurrencia en Gráficos con la línea de base justo debajo del título.](manual-img/38-graficos-coocorrencia.png)

**Hacer clic en una barra o celda abre los fragmentos correspondientes** en **Lectura ▸ Fragmentos**, conservando los mismos filtros. Los gráficos salen como imagen; para tener los números en una hoja de cálculo, usa **exportar ▾ ▸ CSV (fragmentos codificados)**. En el panel derecho, **Filtrar por categorías** recorta documentos, **Ignorar censura** (activado por defecto) excluye los códigos de censura y enmascara el texto en la Nube, y **Texturas en las barras** mejora la lectura en impresión monocromática.

#### Lienzo de conexiones {#quadro-conexoes}

En **Analizar ▸ Gráficos ▸ Conexiones**, el **Lienzo** es una hoja en blanco para armar una hipótesis solo con los códigos y las categorías que le importan. Son tres gestos:

1. **Traer:** arrastra un código o una categoría de la lista de la derecha a la hoja, o haz clic en el nombre para ponerlo en el centro. Si el proyecto ya tiene conexiones, el botón **traer los N que ya tienen conexión** arma el primer dibujo de una vez.
2. **Conectar:** detén el ratón sobre una caja y tira de uno de los puntos de su borde hasta la otra (o `Alt` + arrastrar). Mientras el lienzo no tiene ninguna flecha, los puntos quedan siempre a la vista. La ventana **Nueva conexión** se abre con los dos lados elegidos: elige la **Relación** y la **Flecha**, y haz clic en **Conectar**.
3. **Ordenar:** arrastra la caja para moverla y el fondo para desplazarte; la rueda del ratón hace zoom. El botón **organizar** acerca lo que está conectado; enseguida aparece **deshacer**, que vuelve a la disposición anterior.

![Lienzo con cinco códigos del estudio conectados por flechas, la tarjeta de una conexión abierta en la esquina y la lista de códigos a la derecha.](manual-img/38a-quadro-conexoes.png)

Las flechas son las [conexiones](#mapa-conexoes) del proyecto, no un dibujo aparte: la que creas aquí aparece en el **Esquema**, la **Red**, la **Matriz** y la **Tabla**, y una creada en el Esquema aparece aquí cuando sus dos extremos están en el lienzo. Por eso son dos gestos distintos: **quitar del lienzo** (o la tecla `Supr`, `Delete` en algunos teclados, con la caja seleccionada) solo quita la caja de este dibujo, y el código sigue en el proyecto; **eliminar conexión**, en la tarjeta de la flecha (o `Supr`, con la flecha seleccionada), borra la conexión del proyecto entero, y la app pregunta antes.

Haz clic en una caja o en una flecha para abrir su tarjeta: el comentario y la evidencia de la conexión, los fragmentos del código y los vecinos que quedaron fuera del lienzo (un clic trae cada uno). Un doble clic en la flecha, o **editar** en su tarjeta, abre la ventana para cambiar la relación, la flecha o los lados. Un proyecto puede tener varios lienzos, uno por hipótesis: **＋ nuevo lienzo** crea otro, y el lápiz junto al nombre lo renombra. Los códigos de censura no entran. **SVG** y **PNG** descargan el lienzo entero, incluido lo que está fuera de la pantalla.

En [proyectos colectivos](#coletivos), quien puede editar códigos ordena los lienzos y conecta las cajas; renombrar o eliminar un lienzo, y editar o eliminar una conexión, corresponde a quien los creó o a la administración. En una nube de grupo creada antes de la 2.0, el **Lienzo** solo funciona después de **Actualizar el servidor**. Los lienzos viajan en el `.qualilab` y salen en el `QDPX` (QualiLab todavía no lee de vuelta los diagramas de un `QDPX`).

---

### Autocodificación, IA y asistentes (opcional) {#ia}

Si prefieres trabajar sin IA, puedes saltarte este capítulo entero (el recurso **Repetir Codificación**, que no usa IA, está en el [capítulo de censura](#repetir-censura)).

#### IA en el proyecto {#ia-projeto}

Haz clic en el **sello de IA** del encabezado: en **En este proyecto**, defines la disponibilidad de la IA (en un proyecto colectivo, solo la administración cambia esta elección):

| Elección | Quién ve las pantallas de IA |
|---|---|
| **Activados** | Todos (en equipo, excepto el rol de solo lectura) |
| **Solo para administradores** | Solo la coordinación (en proyectos colectivos) |
| **Desactivados** | Nadie, la administración incluida |

Con la IA desactivada, desaparecen **Analizar con IA**, **Explorar con IA**, **Usar en mi asistente** y los cuatro asistentes con IA de la Autocodificación. Se mantienen **Repetir Codificación** (local, sin IA) y las conversaciones y memorias ya guardadas.

#### Clave, modelos oficiales, precios y OpenRouter {#chave-modelos}

Haz clic en **configurar clave**, en el encabezado (o en el **sello de IA**): es la parte **Tu clave y modelo** de la ventana. La clave sirve para todos tus proyectos en este navegador.

![Ventana Inteligencia artificial, con el proveedor elegido, la clave escrita y los modelos Económico, Equilibrado y Más capaz, con precio.](manual-img/48-minha-conta.png)

1. **Proveedor:** elige **Google Gemini**, **OpenAI**, **Anthropic**, **OpenRouter**, **Azure OpenAI**, **Personalizado** (API compatible con OpenAI) u **Ollama (local)** (`http://localhost:11434/v1`, sin costo de API). Una línea justo debajo informa la ruta de la llamada.
2. **Clave y dirección:** pega tu clave de API (no hace falta en Ollama). Azure, Personalizado y Ollama piden también la **URL base**.
3. **Modelos y precios:** en las rutas alojadas, haz clic en **Consultar modelos disponibles y precio** para cargar la **lista oficial** accesible con tu clave junto con los **precios de referencia de OpenRouter** (US$ por millón de tokens, con la fecha de la consulta). Los tres botones de elección rápida pasan a mostrar automáticamente las franjas **Económico**, **Equilibrado** y **Más capaz** entre los modelos más recientes de tu clave, y el selector trae *Sugeridos* y *Otros disponibles*. Si lo prefieres, escribe cualquier ID a mano.
4. **Guardar.** El botón **Quitar la clave** la saca del navegador.

**No hay modelo predeterminado.** La lista viene siempre del propio proveedor, con tu clave: sin un modelo elegido, QualiLab no envía nada. El sello **IA** del encabezado muestra el estado: **amarillo** mientras falte la clave o el modelo, con el aviso **configurar clave** (o **elegir modelo**) al lado, y **verde** una vez configurado, con el modelo en uso al lado (en OpenRouter, Ollama o un servidor propio, también el nombre del servicio). Al hacer clic en el sello, en ese aviso o en el modelo se abre esta ventana.

**En OpenRouter:** haz clic en **Consultar lista y precios** para cargar sugerencias al escribir `empresa/modelo`, y usa **Guardar como favorito** para fijar tus modelos frecuentes arriba, en **Favoritos** (con precio e indicación de compatibilidad con herramientas; **Quitar de favoritos** lo deshace). Los modelos marcados **sin herramientas** funcionan en *Analizar con IA* y en *Sugerir Codificación / Categorización / Organizar Códigos*, pero fallan en **Definir Categoría** y **Explorar con IA**.

> **Privacidad de la clave y ruta:** la clave queda **solo en este navegador**, que habla directamente con el proveedor elegido. Excepciones: **Ollama** procesa en tu computadora (autoriza la dirección de la app en su variable `OLLAMA_ORIGINS` y, si el navegador bloquea `localhost`, abre la app servida localmente); **OpenRouter** actúa como intermediario antes de quien ejecuta el modelo; **Azure** y **Personalizado**, cuando el servidor del modelo no acepta llamadas hechas directamente desde el navegador, pueden pasar por la función `ai-ask` de la nube conectada, que entonces ve el material; sin una nube conectada, no hay segundo intento.

**Costo estimado y límites:** cada pantalla muestra tokens y una estimación (**≈ R$**) antes del envío; sin precio consultado, aparece **Costo no disponible** y solo los tokens. En **Costo estimado (calculadora)**, ajusta el tipo de cambio y las tarifas manuales de Azure/Personalizado (los valores son un orden de magnitud y pueden no reflejar la caché ni el cobro final). Cada envío acepta unos **400 mil caracteres por documento** (≈133 páginas) y **600 mil en total** (≈200 páginas): por encima de eso, una franja de aviso informa exactamente qué se cortó u omitió. **Explorar con IA** tiene un límite propio, de 250 mil caracteres por conversación, porque la IA lee de a poco; el contador está al pie de la pantalla.

#### Autocodificación: visión general y las cinco tarjetas {#auto-codificacao}

**Codificar ▸ Autocodificación** se abre en una visión general con cinco tarjetas (con la IA desactivada, se abre directamente en **Repetir Codificación**). En todas ellas, nada se graba sin que lo revises y hagas clic en **Aplicar**. Usa el botón de volver del encabezado para regresar a las tarjetas o alterna con las pestañas de arriba.

![Visión general de la Autocodificación con la tarjeta local Repetir Codificación (incluye Texto libre) y los cuatro asistentes con IA.](manual-img/47-hub-autocodificacao.png)

| Tarjeta | ¿IA? | Qué hace | Cuidado principal |
|---|---|---|---|
| **Repetir Codificación** | **No (local)** | Busca, en todo el corpus, textos idénticos a los ya codificados o palabras que tú escribes ([paso a paso](#codificar-ocorrencias)) | Funciona sin conexión y sin clave; aplica como marca manual |
| **01 · Sugerir Codificación** | Sí | Propone fragmentos para códigos existentes (no crea códigos) | Revisa especialmente **≈ localización aproximada**; para cambiar los límites, rechaza y marca a mano |
| **02 · Sugerir Categorización** | Sí | **Normal:** sugiere campos vacíos (filtro **sin valor**) o divergentes. **Evaluación a ciegas:** 1 llamada por documento sin mostrar la referencia, el Memo para la IA ni la Memoria | En el modo a ciegas, el **Marcador** separa *coincide / diverge / la IA no respondió / sin referencia* |
| **03 · Definir Categoría** | Sí (*tools*) | Con un mínimo de 6 respuestas humanas, separa **entrenamiento** y **reservados**, induce la definición operativa y prueba el borrador a ciegas en los reservados | Lee **Casos que la regla no explica**, **Puntos abiertos** y **Casos sin evidencia** |
| **04 · Organizar Códigos** | Sí | Analiza el esquema (con o sin muestras de fragmentos) y propone fusionar, agrupar, mover, renombrar y promover | Los códigos de censura quedan fuera; haz una [copia espejo](#espelhos) antes de aplicar |

**Cómo usar cada una:**

- **Sugerir Codificación.** Marca documentos y códigos en el panel **Material** y pide las sugerencias. Lee cada una con su motivo, abre **ver en el documento** si dudas y acepta o rechaza. Funciona mejor con pocos códigos por vez, y con [definiciones](#verbete) escritas: por ellas decide el modelo.
- **Sugerir Categorización.** En el modo normal, elige categorías y documentos (el filtro **sin valor** toma solo los vacíos) y aprueba valor por valor. **Evaluar a ciegas** sirve para otra cosa: probar si la instrucción de la categoría está clara. Donde la IA difiere de ti, vuelve a leer la instrucción antes de culpar a la IA o a ti; si es ambigua, reescríbela y evalúa de nuevo.
- **Definir Categoría.** Para cuando clasificas bien, pero no sabes decir la regla. Elige una categoría ya respondida, haz clic en **Proponer definición**, lee los **Casos que la regla no explica** (ahí vive el criterio que usas sin darte cuenta), edita el texto, haz clic en **Probar la definición** en los documentos reservados y solo entonces en **Aplicar a la categoría**.
- **Organizar Códigos.** Pide el análisis y trata cada propuesta como una pregunta: *¿estos dos son de verdad lo mismo?* Aplica una por vez, empezando por las que no tocan fragmentos (renombrar, mover), y deja las fusiones para el final, después de leer los fragmentos de los dos códigos.

La primera vez que entras en cualquier herramienta de IA (en *Analizar con IA* o en una de las cuatro tarjetas de IA de la *Autocodificación*), la app te recuerda abrir **⚙ Configurar Prompt** para revisar instrucciones, memos, memoria y la vista previa exacta del envío. En el panel **Material** de la derecha, elige documentos, códigos, categorías y si el texto que viene del **OCR** entra o queda fuera. Toda codificación aceptada a partir de sugerencias de IA entra en tu capa identificada como originada por IA. La respuesta de categoría aceptada también: en **Categorías** y en la **Reconciliación** aparece como **IA, aceptada por** y el nombre de quien la aceptó, hasta que alguien la cambie a mano. Las aceptadas antes de la versión 2.0 no llevan esta marca.

**Puedes salir de la pantalla a mitad del trabajo.** Con el proyecto abierto, la conversación, las sugerencias en revisión y lo que marcaste en **Material** quedan como estaban, y la respuesta que estaba en camino llega aunque haya otra pantalla abierta. **ver en el documento** abre el fragmento de una sugerencia; al volver, esta sigue el texto que hayas corregido y no pasa por encima de lo que codificaste o respondiste a mano. Nada de esto se guarda en el proyecto: cerrar la página, cambiar de proyecto o salir de la cuenta descarta lo que no se guardó ni se aplicó, y QualiLab pregunta antes.

#### Analizar con IA {#analisar-ia}

1. **Alcance y material:** elige **Documentos** (texto completo), **Fragmentos + Código** (citas con definiciones, autoría y referencia) o **Documentos + Fragmentos + Código**, y marca los elementos en el panel **Material** (con filtro por categoría cuando sea útil). Los códigos de censura quedan fuera y los fragmentos censurados salen como `[trecho censurado]`.
2. **Tarea:** escribe la pregunta arriba o elige un punto de partida en la **biblioteca de prompts** (y haz clic en **Guardar** para guardar los tuyos).
3. **⚙ Configurar Prompt:** elige la **postura** (*Estándar*, *Inductivo*, *Deductivo*, *Abductivo* o *Personalizado*), ajusta **Instrucciones propias para la IA** (compartidas con la Autocodificación), **Memos inyectados**, **Memoria del proyecto** y **Categorías de los documentos**. Lo que escribes en las instrucciones o en la postura personalizada ya va en el análisis que inicies; **Guardar** lo conserva en el proyecto, para los siguientes y para el equipo. Inspecciona la vista previa sección por sección, las alertas de corte y la estimación de costo (o usa **Copiar prompt**).
4. **Iniciar Análisis:** continúa la conversación con preguntas de seguimiento (el material inicial queda fijo). **Analizar de nuevo** inicia otra conversación con la selección actual; **Guardar Conversación (Memos)** guarda las respuestas y la configuración; **Sugerir memorias** propone frases cortas para que las apruebes antes de que entren en la **Memoria del proyecto**.

![Configurar Prompt con dos documentos elegidos: a la izquierda, la postura; a la derecha, la vista previa de lo que se enviará, con el texto ya censurado.](manual-img/41-analisar-ia.png)

#### Verificar las citas de la respuesta {#conferir-citacoes}

Un modelo de IA puede poner entre comillas una frase que nadie dijo. Por eso, debajo de cada respuesta de **Analizar con IA** y de **Explorar con IA**, la app verifica las citas: compara cada texto entre comillas, de 5 palabras o más, con el material que recibió la IA, y enumera las que no aparecen allí. Puede ser una reescritura, una traducción o una invención.

![Respuesta de Analizar con IA con tres citas; el cuadro de abajo avisa que una de ellas no aparece en el material que recibió la IA.](manual-img/41a-analisar-resposta.png)

- **Documento equivocado.** Cuando la respuesta dice de qué documento es la cita, la app también lo verifica y, si está en otro, dice en cuál. Vale para el nombre, un trozo de él (*Entrevista 3*), la posición en la lista (*el segundo documento*) o un atributo que solo un documento tiene (*la entrevista con la jueza*). El aviso dice cómo lo leyó.
- **En la Autocodificación,** la justificación de cada sugerencia pasa por la misma verificación, y la tarjeta solo recibe un aviso cuando algo no coincide. Las memorias que sugiere la IA también se verifican antes de que las apruebes.
- **En las conversaciones guardadas,** el resultado va junto al texto, en **Memos**. Las guardadas antes de esta versión se verifican contra el texto **actual** del proyecto: un documento editado después puede hacer que una cita correcta aparezca como ausente.

La verificación dice si la frase existe, no si sostiene el argumento. Eso solo lo responde la lectura del entorno.

#### Explorar con IA {#explorar-ia}

En **Analizar ▸ Explorar con IA**, haces una pregunta abierta y el propio modelo consulta el corpus usando **herramientas de solo lectura** (retrato del proyecto, documentos, búsquedas, códigos, fragmentos, memos y cruces).

![Explorar con IA con la pregunta, el registro de llamadas a herramientas y la respuesta.](manual-img/42-explorar-ia.png)

La pantalla se abre con **Instrucciones que recibe la IA**: el texto fijo, palabra por palabra, que va antes de tu pregunta. Justo debajo están las herramientas, como las lee la IA. Después de la primera pregunta, ambos siguen al inicio de la conversación, plegados. La IA responde en la lengua de la interfaz, a no ser que pidas otra, y las citas quedan en la lengua del material.

Cada consulta que hace la IA aparece como una tarjeta numerada (**Consulta 1**, **Consulta 2**…), que abres para ver qué pidió y qué recibió. Así se sabe cuánto del corpus leyó antes de responder. Garantías: ninguna herramienta altera el proyecto y toda la censura llega enmascarada en bloques `█` de la misma longitud. Exige un modelo compatible con herramientas, consume más tokens porque hace varias llamadas y no se guarda sola: **Guardar Conversación (Memos)** guarda las preguntas, las respuestas, las consultas hechas para cada respuesta y la verificación de las citas, en **Memos ▸ Conversaciones guardadas**.

#### Usar en mi asistente (Claude, Codex y otros) {#assistente}

Si ya tienes una suscripción a un asistente de IA (**Claude**, **Codex**, **Antigravity (Gemini)**, **Claude Code** o **Gemini CLI**) y prefieres analizar el proyecto allí (sin suscripción adicional y sin una clave de API pagada por uso), QualiLab prepara una copia reducida y enmascarada para que ese asistente la lea mediante el plugin oficial (MCP). Abre **Analizar ▸ Explorar con IA** y haz clic en **Usar en mi asistente** (disponible cuando la IA del proyecto está activada):

1. **Instala el plugin (solo la primera vez):** elige tu asistente en el selector y abre **Ver cómo instalar ↗** para seguir el paso a paso. Hay tres caminos principales, equivalentes entre sí: **Claude** (app), mediante la extensión `.mcpb`, instalada en **Configuración ▸ Aplicación de escritorio ▸ Extensiones ▸ Configuración avanzada ▸ Instalar extensión** (el doble clic en el archivo funciona en pocas computadoras); **ChatGPT** (app), mediante el marketplace del plugin (para Codex en la terminal, instala antes Node.js); y **Gemini**, en Google Antigravity, pidiéndole al agente que instale el plugin a partir de la dirección del repositorio. En ChatGPT, usa una conversación con ejecución local: las que se ejecutan en la nube de OpenAI no alcanzan tu carpeta, y el modo **Sol 6.2 Instantáneo** no llamó a las herramientas en las pruebas de QualiLab (prefiere un modo con razonamiento).
2. **Prepara y descarga la copia:** haz clic en **Revisar la copia** para inspeccionar el contenido, después en **Descargar copia para análisis** (`QualiLab-MCP.qualilab`) y guarda el archivo en la carpeta **Documentos/QualiLab**.

![Ventana Usar en mi asistente después de Revisar la copia, con el contenido a la vista y el botón Descargar copia para análisis.](manual-img/42a-assistente.png)
3. **Inicia la conversación:** haz clic en **Copiar prompt** y pégalo en el asistente para que localice el proyecto en la carpeta y empiece a responder sobre el corpus. Antes de analizar, suele confirmar la lengua de la conversación y avisar que puedes leer las instrucciones que recibió.

**Qué va (y qué queda fuera):** para reducir la exposición de datos, la copia enmascara los fragmentos censurados con `█`, sustituye los títulos por `D1, D2…` y los autores por `P1, P2…`, y omite los PDF originales, las categorías, las notas y el historial. Aun así, el resto del texto sigue completo y puede recibirlo el proveedor del asistente; mantén el proyecto original por separado.

**Traer las sugerencias de vuelta (opcional):** si le pides sugerencias de codificación al asistente, puede devolverlas en un paquete de propuestas (`propose_codings`). En la misma ventana de QualiLab, abre **Revisar propuestas de codificación**, pega el contenido o elige el archivo `.json`, haz clic en **Comprobar propuestas** y decide fragmento por fragmento (**Aceptar y codificar** o **Descartar**). Nada se graba sin tu confirmación, y cada fragmento aceptado queda registrado en el Historial como procedente de IA; si el proyecto cambió después de la exportación, descarga una copia nueva antes de aceptar propuestas.

---

### Informe y publicación {#relatorio}

El grupo **Publicar**, en el menú de la izquierda, tiene tres pantallas: **Piezas listas**, que todo proyecto ya tiene sin configurar nada; **Cuadro de evidencias**, para mostrar la evidencia de un argumento; e **Informe**, con las salidas de transparencia. El atajo **exportar ▾ ▸ Publicar · censura enmascarada** abre directamente una de las salidas del Informe.

**Si aparece un aviso de que hay citas que guardan un texto que ya no está en el documento.** Cada fragmento guarda una copia de su texto y su posición. Las dos dejan de coincidir cuando el documento cambia debajo de los resaltados, en general porque el OCR se ejecutó después de codificar. El aviso, en lo alto de estas pantallas, enumera las citas; en cada una, **abrir en Lectura** muestra el texto actual, para que vuelvas a codificar el fragmento correcto.

Hasta entonces, conviene saber qué publica cada salida: las piezas listas, el Cuadro de evidencias, el Informe Estándar, **Copiar como cita**, el CSV y el JSON llevan la **copia guardada**; el lector interactivo (ATI), el W3C y el QDPX, **lo que hay en esa posición hoy**, incluidas las marcas de censura. El aviso no sale en ninguna de ellas.

#### Qué salida elegir a la hora de escribir {#qual-saida}

| Necesito… | Uso |
|---|---|
| Una cita, ya con la fuente, para pegar en el texto | **Clic derecho en el resaltado ▸ Copiar como cita**, en la [Lectura](#leitura), o **Piezas listas ▸ Citas** |
| Un cuadro con las citas que sostienen un argumento | [**Cuadro de evidencias**](#quadro-evidencias) |
| Todas las citas, agrupadas por código, para releer o imprimir | [**Informe Estándar**](#saidas), con la sección **Fragmentos por código** |
| Todos los fragmentos en una hoja de cálculo, para filtrar en Excel o en R | [**exportar ▾ ▸ CSV (fragmentos codificados)**](#exportar): documento, código, fragmento, página, autor y capa (sin censura) |
| La tabla de participantes, el libro de códigos, la tabla de frecuencia o un borrador de métodos | [**Piezas listas**](#pecas-prontas) |
| Una figura | [**Gráficos**](#graficos) o el [**Lienzo de conexiones**](#quadro-conexoes), en SVG o PNG |
| Material suplementario, para que el lector revise el análisis | [**Informe Interactivo (ATI)**](#saidas) |
| Seguir el trabajo en otro programa | [**exportar ▾ ▸ QDPX**](#exportar) |

#### Piezas listas para tu texto {#pecas-prontas}

Son lo que casi toda investigación lleva a la tesis o al artículo, ya armado a partir del proyecto. Cada pieza tiene **Copiar para Word**, y las tablas salen también en **CSV**:

- **Tabla de participantes:** un documento por fila, con las categorías que elijas como columnas. Donde no hay respuesta consolidada y las personas respondieron distinto, las respuestas aparecen separadas por una barra: la tabla muestra la divergencia, no la resuelve.
- **Libro de códigos:** los códigos en el orden del esquema, con la definición tomada de la [definición](#verbete) de cada uno y el número de fragmentos; las familias en negrita. La opción **incluir un ejemplo de cada código** añade un fragmento de cada código.
- **Citas:** elige un código y copia cualquier fragmento suyo con **Copiar cita**, ya con la referencia de la fuente. En **Fuente en las citas:**, elige **nombre del documento**, **nombre y categorías** o **solo las categorías**; con esta última, el nombre del documento nunca aparece, y un documento sin respuesta en las categorías elegidas sale como *sin categoría*.
- **Frecuencia de los códigos:** fragmentos y documentos por código.
- **Gráficos:** **Abrir Gráficos** lleva a los [gráficos](#graficos), que se exportan en SVG o PNG.
- **Texto de métodos:** un borrador con el tamaño del corpus y del esquema, cuántas personas codificaron, la censura, la declaración sobre el uso de IA y, cuando corresponde, la del diseño del estudio, para que lo revises en Word.

El botón copia una tabla de verdad: Word la pega como tabla editable, con leyenda, un encabezado que se repite cuando la tabla cambia de página y filas que no se parten; junto va el mismo contenido en texto separado por tabulaciones, para los programas que no leen tablas. Numera la leyenda en el propio Word. Todas las piezas usan la misma regla: la referencia cuando existe y, si no, las codificaciones individuales; un fragmento marcado por más de una persona cuenta **una vez**, y una familia suma los fragmentos de sus subcódigos. Las columnas de la tabla y el formato de la referencia quedan guardados por proyecto, en este navegador.

> **Portapapeles.** Lo que copias va al portapapeles como cualquier Ctrl+C. Si tu sistema guarda un historial del portapapeles o lo sincroniza con otros dispositivos (en Windows, Win+V y la sincronización en la nube), el fragmento también va allí. Con material confidencial, revisa esa configuración.

![Piezas listas del Informe: tabla de participantes, libro de códigos, citas, frecuencia y texto de métodos, cada una con Copiar para Word.](manual-img/43a-relatorio-pecas.png)

#### Cuadro de evidencias {#quadro-evidencias}

Para mostrar la evidencia de un argumento, abre **Cuadro de evidencias** (en el menú, en **Publicar**, o en **Armar un cuadro**, justo debajo de las piezas). Son tres pasos: **Elige un código** (la lista trae cada código con su número de fragmentos), **Marca los fragmentos** que entran (la línea de cobertura dice cuántos marcaste, de cuántos existen y de cuántas fuentes) y **Copia para Word**.

El título es opcional: sin él, el cuadro se llama *Evidencias: nombre del código*. Por defecto el cuadro tiene dos columnas, **Fuente** y **Fragmento**. Si algún fragmento **contradice** el argumento, marca **contrario** en esa fila: el cuadro gana la columna **Papel**, con ● sustenta y ○ contrario. La nota del cuadro declara la cobertura (por ejemplo, *4 de 5 citados*), para que quien lee sepa de qué conjunto se eligieron los fragmentos. En **Más opciones**, incluye la nota analítica de cada fragmento (la de un fragmento con contenido censurado queda fuera, y la pantalla dice cuántas) y cambia el formato de la referencia. El cuadro usa la referencia cuando existe; un fragmento que solo existe en la codificación individual no aparece allí y, si la Reconciliación todavía no terminó, una franja dice cuántos grupos faltan. Además de copiarlo a Word, puedes descargarlo en **CSV**.

También puedes empezar por la [Lectura](#leitura): clic derecho en un resaltado ▸ **Usar en un cuadro** abre el cuadro en ese código, con el fragmento ya marcado. El cuadro en curso queda guardado mientras QualiLab está abierto.

![Cuadro de evidencias armado a partir de un código, con los fragmentos marcados y la vista previa de cómo saldrá.](manual-img/43b-relatorio-quadro.png)

#### Las tres salidas del Informe {#saidas}

En **Informe**, elige en **Opciones ▸ Tipo de salida**:

| Salida | Para quién | Qué entrega | Acción |
|---|---|---|---|
| **Informe Interactivo (ATI)** | Lectores, evaluadores y material suplementario | Página HTML única que se abre sin internet, con documentos resaltados, notas clicables y definiciones | **exportar HTML** |
| **Informe Estándar** | Sección de resultados y síntesis | Texto por secciones configurables (resumen, documentos, esquema, frecuencias, distribución, fragmentos); no incluye las notas de fragmento | **copiar texto** o **imprimir / PDF** |
| **Web Annotation (W3C)** | Repositorios abiertos e interoperabilidad | Archivo JSON-LD con cada fragmento como anotación (posición, cita y nota) | **exportar JSON** |

En el Informe Estándar, **Fragmentos por código** trae las citas de **todos** los códigos. Para llevar solo algunos, arma un [Cuadro de evidencias](#quadro-evidencias) de cada uno, o filtra el CSV de fragmentos.

![Vista previa del Informe Interactivo (ATI) con un documento resaltado y la sustitución por trecho censurado.](manual-img/43-relatorio-ati.png)

En [proyectos colectivos](#coletivos), **ATI** y **W3C** usan la **referencia** cuando existe (si todavía no hay ninguna referencia, usan las marcas individuales), mientras que el **Informe Estándar** sigue el selector **Ver** elegido. En proyectos grandes, haz clic en **Generar la vista previa** bajo demanda (exportar no depende de la vista previa). **Pantalla completa** muestra la salida ocupando la ventana; ciérrala, o pulsa **Esc**, para volver con la selección y la anotación abiertas conservadas. En el ATI y en el W3C, **Ocultar autoría** quita los nombres de quienes codificaron para una revisión a ciegas, pero no anonimiza el contenido del texto. En el ATI y en el W3C, la nota analítica de un fragmento que toca contenido censurado queda fuera, y el cuadro **Antes de publicar** indica cuántas notas salieron. Consulta el alcance exacto del enmascaramiento en [Qué enmascara la censura](#censura-saidas).

**Imprimir otra pantalla:** `Ctrl+P` imprime, entero, lo que está en la pantalla: el documento con sus resaltados, un gráfico, la lista de códigos. Es una copia de trabajo, en la que el fragmento censurado se puede leer (la propia hoja lo avisa); para mostrarla a otras personas, usa el **Informe**.

#### Declaraciones y "Antes de publicar" {#declaracoes}

En el panel **Opciones**, revisa el cuadro **Antes de publicar** (resumen de la máscara activa, límites de la censura, declaraciones y autoría) y elige las declaraciones:

- **Incluir información sobre el uso de IA:** separa la **disponibilidad** en el proyecto y los **registros de uso** (conversaciones, memorias, y las codificaciones y respuestas de categoría aceptadas de la IA), incluso los anteriores a una eventual desactivación. Si hay conversaciones guardadas con citas, dice también cuántas aparecieron en el material que recibió la IA y cuántas no aparecieron o estaban atribuidas al documento equivocado (ver [Analizar con IA](#analisar-ia)).
- **Incluir el historial del proceso:** resume la cantidad de operaciones registradas, la fecha inicial y los tipos de acción.
- **Diseño del estudio:** aparece automáticamente (sin opción de desactivarlo) en los proyectos colectivos en la nube que activaron *Categorías como metadato del diseño* bajo [codificación a ciegas](#convites).

![Panel Opciones del Informe con el cuadro Antes de publicar y las declaraciones de IA e historial.](manual-img/44-relatorio-declaracoes.png)

Antes de enviar un informe fuera del equipo, recorre la [lista de verificación "Antes de publicar"](#lista-conferencia) y prepara una [copia de publicación](#laboratorio-copia).

#### Cómo citar QualiLab {#citar}

Para citar el software en artículos e informes, anota la **versión** que aparece en la barra de estado y usa el DOI de concepto de QualiLab: `10.5281/zenodo.21935682`.

---

### Copias espejo, copia de seguridad e intercambio {#guardar-trocar}

#### Copias espejo (puntos de restauración) {#espelhos}

Una **copia espejo** graba un retrato del proyecto entero en un instante, guardado junto al proyecto para restaurarlo después. Abre la píldora del proyecto ▸ **Espejos**, escribe una etiqueta opcional y haz clic en **Hacer copia espejo ahora**.

![Panel Espejos con una copia espejo manual etiquetada y la opción de restaurar.](manual-img/45-espelhos.png)

- **Automáticas** (activadas por defecto): se disparan antes de eliminar un documento/código/categoría, fusionar, dividir, editar texto e importar en un proyecto que ya tiene contenido (como máximo una cada 10 minutos; se conservan las 5 más recientes) y, siempre, antes de vaciar el contenido o de convertir un proyecto en la nube a individual.
- **Restaurar:** sustituye el estado actual por el retrato elegido (también el tipo del proyecto, individual o colectivo), creando antes una copia espejo del estado que sale (así la propia restauración se puede deshacer). Mientras se ejecuta, las pantallas dan paso a un aviso, **importar** y **exportar** esperan, y todo vuelve con el proyecto restaurado. Si se detiene a la mitad (una caída de la red, por ejemplo), la app avisa de que el proyecto puede haber quedado incompleto: restaura la misma copia espejo otra vez, que sigue entera. En la nube, solo empieza después de enviar los cambios que todavía esperan a la red.
- **Límites:** las copias espejo no guardan los **PDF originales**, no revierten el **Registro de auditoría** y no cambian el equipo ni la decisión sobre la IA. Como viven en el mismo lugar que el proyecto, **no sustituyen una copia externa** en **exportar ▾ ▸ .qualilab**.
- **En la nube, con el servidor al día,** la copia espejo se arma en el propio servidor, sin descargar el proyecto a tu computadora: en un proyecto grande, la diferencia es de minutos. Si tarda, [actualiza el servidor](#servidor-dia).
- **En un proyecto en la nube:** la [distribución de documentos](#convites) sigue siendo la de ahora: cada documento vuelve a quien ya lo tenía, y la app cuenta las asignaciones que no volvieron (la de un documento que no está en la copia espejo, por ejemplo). Los fragmentos, los desacuerdos, las conexiones y los lienzos vuelven en la cuenta de quien los hizo; los de quien ya no está en el equipo, solo con el nombre. De las **respuestas de categorías** y de las **conversaciones y memorias de IA**, solo las de quien restaura vuelven a la cuenta de esa persona: nadie graba una respuesta en lugar de un colega, ni siquiera la administración. Las de los demás vuelven con el nombre de quien las dio y, al lado, **copia espejo restaurada por** y el nombre de quien restauró. Con la codificación a ciegas, la persona deja de ver las respuestas suyas que volvieron así (y, también con documentos distribuidos, las conversaciones y memorias); la administración las sigue viendo todas. Si vuelve a responder, la respuesta anterior queda al lado de la nueva, y las dos cuentan en la comparación entre codificadores.

#### Exportar para el trabajo, los datos y el esquema {#exportar}

El menú **exportar ▾** del encabezado agrupa los formatos por intención (recuerda que las exportaciones de trabajo y de datos salen **en claro**, sin enmascarar la censura):

- **Trabajo · sin pérdida:** **`.qualilab`** (copia completa del proyecto, incluidos los PDF y los registros; si un PDF original no se puede leer, la app lo dice) y **JSON** (para scripts).
- **Datos y esquema:** **CSV de fragmentos**, **CSV de atributos por documento** (vuelve mediante `importar ▸ actualizar categorías`), **QDPX** (REFI-QDA, con la opción de llevar solo la referencia, las marcas por persona o todo) y **QDC** (solo el libro de códigos, con la definición de cada código).
- **Publicar · censura enmascarada:** abre directamente las tres salidas del [Informe](#saidas).

#### Importar: qué hace cada entrada {#importar}

En el encabezado, el menú **importar ▾** trae dos familias de entrada:

| Entrada | Qué hace |
|---|---|
| **Documentos** | Lo mismo que [**subir ▾**](#enviar) en la Codificación |
| **Hoja de cálculo → documentos + categorías** | Cada fila se convierte en un documento ([respuestas de formulario](#importar-planilha)) |
| **Hoja de cálculo → actualizar categorías** | Llena atributos de documentos que ya existen ([paso a paso](#atributos-planilha)) |
| **Hoja de cálculo → codificar fragmentos** | Aplica códigos a fragmentos que ya están en una hoja de cálculo ([formatos](#trechos-planilha)) |
| **Carpeta de Zotero** | Cada referencia con PDF se convierte en un documento ([cómo exportar](#importar-zotero)) |
| **`.qualilab`** | **Agrega** el contenido de otro proyecto a este. Los documentos y los códigos entran como nuevos, aunque ya existan aquí: no sirve para [juntar las copias de un equipo](#equipe-arquivo). Para continuar un proyecto, usa **Abrir archivo existente** |
| **QDPX**, **`.sqlite3`** (Taguette), **`.qdc`** | Proyectos y libros de códigos [de otros programas](#importar-projeto) |

Las hojas de cálculo pueden ser `.xlsx` o `.csv`. Todas las ventanas muestran lo que va a entrar antes de guardar, y el **resumen de importación**, al final, enumera lo que entró, lo que se ignoró y lo que no se localizó: léelo siempre. En un proyecto que ya tiene contenido, la app guarda antes una [copia espejo](#espelhos).

#### Traer las respuestas de un formulario {#importar-planilha}

Sirve para Google Forms, Microsoft Forms y cualquier hoja de cálculo en la que **cada fila es una persona** (o un caso) y una de las columnas es un texto para codificar.

1. Descarga la hoja de cálculo del formulario. La primera fila tiene que ser el título de las columnas.
2. En **importar ▾ ▸ hoja de cálculo (→ documentos + categorías)**, elige el archivo.
3. Revisa el papel de cada columna. La app lo sugiere por el contenido, y cambias lo que quieras: una columna es el **Texto**; otra puede ser el **Nombre del documento**; las demás pasan a ser **Categoría**, **Memo del documento** o **(ignorar)**.
4. Haz clic en **Importar**.

![Ventana Importar hoja de cálculo con seis columnas de un formulario y el papel de cada una: fecha, nombre, número, lista, casilla de verificación y texto.](manual-img/12a-planilha.png)

Las preguntas de marcar varias se convierten en **Casilla de Verificación**, y la columna con el nombre de una categoría del proyecto responde esa categoría. ¿Llegaron más respuestas? Importa entera la hoja nueva: solo entran las filas nuevas.

> **¿Varias preguntas abiertas?** Solo una columna puede ser el **Texto**. Junta las respuestas en una sola columna, en Excel, antes de importar, o importa una vez por pregunta. Y usa un seudónimo como nombre del documento, nunca el nombre de la persona.

#### Llenar atributos desde una hoja de cálculo {#atributos-planilha}

Para datos de participantes que ya tienes en Excel (edad, cargo, ciudad) y documentos que ya están en el proyecto. El camino más seguro es partir de la hoja del propio QualiLab, que ya trae el nombre exacto de cada documento:

1. **exportar ▾ ▸ CSV (atributos por documento)**.
2. Ábrela en Excel (**Datos ▸ De texto/CSV**, si todo aparece en una sola columna), llena o agrega columnas, y **no cambies el nombre de los documentos**. Guarda en `.xlsx`.
3. **importar ▾ ▸ hoja de cálculo (→ actualizar categorías)**. Una columna nueva se convierte en categoría: elige **Crear categoría** y el tipo.
4. Lee **Lo que va a cambiar** y haz clic en **Aplicar**.

![Ventana Actualizar categorías desde la hoja de cálculo que crea la categoría Anos de profissão y enumera, documento por documento, el valor que se llenará.](manual-img/12b-atualizar-categorias.png)

Una celda en blanco no borra nada, a menos que marques **Una celda en blanco vacía la respuesta**. Un valor que no existe en una lista se agrega a sus opciones: revisa que no sea un error de tipeo. En un proyecto colectivo, **Guardar en** elige entre la referencia y tu respuesta.

#### Aplicar códigos desde una hoja de cálculo {#trechos-planilha}

**importar ▾ ▸ hoja de cálculo (→ codificar fragmentos)** localiza cada extracto en el documento del mismo nombre y aplica el código. Sirven dos formatos, y la app reconoce las columnas: **una fila por fragmento** (el documento, el fragmento y el nombre del código, como en el CSV de fragmentos que exporta) o **una columna por código**, con el extracto en la celda. El nombre del código puede ser la ruta (`Familia > Código`), y varios en la misma celda se separan con `;`. El código que no existe se crea. El extracto tiene que ser literal: un resumen no se encuentra, y la ventana dice cuáles quedaron fuera.

#### Traer una colección de Zotero {#importar-zotero}

En Zotero, haz clic derecho en la colección ▸ **Exportar colección**, formato **Zotero RDF**, con **Exportar archivos** marcado. En QualiLab, **importar ▾ ▸ carpeta de Zotero** y elige la carpeta entera. Cada referencia con PDF se convierte en un documento; tipo, año, autores y palabras clave pasan a ser categorías; la referencia, el resumen y las notas van al memo del documento.

#### Traer un proyecto de otro programa {#importar-projeto}

NVivo, ATLAS.ti, MAXQDA y QualCoder intercambian proyectos con el formato abierto **REFI-QDA** (`.qdpx`). En el programa de origen, busca la exportación de proyecto **REFI-QDA** (o *QDPX*); en QualiLab, **importar ▾ ▸ QDPX**, de preferencia en un proyecto vacío.

| Entra | Entra distinto | No entra |
|---|---|---|
| Textos y PDF, con el original | Los atributos de casos y documentos pasan a ser **categorías** | Audio, video e imágenes sueltas |
| Códigos, con la jerarquía y el color | Los grupos de documentos pasan a ser una categoría **Casilla de Verificación** | Grupos de códigos (aquí la familia viene de la jerarquía) |
| Fragmentos de texto codificados | Las notas libres van al memo del proyecto | Marcas hechas sobre una región de la página, sin texto |
| Memos y comentarios de documento, código y fragmento | | Citas sin ningún código, redes y gráficos |

**Revisa enseguida:** el resumen de importación; los tipos inferidos en **Esquema ▸ Categorías**; y dos o tres documentos en la **Lectura**, comparando los resaltados con los del programa de origen.

**De vuelta:** **exportar ▾ ▸ QDPX** lleva el proyecto a esos programas. La ventana dice lo que se pierde: las capas separadas, los desacuerdos, el historial y las conversaciones de IA solo viajan en el `.qualilab`. Los [lienzos de conexiones](#quadro-conexoes) salen, pero no vuelven. La marca de censura vuelve cuando el archivo se reimporta aquí.

**Taguette:** importa el `.sqlite3` del proyecto, con documentos, etiquetas y fragmentos. **`.qdc`** trae solo el libro de códigos.

---

### Proyectos colectivos y nube del grupo {#coletivos}

Si trabajas solo, puedes saltarte esta sección. Todo lo que involucra al equipo, la nube propia en Supabase, las capas separadas, los roles, la codificación a ciegas y la Reconciliación está reunido aquí. Si recibiste una invitación, ve directamente a [Para quien fue invitado](#entrar); si vas a montar el servidor y el proyecto, sigue por [Para quien coordina](#criar-nuvem).

> **Corpus colectivo de ejemplo (para probar sin crear una nube):** el corpus individual incluido en el botón de borrador de la app omite las capas de equipo para no confundir a quien trabaja solo. Para probar las capas separadas, la Reconciliación con divergencias pendientes y los dos PDF del estudio ficticio (Marina, Rafael y Júlia codificando; Beatriz coordinando), descarga [`QualiLab_synthetic_realistic_legal_ai_7.qualilab`](https://qualilab.app/examples/QualiLab_synthetic_realistic_legal_ai_7.qualilab) y ábrelo en **Abrir archivo existente** en Chrome o Edge.

#### Cómo funciona un proyecto colectivo: capas, `Ver:` y foco {#camadas-coletivo}

El **modo de almacenamiento** (archivo, borrador o nube) es independiente del **tipo de proyecto** (individual o colectivo). Un archivo `.qualilab` puede guardar un proyecto colectivo, como el corpus de arriba, y sirve para leer y reconciliar lo que vino de la nube. Pero las cuentas, los roles, la codificación a ciegas y la separación entre las personas solo existen en la **nube del grupo** ([lo que se puede hacer sin ella](#equipe-arquivo)).

En un **proyecto colectivo**, el trabajo se divide en dos **capas**:

- **Capa individual:** guarda las codificaciones y las respuestas de categorías de cada persona, sin sobrescribir el trabajo de nadie. En la nube, cada participante quita solo sus propias marcas.
- **Capa final (la referencia):** guarda lo que la coordinación consolidó en la Reconciliación (o envió directamente a la referencia con el botón **✓** del menú del resaltado). En un proyecto individual, toda marca va directamente a la referencia.

Tres controles adicionales aparecen en la interfaz en los proyectos colectivos:

- **Selector `Ver:`** (en la Codificación y en la Lectura): elige de quién son los resaltados que se muestran (todos los individuales, los tuyos, los de una colega o la referencia). Siempre codificas en tu propia capa, aunque estés viendo otra. Con la codificación a ciegas, el selector desaparece.
- **Botón `admin`** (en el encabezado, solo para la administración): haz clic, y pasa a ser **`● foco`**. Empiezas a codificar con la vista limpia de un miembro, sin cambiar tus permisos (la pantalla de Esquema queda oculta mientras tanto); otro clic vuelve.
- **Categorías, memos y Gráficos en equipo:** en la pestaña **Categorías**, cada persona responde en su propia capa, y las respuestas de los colegas y la referencia aparecen debajo del campo; en **Memos**, todos los textos se comparten con el equipo (incluso quien tiene el rol de solo lectura puede comentar) y, si un colega guarda el mismo memo mientras escribes, el campo avisa: **ver lo grabado** muestra su texto antes de que decidas; en **Gráficos**, la pestaña **Codificadores** cuenta siempre la capa individual ([qué mide](#graficos)), y **Código × Categoría** usa la referencia de la categoría o, en el documento que todavía no la tiene, las respuestas de cada persona.

#### Un equipo que no puede usar la nube {#equipe-arquivo}

Cuando el comité de ética o la institución prohíbe cualquier servidor, el equipo puede trabajar con un archivo `.qualilab`, con un límite que conviene conocer **antes** de diseñar el estudio: **en un archivo, QualiLab cuenta a todos como una sola persona.**

- El nombre de cada uno (ajústalo en **Mi cuenta** antes de empezar) queda grabado en cada marca, respuesta y nota. Pero la Reconciliación y el gráfico Codificadores no separan quién marcó, y la segunda persona que aplique el mismo código al mismo fragmento no agrega nada.
- **Dos copias no se juntan.** Importar el `.qualilab` de un colega agrega sus documentos y sus códigos como nuevos: te quedas con todo por duplicado.

**Lo que funciona:** un solo archivo, en una carpeta controlada por la institución, con **una persona por vez** (ciérralo antes de pasarlo). Dividan el corpus por documentos, conversen sobre los casos difíciles y registren las decisiones en los memos.

**Si el método exige codificación independiente,** para comparar personas, usa la [nube del grupo](#criar-nuvem). Conviene explicarle al comité qué es: un servidor creado en la cuenta del propio equipo, con los datos en São Paulo si el equipo quiere, al que el autor de QualiLab no llega. El panel **Dónde quedan los datos** trae ese texto listo.

#### Para quien fue invitado: entrar en la nube y en el proyecto {#entrar}

En **Con mi grupo ▸ Entrar**, elige una nube recordada o haz clic en **Otra nube…** y escribe el nombre corto que te pasó la coordinación. La primera vez que un nombre corto apunta a un servidor nuevo (o al abrir un enlace recibido del equipo), la app muestra la dirección para que la confirmes (**Verificar y conectar**) antes de pedir la contraseña: compruébala con quien envió la invitación.

Cada participante crea su propia cuenta (**¿Primera vez en esta nube? Crear cuenta**); la contraseña se puede cambiar después en **Mi cuenta**. Cuando la nube exige un código por correo en el registro o en **Olvidé mi contraseña**, escribe todos los dígitos del correo más reciente (el código vale una hora). Si el código no llega, consulta [Cuando alguien olvida la contraseña](#senha-esquecida). Después de entrar, **Mis proyectos** muestra tu lista y el botón **Entrar con código** para aceptar la invitación al proyecto. Dentro del proyecto, codificas y respondes categorías normalmente en tu propia capa.

#### Para quien coordina: crear la nube y el proyecto {#criar-nuvem}

Una persona (en general quien coordina) crea la nube una sola vez; los colegas solo entran. La nube es un proyecto gratuito de Supabase en la cuenta de esa persona: la base de datos pertenece al grupo y el material viaja directamente del navegador a ese servidor, sin pasar por el autor de QualiLab.

1. En la entrada, haz clic en **Con mi grupo ▸ Crear mi nube**. Elige un **Nombre corto de la nube** (de 3 a 40 letras sin tilde, números o guion; prefiere el nombre del grupo, no el de una persona) y la **Región**, que es donde se guardan los datos y no se puede cambiar después (**São Paulo** los mantiene en Brasil; también hay Virginia, Fráncfort, Singapur y Sídney). La app ya sugiere la más cercana, por la zona horaria de la computadora; si la investigación exige otra, cámbiala aquí.
2. Responde **¿Ya tienes cuenta en Supabase?**. Con **Sí, ya tengo**, vas directo al paso 3. Con **No, es la primera vez**, la guía muestra qué hacer en la otra pestaña: crear la cuenta (con un correo de verdad, porque Supabase bloquea las cuentas creadas con un correo temporal) y la organización, en el plan **Free**, que no pide tarjeta. Al llegar a *Create a new project*, detente y vuelve: quien crea el proyecto es QualiLab.
3. Haz clic en **Autorizar en supabase.com**, comprueba la organización y confirma **Authorize QualiLab**.
4. QualiLab crea la nube, monta la base de datos y configura el inicio de sesión (unos dos minutos). Deja la pestaña abierta hasta que termine.
5. En **La nube de tu grupo está lista**, revisa la región en la que quedaron los datos (si la pantalla avisa que no es la que pediste, y eso importa para tu investigación, no empieces a usarla: borra el proyecto en el panel de Supabase y crea otra). Guarda el **nombre corto** y el **enlace** (**Enviar a mi correo** abre un mensaje listo en tu programa de correo). Haz clic en **Descargar archivo con la dirección** para guardar también la **contraseña de emergencia de la base de datos**, que en la pantalla viene contraída y la app no almacena. Después, haz clic en **Entrar y crear mi cuenta**.

![Asistente Crear la nube de tu grupo con nombre corto, región y la opción de configuración manual.](manual-img/46a-nuvem-criar.png)

![Pantalla final de la creación de la nube, con el nombre corto, el enlace para compartir y la contraseña de emergencia contraída.](manual-img/46d-nuvem-pronta.png)

**¿Ya tienes un servidor o prefieres configurarlo a mano?** Elige **Ya tengo un servidor, o prefiero configurarlo a mano** para seguir cinco pasos (*Crear*, *Dirección y clave*, *Base de datos*, *Inicio de sesión* y *Verificar*). Indica solo la clave **pública** (`anon` o `publishable`), nunca la *service_role* ni la *secret*.

> La nube creada por el asistente no exige confirmación de correo en el registro (los filtros institucionales suelen invalidar los enlaces de confirmación). Nadie ve un proyecto sin el código de invitación, pero una invitación restringida por correo protege menos de lo que parece.

**Crear el proyecto en la nube:** en **Mis proyectos ▸ Crear proyecto**, define el nombre, **Proyecto Individual** o **Proyecto Colectivo**, los **Recursos de IA** y, si es colectivo, **Qué puede hacer cada rol** ([Roles y reglas de acceso](#papeis)). Haz clic en **Crear**. El tipo del proyecto se puede cambiar después en la píldora del proyecto ▸ **General**: pasar de individual a colectivo no pierde nada; pasar de **colectivo a individual** reúne las codificaciones en una sola persona y, de las categorías, deja solo la referencia (las respuestas sin divergencia pasan a ella; las demás se borran). La app guarda antes una [copia espejo](#espelhos), y restaurarla trae de vuelta también el tipo de proyecto.

![Formulario Crear proyecto con tipo individual o colectivo, recursos de IA y reglas de acceso.](manual-img/03-criar-projeto.png)

#### Roles, reglas de acceso y tipos de estudio {#papeis}

En la **nube del grupo**, el servidor impone los permisos directamente en la base de datos.

| Rol | Qué hace por defecto |
|---|---|
| **Administrador** | Todo; es siempre exclusivo de la administración gestionar el esquema de categorías, la Reconciliación y la referencia, las eliminaciones, la edición del texto base, la importación de codificaciones de otras personas, las fusiones/divisiones de códigos, los códigos de censura, la disponibilidad de la IA, la grabación de definiciones generadas por la IA, las invitaciones, la distribución, las reglas y las copias espejo |
| **Miembro** | Codifica en su propia capa, responde categorías, agrega documentos, crea y edita códigos (sin eliminarlos), edita definiciones, comenta y usa la IA |
| **Solo lectura** | Lee el proyecto y comenta mediante memos y notas de fragmento (ideal para directores de tesis y evaluadores); no codifica y no ve la Autocodificación, la IA ni *Usar en mi asistente* |

Al crear un proyecto colectivo en la nube, **Qué puede hacer cada rol** ajusta los permisos fila por fila y trae el bloque **Diseño del estudio** (**Codificación a ciegas**, **Distribución restrictiva** y **Categorías como metadato del diseño**). Desmarcar **Edita la definición de los códigos** bloquea las definiciones para los demás roles: solo la coordinación cambia las definiciones y la ventana del proyecto muestra **definición bloqueada**. Cuatro **Tipos de estudio** lo completan todo de una vez (y se pueden ajustar después):

| Tipo de estudio | Qué configura |
|---|---|
| **Equipo abierto** | Todos ven todo (estándar) |
| **Confiabilidad entre codificadores** | Activa la **Codificación a ciegas** hasta la Reconciliación |
| **Dividir el corpus** | Activa la **Distribución restrictiva** (cada persona ve solo los documentos asignados) |
| **Panel de jueces** | A ciegas + **Categorías como metadato del diseño** + instrumento congelado (los miembros no crean códigos, no editan definiciones ni suben documentos) |

![Bloque Qué puede hacer cada rol con los cuatro tipos de estudio y las reglas por rol y diseño.](manual-img/04-regras-de-acesso.png)

Para cambiarlo después, abre la píldora del proyecto ▸ **Equipo ▸ Distribución y confidencialidad ▸ Reglas de acceso…**. Cada casilla vale en cuanto se hace clic.

#### Invitaciones, distribución y codificación a ciegas {#convites}

En la píldora del proyecto ▸ **Equipo**:

- **Quién está en el proyecto** muestra los miembros; la administración cambia ahí el rol de cada uno.
- **Invitar** (administración): elige el **Rol**, opcionalmente un **Correo** (solo esa persona entra con la invitación), marca **Reutilizable** si es para varias personas y haz clic en **Generar invitación**. QualiLab no envía correos: tú mandas el enlace o el código. La invitación vale por 7 días para administrador y por 30 días para los demás roles, y la lista muestra hasta cuándo.
- **Código del proyecto** (10 caracteres, que solo ve la administración): uno solo para todos, da entrada como **miembro** en **Mis proyectos ▸ Entrar con código**. **Cambiar el código** (administración) crea otro en su lugar; quien ya está en el equipo no tiene que hacer nada.

![Panel Equipo, con la invitación por rol, la restricción opcional por correo y las opciones para compartir.](manual-img/05-convite.png)

QualiLab **no envía correos**: comparte con **Copiar enlace** (ya lleva la dirección de la nube del grupo), **Copiar código** o **Abrir correo**. El icono de la papelera revoca las invitaciones no usadas. En **Quién está en el proyecto**, cambia los roles o quita participantes (el proyecto nunca se queda sin administrador).

**Quién sale y quién vuelve.** Quien fue **quitado** solo vuelve con una invitación nueva: el código del proyecto y las invitaciones anteriores dejan de servir para esa cuenta. Quien conoce el código (porque entró con él, o fue administrador) podría volver con otra cuenta, y por eso la app ofrece cambiarlo justo después de quitar a la persona; revisa también si hay una invitación **Reutilizable** abierta en la lista. Quien **salió por su cuenta** vuelve con el código del proyecto, con el rol que tenía y como máximo como miembro. Cuando alguien deja de ser administrador, las invitaciones que esa persona creó dejan de valer.

En **Distribuir documentos…**, marca la cuadrícula documento × investigador (el sello **C** indica quién ya codificó; escribe parte del nombre para encontrar un documento) o usa la **rotación automática** (define cuántas personas por documento y sustituye el plan anterior). Sin **Distribución restrictiva** (en **Reglas de acceso**, en la misma ventana), la cuadrícula es solo un plan. Para comparar codificadores, asigna el mismo documento a dos o más personas y activa la **Codificación a ciegas** antes del primer resaltado. Mientras dura la codificación a ciegas, la referencia, el selector `Ver:`, la Reconciliación y *Usar en mi asistente* quedan ocultos para los miembros; si **Categorías como metadato del diseño** está activado, las categorías consolidadas siguen visibles y el Informe registra esa elección automáticamente.

![Ventana Distribución y confidencialidad, con la cuadrícula de documentos por investigador.](manual-img/13-distribuir.png)

#### Reconciliación por carpetas, De acuerdo y Discrepo {#reconciliacao}

Abre **Codificar ▸ Reconciliación** (solo existe en un proyecto colectivo y queda oculta para los miembros en la codificación a ciegas). Las marcas individuales nunca se borran; la coordinación construye la capa **final** (la referencia). Un **grupo** reúne marcas superpuestas del mismo código en el mismo documento, y la barra de arriba sigue el progreso.

![Entrada de la Reconciliación con la barra de progreso, cuatro carpetas por decisión y carpetas por documento.](manual-img/31-reconciliacao.png)

| Carpeta | Qué reúne | Gesto esperado |
|---|---|---|
| **Divergen** | Recortes diferentes, un código rival en el mismo fragmento, alguien leyó y no marcó, o hay un **Discrepo** | Leer, discutir, justificar y decidir |
| **Todos concuerdan** | El mismo recorte y el mismo código por todas las personas que leyeron el documento | Revisar y usar **Consolidar todo** en lote (solo existe aquí) |
| **Solo una persona marcó** | Una persona marcó y las demás que leyeron no marcaron | Decidir si el fragmento entra en la referencia |
| **En la referencia** | Grupos ya consolidados | Consultar o **quitar de la capa final** |

Debajo aparecen carpetas **por documento** (los más divergentes primero) y **por código**. Usa **Filtros** para recortar por codificador y categoría, **todas las carpetas** para volver a la entrada y **pendiente anterior / siguiente pendiente** para recorrer la carpeta actual.

En las tarjetas de **Divergen**, los nombres con punteado indican quién leyó el documento y no marcó ese código, la **regla de caracteres** muestra dónde empieza y termina cada recorte y una franja avisa cuando hay un **código rival** en el mismo lugar:

- **De acuerdo:** crea una marca tuya en el fragmento.
- **Discrepo:** registra que el código no se aplica allí, sin borrar la marca de nadie.
- **justificar:** graba el argumento en la sección **Justificaciones** de la tarjeta.
- **Consolidar en la final** (administración): lleva la decisión a la referencia (**quitar de la capa final** la deshace).
- **ver en el documento:** abre el fragmento en la Lectura, con lo que está alrededor. El botón **Atrás** del navegador te trae a la misma tarjeta.

![Tarjeta en Divergen con la regla de límites y los participantes que marcaron o no marcaron.](manual-img/32-divergem.png)

![Veredicto Discrepo con la justificación registrada en la tarjeta de divergencia.](manual-img/33-discordo.png)

**Pestaña Categorías:** arriba en la Reconciliación, lista cada categoría por la cantidad de divergencias. Haz clic para comparar las respuestas individuales (`✓` igual a la referencia, `✗` diferente, `·` sin referencia) y armar la referencia (coordinación): **consolidar**, al lado de una respuesta, lleva esa respuesta a ella; el campo **Referencia** acepta otra. **consolidar donde todos coinciden** lo hace de una vez para las respuestas que dos o más personas dieron iguales, en la categoría abierta o, en la entrada de la pestaña, en todo el proyecto. En **Tu respuesta**, cada persona cambia la suya. Una respuesta en blanco no cuenta como divergencia.

![Pestaña Categorías de la Reconciliación con la carpeta de Posição sobre o uso de IA abierta: las respuestas de cada persona y la referencia, documento a documento.](manual-img/34-categorias.png)

**Revisar en el contexto de la Lectura:** en **Lectura ▸ Documentos**, el clic derecho sobre el resaltado de un colega también ofrece **De acuerdo**, **Discrepo** y **justificar**, y **siguiente pendiente ↓** lleva al siguiente resaltado sin veredicto.

#### Cuando alguien olvida la contraseña {#senha-esquecida}

**Olvidé mi contraseña** envía un código por correo. Si la nube no tiene un servicio de correo propio (es el caso de las creadas por el asistente), Supabase solo entrega mensajes a quienes pertenecen a la cuenta que la creó, y el código no llega a los demás colegas. El botón **Send password recovery**, en el panel de Supabase, usa el mismo camino y tampoco lo resuelve. En ese caso, quien creó la nube define una contraseña provisional:

1. En el panel de Supabase, abre el proyecto de la nube y entra en **SQL Editor**.
2. Pega el comando de abajo, cambia la contraseña y el correo y haz clic en **Run**.

```sql
update auth.users
   set encrypted_password = extensions.crypt('clave-provisional', extensions.gen_salt('bf'))
 where email = lower('persona@ejemplo.com')
returning email;
```

3. Si el correo aparece en el resultado, la contraseña cambió. Si no aparece nada, no hay ninguna cuenta con ese correo.
4. Pasa la contraseña a la persona, que entra con ella y la cambia en **Mi cuenta**.

Para que los códigos lleguen a todos, configura un servicio de correo en Supabase, en **Authentication ▸ Emails ▸ SMTP Settings**.

#### Mantener el servidor al día, PDF en la nube y trabajo sin red {#servidor-dia}

Algunas versiones de QualiLab actualizan la estructura de la base de datos. Si el servidor está por detrás de la app, la barra de estado muestra **servidor desactualizado**. Quien administra la cuenta de Supabase hace clic en **Actualizar el servidor ▸ Actualizar desde supabase.com** para aplicar la actualización sin tocar los datos (se ejecuta entera o no se ejecuta). La alternativa manual (**Prefiero hacerlo a mano**) es ejecutar el `schema.sql` en el editor de SQL de Supabase, una operación segura de repetir. Conviene hacerlo pronto: sin eso, renombrar una opción de categoría y abrir el [Lienzo de conexiones](#quadro-conexoes) pueden no funcionar, y las [copias espejo](#espelhos) de proyectos grandes tardan más.

**Nube pausada.** En el plan gratuito, Supabase pausa la nube que pasa unos siete días casi sin uso. Los datos siguen guardados, pero nadie entra hasta que se reactive. QualiLab avisa que **la nube no responde y parece pausada**: quien la creó hace clic en **Reactivar la nube ▸ Reactivar por supabase.com**, autoriza y espera unos minutos; las demás personas del grupo solo tienen que avisar a quien la creó. A mano, el botón es **Resume project**, en el panel de Supabase. La nube se puede reactivar hasta un año después de la pausa; antes de una interrupción larga, descarga un `.qualilab`.

- **PDF originales en la nube:** al subir un PDF, QualiLab pregunta si el **archivo original** también se sube al servidor. Contiene el documento entero (que quien administra la base de datos y el equipo podrán abrir); si no lo subes, la vista **original** y el OCR no están disponibles en otro dispositivo.
- **Sincronización del esquema:** las marcas de fragmento y las respuestas de categoría aparecen en vivo para los colegas. Los documentos, códigos y categorías nuevos o modificados llegan en pocos segundos (o en cerca de un minuto, si alguien usa una versión anterior de la app), y un código recién creado llega junto con el primer fragmento marcado con él. Las conexiones y los lienzos exigen recargar la página (`F5`).
- **Trabajo sin red:** si internet se cae mientras usas la nube, la píldora del proyecto avisa de la desconexión y las acciones del día a día (codificaciones, categorías, veredictos y notas) entran en una cola local en este navegador; el aviso **N cambios esperando envío · intentar ahora** permite reenviar cuando vuelva la red. Los cambios estructurales (documentos, árbol de códigos, conexiones, lienzos, importaciones) exigen conexión y avisan en el momento si fallan; en el [Lienzo](#quadro-conexoes), lo que no se pudo guardar vuelve a como estaba. Para trabajar mucho tiempo sin red, exporta antes un `.qualilab`.

---

## Parte 2 — Aprovechar el potencial de QualiLab {#parte-2}

### Antes de empezar: ética, sensibilidad y diseño {#antes-de-comecar}

#### Clasifica el material antes de importarlo {#classificar}

| Nivel | Ejemplo | Nube del grupo | IA remota | Publicación |
|---|---|---|---|---|
| **Público o sintético** | Decisiones públicas, datos abiertos, estudio ficticio | Sí | Sí | Sí |
| **Sensible** | Entrevistas sin prohibición formal de salida | Sí, sabiendo quién administra el servidor (región São Paulo) | Con clave propia y censura revisada, o modelo local | Caso por caso, mediante la copia de publicación |
| **Vedado o confidencial** | Comité que prohíbe la salida, datos clínicos identificables, secreto judicial | **No** (usa solo un archivo `.qualilab` local) | **Desactivada**, u **Ollama local** con la app ejecutándose localmente | **No** |

Ante la duda, trátalo en el nivel más restrictivo. La nube del grupo protege el material frente a terceros y controla los roles, pero quien administra el servidor en Supabase alcanza la base de datos. El panel **Dónde quedan los datos**, en la píldora del proyecto, resume, en un lenguaje listo para el comité de ética, dónde está guardado el material y quién puede acceder a él.

#### Decide pronto lo que cuesta caro cambiar {#decisoes-caras}

Una investigación cualitativa rigurosa no es la que acumula más códigos, sino la que puede explicar cada decisión. Cuatro elecciones son baratas antes del primer documento y caras después:

- **Pregunta y criterio de refutación.** Formula una pregunta que diga qué quieres comprender, en qué situación y con qué fuentes. En lugar de *"¿cómo se usa la IA?"*, *"¿quién verifica las respuestas de la IA, en qué tareas y con qué consecuencias para el plazo?"* orienta búsquedas concretas y deja claro qué evidencia contradiría la hipótesis inicial.
- **Solo o en equipo, y para qué.** Si la comparación independiente entre personas forma parte del método (confiabilidad o panel de jueces), el proyecto nace colectivo, en la **nube del grupo** (en un archivo [no es posible](#equipe-arquivo)), y la **codificación a ciegas** se activa antes de las invitaciones. Lo que alguien ya vio no se puede dejar de ver.
- **Sensibilidad del material.** Define dónde vive el proyecto y si puede entrar la IA remota (tabla de arriba y [Anonimización y copia de publicación](#etica)).
- **Unidad de codificación.** Acuerda cuánto texto lleva un fragmento. Una regla práctica funciona mejor que un tamaño rígido: *la porción más pequeña que, leída sola, sostiene el código; incluye la frase anterior cuando dice quién habla o a qué se refiere el pronombre*.

#### El memo del proyecto como diario de método {#diario-metodo}

Empieza el estudio abriendo el **Memo del proyecto**: escribe la pregunta, los criterios de inclusión del corpus (qué entró y qué quedó fuera), la unidad de codificación y la posición del equipo. En cada giro, añade una línea fechada que diga qué cambió, por qué y qué documentos anteriores hay que revisar de nuevo.

En el estudio de ejemplo, el memo registra el giro del análisis: *"a hipótese inicial apostava em divisão etária. Dois casos negativos (ENT-05, 57 anos; ENT-06, 52 anos) e o debate no GF-01 deslocaram a explicação para a posição na hierarquia."* («la hipótesis inicial apostaba por una división por edad. Dos casos negativos (ENT-05, 57 años; ENT-06, 52 años) y el debate en el GF-01 desplazaron la explicación hacia la posición en la jerarquía»). Una nota escrita en el calor de la lectura vale más en la sección de métodos que una página reconstruida de memoria meses después.

> **Regla práctica:** toda lectura que cambió lo que piensas se convierte en una línea en un memo. Rigor no es congelar pronto; es hacer que cada revisión sea intencional y rastreable.

---

### El instrumento: categorías y un libro de códigos vivo {#livro-codigos}

#### Las categorías son el eje de la comparación {#categorias-comparacao}

Como las categorías viven en el mismo proyecto que los códigos, eliminas la hoja de cálculo paralela y alimentas directamente las carpetas de la Lectura, los filtros de la Reconciliación y el gráfico **Código × Categoría**. Aprovéchalo con disciplina:

- **Crea una categoría solo si vas a filtrar, comparar o contar por ella.** Cada columna extra es trabajo repetido en todos los documentos.
- **Elige el tipo pensando en el análisis futuro.** Número permite ordenar y exportar como número; Fecha acepta fechas parciales (`//2026`) sin inventar días; Texto Abierto sirve para leer, no para porcentajes.
- **Separa el hecho observable del juicio interpretativo.** *Tipo de fonte* («Tipo de fuente») es un metadato del diseño (recuerda que un grupo focal, una política escrita y una nota de campo tienen condiciones de producción distintas, aunque aparezcan juntas en la Lectura). En cambio, *Posição sobre o uso de IA* («Posición sobre el uso de IA») es un juicio: exige una instrucción de desempate y la reconciliación de la referencia como cualquier código.
- **La descripción es la instrucción.** En el estudio, *Posição sobre o uso de IA* termina así: *"julgue pelo que a pessoa faz ou autoriza, não apenas pelo tom emocional. Fontes institucionais e notas de campo recebem Não se aplica."* («juzga por lo que la persona hace o autoriza, no solo por el tono emocional. Las fuentes institucionales y las notas de campo reciben No se aplica»). Cambiar la descripción en medio de la ronda cambia la regla del trabajo; por eso QualiLab solo graba al hacer clic en **Guardar**. Registra cualquier revisión en el memo del proyecto y usa **Permitir "No informado"** para separar la ausencia de dato de una respuesta negativa.

#### Inductivo, deductivo y abductivo {#inducao-deducao}

La elección entre empezar marcando directamente en la pantalla de [Codificación](#codificar) o montar antes el [Esquema](#esquema) es una elección de método. Ten claro de dónde nace cada parte del esquema y déjalo explícito en el memo:

- **Deductivo:** monta familias, categorías y definiciones en **Esquema** antes de la lectura y bloquea las definiciones durante la ronda.
- **Inductivo:** lee de forma abierta creando códigos sobre la marcha (**+ Crear nuevo código**), incluso [con las palabras de quien habla](#marcar-casos), y después organízalos en el Árbol o en el Mapa.
- **Abductivo (mixto):** parte de pocos ejes teóricos, incorpora subcódigos empíricos y registra cada versión del libro.

En cualquier enfoque, evita un código por frase (una etiqueta que aparece una sola vez suele ser un detalle del caso, no un tema) y mantén el árbol poco profundo, en dos o tres niveles.

#### Una definición que decide los casos difíciles {#verbete-decide}

El libro de códigos es el conjunto de las definiciones, y es lo que hace que la décima entrevista se codifique con el mismo criterio que la primera. Una estructura de cuatro líneas resuelve la mayoría de las dudas:

> **Definición:** uso de IA no trabalho fora dos canais homologados ou ocultado de superiores. («uso de IA en el trabajo fuera de los canales homologados u ocultado a los superiores»)  
> **Incluye:** conta pessoal no celular, troca rápida de aba quando o sócio passa. («cuenta personal en el celular, cambio rápido de pestaña cuando pasa el socio»)  
> **Excluye:** teste aberto conduzido por quem tem autoridade de decisão (→ *Experimentação de quem autoriza*). («prueba abierta conducida por quien tiene autoridad de decisión»)  
> **Desempate:** se há ocultação diante da hierarquia, é *Uso na sombra*, independentemente do aparelho usado. («si hay ocultación ante la jerarquía, es *Uso na sombra*, «uso en la sombra», sea cual sea el aparato usado»)

La línea que más trabaja es **Excluye**, porque nombra el código vecino con el que la frontera suele difuminarse. Las familias también tienen definición, que sirve para orientar la elección entre los subcódigos hijos.

#### Piloto, ajuste, copia espejo y congelamiento {#piloto}

1. **Piloto (2 o 3 documentos contrastantes):** las mismas personas aplican las mismas definiciones y comparan en la Reconciliación.
2. **Lee lo que el piloto dice sobre el instrumento:** los recortes diferentes piden una regla de delimitación; los códigos que compiten en el mismo fragmento piden una cláusula de *Excluye*; un código sin uso o usado para todo pide fusionar o dividir.
3. **Ajusta, registra y haz una copia espejo:** corrige las definiciones, anota en el memo del proyecto la fecha, el motivo y qué documentos se revisarán, y guarda una **copia espejo etiquetada** (*Fin del piloto*).
4. **Congela para la ronda:** en la nube, desmarca **Edita la definición de los códigos** para los demás roles (**definición bloqueada**); en un archivo local, registra en el memo la fecha de congelamiento. Las ideas nuevas durante la ronda van a un memo aparte para entrar solo en la fase siguiente.

---

### De la codificación a la interpretación {#interpretacao}

#### La frecuencia señala dónde mirar, no prueba {#caso-negativo}

Un número en los Gráficos es el comienzo de una pregunta, no la conclusión. Doce codificaciones en una entrevista larga cuentan una historia distinta que doce repartidas entre diez participantes, y los recuentos varían según la capa elegida en **`Ver:`**. Practica el ciclo **contar → leer → contrastar → revisar**:

1. Observa el patrón en los **Gráficos** (fíjate en que la columna `(sin valor)` en **Código × Categoría** delata categorías que nadie respondió; haz clic en ella para ver los fragmentos).
2. **Haz clic en la barra o celda** para leer los fragmentos reales en **Lectura ▸ Fragmentos**.
3. **Busca el caso negativo:** busca dónde un código *debería* aparecer y no apareció (usa también la búsqueda en el proyecto y **`≈ términos parecidos`**). Explicar las excepciones (como ENT-05 y ENT-06 en el ejemplo) fortalece el argumento mucho más que acumular citas confirmatorias.

#### Reorganizar es formular un argumento {#reorganizar-argumentar}

[Fusionar](#juntar-codigos) afirma que dos códigos expresan el mismo fenómeno; [dividir](#dividir-codigo) afirma que el material sostiene una distinción analítica. Antes de cualquier cambio estructural, lee seguidos todos los fragmentos del código en **Lectura ▸ Fragmentos**, crea una copia espejo y actualiza la definición mientras el criterio está fresco. El subcódigo **(general)** conserva la clasificación pendiente en lugar de ocultar decisiones no tomadas.

#### Cadena de memos y conexiones teóricas {#memos-analiticos}

| Dónde escribir | Papel en el análisis |
|---|---|
| **Nota del fragmento** | Explica por qué *este* pasaje recibió *este* código (va al ATI y al W3C) |
| **Memo del documento** | Sintetiza el caso, sus condiciones de producción y con qué otros casos dialoga |
| **Definición** | Define las fronteras y las reglas de aplicación del código |
| **Memo del proyecto** | Registra la pregunta, el diseño, las revisiones del instrumento y las síntesis teóricas |
| **Conexión** | Afirma una relación teórica entre códigos o categorías (*es causa de*, *contradice*), anclada en evidencia |
| **Memoria del proyecto (IA)** | Hechos e hipótesis ya refutadas que la IA debe respetar en las próximas rondas |

En el estudio, el memo de la ENT-07 registra que *"considero que o uso em contas pessoais acabou"* («considero que el uso en cuentas personales se acabó») es desmentido por la ENT-02 y por el GF-01: una contradicción que solo aparece cuando los casos se leen en conjunto. Del mismo modo, comparar una **Conexión** (lo que argumentas) con la **Coocurrencia** (lo que de hecho se superpone en el texto) suele revelar lagunas o hallazgos. Para ver una hipótesis entera de una vez, arma un [Lienzo de conexiones](#quadro-conexoes) solo con sus códigos.

---

### Rigor en equipo: codificación a ciegas y reconciliación {#cegueira}

#### Independencia antes de la conversación {#por-que-cegar}

Quien vio las marcas de una colega antes de marcar no está siendo comparado: está siendo influido. La **codificación a ciegas** garantiza lecturas independientes en el origen, porque el servidor impide que los miembros vean el trabajo ajeno antes de la Reconciliación ([cómo configurarla en la Parte 1](#convites)). Elige el diseño coherente con tu objetivo: **Confiabilidad entre codificadores** (los mismos documentos para dos o más personas, a ciegas), **Dividir el corpus** (distribución sin superposición cuando el foco es la cobertura) o **Panel de jueces** (a ciegas con el instrumento congelado).

Si activas **Categorías como metadato del diseño**, evalúa antes si conocer el atributo consolidado del documento puede sesgar la lectura; cuando está activo con la codificación a ciegas, el Informe declara esta configuración sin opción de ocultarla.

#### La divergencia es un dato, no un error que borrar {#divergencia-dado}

Consolidar la **referencia** nunca borra las **capas individuales**. Conservas los dos registros: lo que cada persona vio de forma independiente *antes* de la conversación y lo que el equipo sostuvo *después* de deliberar. Antes de abrir la reconciliación, guarda una copia espejo del estado posterior a la lectura individual y recorre las carpetas con método:

1. **Divergen** primero y con calma: identifica si el desacuerdo vino de un límite de recorte, de la frontera entre códigos rivales, de la lectura del contexto o de una ambigüedad de la definición.
2. **Solo una persona marcó:** pregúntate si hubo una omisión de las demás o una percepción legítima de una lectora.
3. **Todos concuerdan** al final: revisa una muestra antes de usar **Consolidar todo** en lote (el lote solo existe aquí para no pasar por encima de los desacuerdos).
4. **En la referencia:** mantenlo como un registro auditable, reabriendo casos si cambia una regla.

**Justifica con la evidencia, no con la antigüedad.** Usa **justificar** en los casos difíciles citando la definición y el pasaje (en el estudio, Beatriz discrepó de *Uso na sombra* en la ENT-04: *"O trecho fala da falta de formação, não de uso escondido."*, «El fragmento habla de la falta de formación, no de un uso escondido»). Incluye a quienes codificaron en la deliberación y registra las divergencias mantenidas cuando no haya base para una síntesis única: la referencia debe reflejar una decisión explícita, no la marca de quien habla más alto.

#### Leer y reportar la concordancia con honestidad {#concordancia}

- **Declara la capa:** con `Ver:` en todas las capas, la frecuencia crece con el tamaño del equipo. Para los resultados del estudio, analiza la referencia; para estudiar la concordancia, analiza las capas individuales.
- **La codificación doble no es divergencia:** si todas las personas aplicaron dos códigos al mismo fragmento, los dos grupos quedan en *Todos concuerdan*.
- **El gráfico Codificadores no mide el acuerdo:** cuenta cuántas codificaciones hizo cada persona y cuántas personas usaron cada código. Si la revista pide kappa o alfa, parte del **CSV (fragmentos codificados)**, que trae el autor, la capa y la posición de cada fragmento, define la unidad y la regla de superposición y describe el cálculo.
- **La IA en la ronda individual cambia lo que se mide:** acuerda antes si las sugerencias de IA entran en las capas individuales durante una ronda de confiabilidad.

---

### Anonimización y copia de publicación {#etica}

#### La censura estructural protege fragmentos; la anonimización protege personas {#censura-limites}

La censura de QualiLab es estructural porque la marca acompaña al fragmento en toda salida hecha para terceros (informes, prompts de IA y *Usar en mi asistente*), mientras que los archivos de trabajo salen en claro para un intercambio sin pérdida ([matriz completa](#censura-saidas)). Pero QualiLab **no anonimiza por sí solo**. Piensa en cinco capas de protección:

| Capa | Qué revisar |
|---|---|
| **Recolección y consentimiento** | ¿El participante sabe dónde queda el dato, quién accede y si habrá IA o publicación? |
| **Almacenamiento** | ¿El archivo local, la nube del grupo, las carpetas sincronizadas, las copias espejo y las copias `.qualilab` respetan el protocolo de acceso y de eliminación? |
| **Cuerpo del texto** | ¿Los identificadores directos (nombres, contactos, lugares) se censuraron y se cerraron con **Repetir Codificación** (incluido el **Texto libre** para siglas y variantes)? |
| **Identificación indirecta** | ¿Una combinación de cargo poco común, fecha, tamaño de la organización y secuencia de eventos permite reconocer a alguien aun sin nombre propio? |
| **Metadatos y pantalla** | ¿Los títulos de los documentos, las categorías, los memos y las notas (que la censura **no** enmascara) están limpios? En reuniones, recuerda que los fragmentos censurados siguen legibles en el lector. |

Practica la **minimización** (lleva solo los atributos necesarios) y haz una **lectura adversarial** de la vista previa del informe, preguntándote si alguien de la propia comunidad estudiada podría reconocer a los participantes. Si un pasaje sigue siendo sensible aun enmascarado, omítelo de la versión pública y declara la restricción de acceso.

#### Laboratorio, copia de publicación y clave externa {#laboratorio-copia}

Mantén tres piezas físicamente separadas:

1. **El laboratorio (`.qualilab` completo):** donde el equipo trabaja con los datos tal como se recolectaron, guardado con acceso controlado durante el plazo del comité de ética (recuerda que las copias espejo y las copias de seguridad internas también entran en la política de retención y eliminación).
2. **La copia de publicación:** creada con **exportar ▾ ▸ .qualilab** e importada en un proyecto nuevo. En ella, cambia los títulos por etiquetas neutras (`ENT-01`), generaliza o suprime las categorías poco comunes, relee todos los memos y notas y cierra la censura en el cuerpo del texto. Genera el ATI, el W3C y el Informe Estándar solo a partir de esa copia.
3. **La clave de identificación** (`ENT-01 = nombre real`): mantenida **fuera** de QualiLab y fuera de los archivos de trabajo.

---

### Uso crítico y responsable de la IA {#ia-critica}

#### Decide antes, declara después {#decidir-declarar}

Hay dos razones legítimas para restringir la IA: el estudio que necesita **declarar** que no la utilizó y la coordinación que no quiere sugerencias de un modelo mezcladas con el juicio humano en una ronda de confiabilidad. **Desactivados** bloquea incluso a la coordinación para sostener la afirmación *"aquí nadie la usa, yo incluido"*. No es un bloqueo técnico contra copiar texto a mano: lo que la restricción impide es la automatización masiva, mientras que la declaración del Informe separa la **disponibilidad** del **uso registrado**.

#### Protocolo mínimo: la IA propone, tú decides {#ia-propoe}

Ninguna pantalla graba nada sola, pero el mayor riesgo es el **sesgo de automatización** (aprobar lotes por cansancio). Seis pasos preservan tu autoría:

1. **Autorización:** revisa el consentimiento, la sensibilidad y la ruta del proveedor antes de activar la IA.
2. **Finalidad:** define la tarea y trata la IA como una **segunda lectura**, nunca como la primera interpretación. *Sugerir Codificación* responde *"¿qué se me pasó?"*; *Organizar Códigos* ayuda a ver redundancias, pero no conoce las distinciones teóricas de tu argumento.
3. **Material y prompt:** trata **Configurar Prompt** como parte del método. Elige lo mínimo necesario, revisa la censura, el OCR, la postura, los memos y los cortes, y guarda el registro del recorte.
4. **Modelo y costo:** consulta la lista oficial, verifica la compatibilidad con herramientas cuando haga falta y registra el proveedor, el modelo y la fecha.
5. **Validación en la fuente:** toda salida es una hipótesis. Empieza por lo que la app ya muestra: la [verificación de las citas](#conferir-citacoes), debajo de la respuesta, y las tarjetas de consulta, en **Explorar con IA**, que dicen cuánto del corpus leyó de verdad el modelo. Después abre en **Lectura** cada cita que pienses usar y lee el entorno, con más cuidado en las que traen **≈ localización aproximada**. Una respuesta fluida no es una respuesta apoyada en el material.
6. **Registro:** guarda las conversaciones relevantes, aprueba memorias con criterio y describe en el texto exactamente en qué etapa entró la IA y cómo se verificó cada hallazgo (incluidos los usos mediante un asistente externo vía MCP, que no entran solos en la declaración interna de la app).

#### Memoria contra la repetición de errores y evaluación a ciegas como regla de medida {#ia-regua}

Usa la **Memoria del proyecto** para registrar las explicaciones que el material ya derribó. En el estudio, Beatriz registró: *"Idade não explica a adoção neste corpus: ENT-05 e ENT-06 são casos negativos. Não use faixa etária como explicação sem citar os dois."* («La edad no explica la adopción en este corpus: ENT-05 y ENT-06 son casos negativos. No uses el rango de edad como explicación sin citar los dos»). Así, las rondas siguientes dejan de insistir en una hipótesis ya refutada. Con la codificación a ciegas o la distribución, cada persona ve solo sus propias memorias y las de la referencia.

Dos recursos de la Autocodificación sirven para **poner a prueba la claridad de tu instrumento** como alguien de fuera de la sala:

- **Evaluación a ciegas (Sugerir Categorización):** responde sin ver la referencia, el Memo para la IA ni la memoria. Una divergencia alta no prueba un error de la IA ni un acierto humano: señala que la instrucción puede ser ambigua o que la referencia merece una revisión. No confundas la ausencia de respuesta con una divergencia conceptual.
- **Definir Categoría (entrenamiento + reservados):** hace explícita la regla que explicaría tus respuestas y la prueba en documentos reservados. Céntrate en los **Casos que la regla no explica**: un 100 % de acierto en el entrenamiento es señal de sobreajuste, y repetir ciclos sobre el mismo conjunto hace que la medida sea optimista (reserva casos vírgenes para una prueba limpia). Usa ambos como regla de medida del instrumento, nunca como referencia automática.

#### Elegir proveedor con honestidad {#provedor}

> **Regla de bolsillo:** si no pegarías este dato en un chat comercial (ChatGPT, Gemini o Claude), no lo envíes por API a la nube. La API cambia las cláusulas de la política, no el hecho de que el dato sale hacia un tercero.

Los niveles gratuitos suelen entrenar con el contenido; las API de pago suelen no entrenar, pero retienen los datos algunos días, y las políticas cambian: confía en la institución proveedora, no solo en la cláusula. **OpenRouter** facilita comparar modelos y precios, pero añade un intermediario a la ruta (un punto en contra con datos sensibles). El recurso **Usar en mi asistente** usa tu suscripción personal sobre una copia reducida y enmascarada (`QualiLab-MCP.qualilab`), sujeta a las políticas del asistente elegido. Para material **vedado**, usa solo **Ollama** ejecutándose en tu computadora con la app local, o mantén la IA **Desactivada** (*Repetir Codificación* y `≈ términos parecidos` siguen funcionando sin conexión).

---

### Transparencia analítica, ATI y verificación final {#transparencia}

#### Evidencia verificable junto a la interpretación {#evidencia}

La transparencia en la investigación cualitativa no es una promesa de replicación mecánica: es permitir que lectores y evaluadores examinen el paso de la fuente a la interpretación, dentro de los límites éticos del estudio. Es gradual y tuya: tú eliges qué abrir, para quién y cuándo.

Trabaja de atrás hacia adelante a partir de cada afirmación del artículo: localiza el pasaje que la sostiene, revisa la nota analítica, verifica la capa y busca el caso que la tensiona. El **Informe Interactivo (ATI)** (inspirado en la *Annotation for Transparent Inquiry*, del Qualitative Data Repository) entrega una página sin conexión con documentos enmascarados, resaltados clicables, notas de fragmento y definiciones, lista como anexo suplementario (Zenodo, OSF, repositorio institucional o GitHub Pages). El **W3C** entrega lo mismo en un estándar abierto de anotaciones. **Termina la Reconciliación antes de exportar:** el ATI y el W3C llevan la referencia, y los documentos todavía en revisión saldrían incompletos. En una evaluación doble ciego, marca **Ocultar autoría** (sabiendo que oculta a los codificadores, no a los participantes).

#### Cada número con su base {#numero-base}

Al llevar figuras `SVG` o `PNG` al manuscrito:

1. **Copia la línea de base en la leyenda:** número de documentos, codificaciones, capa y filtros aplicados.
2. **Declara la unidad:** codificación (aplicación por persona) o fragmento (trozo distinto de texto).
3. **Haz clic en la barra o celda antes de citar:** ningún número va al texto sin revisarlo en los fragmentos reales. Activa **Texturas en las barras** cuando la publicación pueda imprimirse en blanco y negro.

#### Combinar el registro, los memos y las copias espejo {#trilha}

El **Registro de auditoría** informa *qué* se hizo y *cuándo*; el **memo** explica *por qué*; la **copia espejo etiquetada** (y el `.qualilab` archivado) fija *qué estado* del proyecto generó el resultado. Vincula los tres por la fecha o por la ronda: una línea en el memo como *"Ronda 2: después de revisar la definición de Uso na sombra, reevaluamos ocho documentos y mantuvimos tres casos límite"* da sentido metodológico al lote listado en el registro. Para la sección de métodos, junta este trío con las **declaraciones del Informe** (IA, historial y diseño), el **CSV del registro**, la **versión** de QualiLab y el DOI del software.

#### Lista de verificación "Antes de publicar" {#lista-conferencia}

- [ ] El **Memo del proyecto** registra la pregunta, la muestra, la regla de delimitación y todas las revisiones del instrumento, con fecha.
- [ ] Cada código usado en el análisis tiene una **definición** con qué es, qué incluye, qué excluye y la regla de desempate.
- [ ] En equipo: hubo un piloto, el libro de códigos se congeló antes de la ronda y la **codificación a ciegas** estaba activada antes del primer resaltado.
- [ ] La carpeta **Divergen** está vacía, o lo que quedó en ella tiene una justificación registrada.
- [ ] Todo número de un gráfico tiene unidad (fragmento o codificación), capa y línea de base en la leyenda, y se revisó en los fragmentos.
- [ ] Los casos negativos se buscaron y se registraron en un memo.
- [ ] Toda afirmación que vino de la IA se verificó en la fuente; la configuración de IA del proyecto corresponde a lo que declaras.
- [ ] Las salidas públicas se generaron a partir de la **copia de publicación**; los títulos, las categorías, los memos y las notas se releyeron; la censura se cerró con **Repetir Codificación** (fragmentos y texto libre) y la búsqueda, y pasó por una lectura adversarial.
- [ ] El cuadro **Antes de publicar** se revisó y las declaraciones de IA, historial y diseño son coherentes con el texto de métodos.
- [ ] El `.qualilab` de laboratorio está en un archivo controlado, la clave etiqueta × persona está fuera de él, y la **versión** de QualiLab y el DOI están anotados para citar.

---

### Solución de problemas, atajos y glosario {#problemas}

#### Solución de problemas {#sintomas}

**Archivos, guardado y recuperación**

| Síntoma | Qué revisar y hacer |
|---|---|
| No veo **Nuevo archivo** ni la copia de seguridad en carpeta | Los recursos de archivo local exigen **Chrome** o **Edge**; en Firefox o Safari, usa el borrador o la nube |
| La app descargada (`index.html`) se abre en blanco | Ábrela en [qualilab.app](https://qualilab.app), instálala como app o sirve la carpeta (`python -m http.server 8000` y accede a `http://localhost:8000`) |
| El proyecto se abrió vacío | Revisa la dirección de la app, el navegador, la cuenta y la nube elegida; en archivo, vuelve a abrir el `.qualilab` correcto |
| Franja roja **"NO se guardaron"** | Descarga el `.qualilab` de inmediato con el botón de copia de seguridad; libera espacio en el navegador o migra a archivo o nube |
| El doble clic en el `.qualilab` abre otro programa | [Instala la aplicación](#onde-mora) y asocia la extensión `.qualilab` a **QualiLab QDA** en *Abrir con* |
| Importé el `.qualilab` de un colega y quedó todo por duplicado | La app agrega, no junta ([por qué](#equipe-arquivo)). Abre la píldora del proyecto ▸ **Espejos** y restaura la copia espejo guardada antes de la importación |
| Fusioné dos códigos por error | Restaura la copia espejo guardada antes, en la píldora del proyecto ▸ **Espejos**. La definición del código absorbido solo vuelve así |
| Eliminé un documento, código o categoría sin querer | `Ctrl+Z` solo deshace marcas de fragmento. Abre la píldora del proyecto ▸ **Espejos ▸ Restaurar** o importa una copia `.qualilab` externa (un PDF eliminado no vuelve con la copia espejo) |

**Documentos, pantallas e importación**

| Síntoma | Qué revisar y hacer |
|---|---|
| El PDF vino vacío, desordenado o con caracteres corruptos | Revisa la vista **original**, ejecuta **⋯ ▸ ◎ OCR** antes de codificar, usa **Codificar por área** o prefiere `.docx`/`.txt` |
| El `.xlsx` no carga o una categoría QDPX vino con el tipo equivocado | El `.xlsx` necesita internet en el primer uso (o guárdalo como `.csv`). Ajusta los tipos inferidos en **Esquema ▸ Categorías** |
| No puedo aplicar un código: no acepta el fragmento | Es una familia (cuadrado vacío). Ábrela y aplica uno de sus subcódigos, o crea uno |
| El número junto al código no coincide con el de los Gráficos | En la Codificación, el árbol cuenta solo el documento abierto; en el Esquema y en los Gráficos, todo el proyecto. Y la cuenta es de [codificaciones, no de fragmentos](#leitura) |
| La hoja de cálculo se abrió en Excel con todo en una sola columna | Usa **Datos ▸ De texto/CSV** para abrirla, o consulta [Llenar atributos desde una hoja de cálculo](#atributos-planilha) |
| Una pantalla o un panel desapareció | En una ventana estrecha, abre el cajón de la esquina superior izquierda; vuelve a abrir el panel con el botón de la barra. La Reconciliación solo existe en colectivo y fuera de la codificación a ciegas; el Esquema desaparece en **● foco**; la IA depende del proyecto y del rol |
| El Informe o una pantalla agregada tarda | Reduce los filtros o el recorte; en proyectos grandes, usa **Generar la vista previa** bajo demanda |

**IA, modelos y límites**

| Síntoma | Qué revisar y hacer |
|---|---|
| Sello de IA amarillo, o las pantallas de IA desaparecieron | Haz clic en el **sello de IA** del encabezado: la ventana muestra si la IA está activada en el proyecto y si falta la clave o el modelo |
| La IA omitió documentos o se detuvo a la mitad | Busca la franja de aviso de límite (≈400 mil caracteres/doc o ≈600 mil en total) y selecciona menos documentos |
| *Definir Categoría* o *Explorar con IA* falla en OpenRouter | Elige un modelo sin la marca **sin herramientas** y vuelve a consultar la lista oficial |

**Nube, equipo y sincronización**

| Síntoma | Qué revisar y hacer |
|---|---|
| Un colega no ve códigos o categorías nuevos | Llegan en pocos segundos, o en cerca de un minuto si alguien usa una versión anterior de la app. Las conexiones y los lienzos exigen recargar la página (`F5`) |
| Código de registro rechazado o "límite de correos" | Escribe todos los dígitos del correo más reciente (vale una hora), revisa el spam o prueba **Ya confirmé: quiero entrar**; si se alcanzó la cuota por hora del servidor, espera |
| **"servidor desactualizado"** | Quien administra la cuenta de Supabase abre **Actualizar el servidor ▸ Actualizar desde supabase.com** (no borra datos) |
| **"parece pausada"**, o nadie logra entrar después de días sin uso | Quien creó la nube hace clic en **Reactivar la nube** ([Nube pausada](#servidor-dia)); los datos siguen guardados |

Al informar de un error en [github.com/LuizPF42/QualiLab/issues](https://github.com/LuizPF42/QualiLab/issues), indica la **versión** de la barra de estado, el navegador, el modo de almacenamiento y los pasos para reproducirlo. Nunca adjuntes datos sensibles del corpus.

#### Mapa completo de atajos {#atalhos}

| Atajo | Qué hace |
|---|---|
| `Ctrl+K` (`⌘K`) | Abre los **comandos** (ir a una pantalla, a un documento, a los fragmentos de un código o a una acción, incluso descargar el `.qualilab`; lo que escribas también se puede buscar en el texto) |
| `?` | Muestra el mapa de atajos dentro de la app |
| **Clic derecho** sobre la selección / el resaltado | Aplica un código / abre el menú de la marca |
| `1` a `5` | Con texto seleccionado, aplica uno de los cinco códigos recientes |
| `/` | Lleva al filtro del árbol de códigos (`Enter` aplica o crea) |
| `↑` `↓` | Recorren árboles, listas y menús; `Enter` elige |
| `←` `→` | Cierran y abren una familia, en el árbol; pasan de una pantalla a otra, en el menú de la izquierda |
| `Enter` / `Shift+Enter` | Coincidencia siguiente / anterior, en **localizar** |
| `1` a `9` | En la pantalla [Dividir en subcódigos](#dividir-codigo), envían el fragmento enfocado a esa columna |
| `Ctrl+S` (`⌘S`) | Guarda todo lo que se escribió y aún no se guardó |
| `Ctrl+Z` (`⌘Z`) | Deshace la última marca aplicada o quitada en la sesión |
| `Delete` / `Backspace` | Quita el resaltado enfocado, con un aviso de **deshacer** |
| `Ctrl+P` | Imprime la pantalla abierta, entera |
| `Esc` | Cierra un menú, la búsqueda, la paleta, un panel abierto sobre la pantalla (ventana estrecha) o una ventana |

#### Glosario esencial {#glossario}

| Término | Sentido en QualiLab |
|---|---|
| **ATI** | Informe Interactivo inspirado en la *Annotation for Transparent Inquiry*, que une interpretación, notas y fuentes en una página sin conexión |
| **BYOK** | *Bring your own key*: cada investigador configura y paga su propia clave de IA en el navegador |
| **Capa** | En un proyecto colectivo, separa el trabajo **individual** de cada persona de la capa **final** (**referencia**) |
| **Categoría** | Atributo del documento entero (metadato o clasificación del caso); no agrupa códigos |
| **Copia espejo** | Punto de restauración del proyecto guardado junto a él (no incluye los PDF originales ni sustituye una copia de seguridad `.qualilab` externa) |
| **Familia** | Código con subcódigos; organiza el árbol y suma las marcas de sus hijos, sin recibir resaltados directamente |
| **Referencia** | Capa final consolidada por la coordinación en la Reconciliación |
| **Memo** | Texto analítico vinculado al proyecto, a un documento, a un código o a un fragmento |
| **OCR** | Reconocimiento óptico de caracteres en páginas escaneadas, ejecutado localmente en el navegador |
| **QDPX / QDC** | Formatos abiertos REFI-QDA para intercambiar proyectos (`.qdpx`) y libros de códigos (`.qdc`) |
| **Reconciliación** | Revisión por carpetas de las capas individuales para discutir las divergencias y montar la referencia |
| **Fragmento × codificación** | Trozo distinto de texto × aplicación individual de un código por persona y capa |
| **Definición** | Definición operativa de un código (qué es, qué incluye, qué excluye y desempate) |
| **W3C Web Annotation** | Estándar abierto JSON-LD usado para exportar fragmentos y notas de forma interoperable |
