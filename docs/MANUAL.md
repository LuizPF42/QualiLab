# Manual do QualiLab

O QualiLab é um laboratório de pesquisa qualitativa gratuito e de código aberto (licença MIT) que roda no navegador em [qualilab.app](https://qualilab.app), sem instalar nada. A **Parte 1** ensina a operar cada tela da ferramenta na ordem em que você usa o app; a **Parte 2** mostra como transformar esses recursos em análise qualitativa mais rigorosa, ética e transparente.

Não é preciso ler na ordem. Para resolver uma coisa agora, vá a [O que você quer fazer?](#tarefas). Se você já usa NVivo, ATLAS.ti ou MAXQDA, veja [como os nomes mudam](#de-outros-programas).

### Quer testar em 5 minutos? Clique aqui! {#cinco-minutos}

1. Abra [qualilab.app](https://qualilab.app), clique em **Só testar (rascunho)** e escolha **Continuar sem IA**.
2. Na tela vazia, clique em **experimentar com um corpus de exemplo**: entra o estudo fictício individual (*IA generativa na advocacia*), já com onze documentos, códigos e categorias.
3. Escolha um documento e faça os **dois gestos** da tela principal: **selecione** uma frase e aplique um código (botão direito ou barra flutuante); depois, abra a aba **Categorias** no painel direito e responda uma categoria do documento.
4. No menu à esquerda, abra **Leitura ▸ ✎ Trechos** e **Gráficos** para ver os trechos reunidos e as contagens.

O rascunho vive só no navegador e usa um corpus individual enxuto para você experimentar o essencial sem distrações. Para testar também trabalho em equipe, Reconciliação e PDFs originais, use o corpus coletivo apresentado em [Projetos coletivos e nuvem do grupo](#coletivos).

## Parte 1 — Apresentar a ferramenta {#parte-1}

### O que você quer fazer? {#tarefas}

Procure a tarefa; o link leva ao passo a passo.

| Momento da pesquisa | Tarefa |
|---|---|
| **Montar o corpus** | [Enviar entrevistas, PDFs e legendas](#enviar) · [Importar as respostas de um formulário](#importar-planilha) · [Preencher idade, cargo e outros atributos por planilha](#atributos-planilha) · [Trazer um projeto do NVivo, ATLAS.ti ou MAXQDA](#importar-projeto) · [Trazer artigos do Zotero](#importar-zotero) |
| **Codificar** | [Aplicar um código a um trecho](#marcar) · [Usar a fala da pessoa como código (*in vivo*)](#marcar-casos) · [Corrigir o começo ou o fim de um grifo](#marcar-casos) · [Codificar todas as ocorrências de uma palavra](#codificar-ocorrencias) · [Guardar as melhores citações](#marcar-casos) |
| **Arrumar os códigos** | [Renomear](#mover-codigos) · [Mover para uma família, ou tirar dela](#mover-codigos) · [Juntar dois códigos num só](#juntar-codigos) · [Dividir um código grande demais](#dividir-codigo) · [Escrever a definição](#verbete) |
| **Ler e comparar** | [Ler todos os trechos de um código](#leitura) · [Ler o que um grupo disse sobre um tema](#cruzar) · [Ver quais códigos aparecem juntos](#graficos) · [Desenhar uma hipótese](#quadro-conexoes) |
| **Escrever** | [Escolher a saída certa para o texto](#qual-saida) · [Montar um quadro de citações](#quadro-evidencias) · [Descrever o método](#pecas-prontas) |
| **Proteger e guardar** | [Esconder nomes](#censurar) · [Fazer backup](#salvar) · [Voltar atrás](#espelhos) |
| **Trabalhar em equipe** | [Convidar colegas](#convites) · [Comparar quem codificou](#reconciliacao) · [Equipe que não pode usar nuvem](#equipe-arquivo) |

---

### Começar, salvar e reconhecer a tela {#comecar}

#### Três palavras que evitam confusão {#palavras-base}

- **Documento:** uma fonte inteira, como uma entrevista, nota de campo, grupo focal ou norma.
- **Código:** um tema aplicado a um ou mais **trechos** do texto. Cada aplicação é uma **codificação** (ou grifo).
- **Categoria:** uma pergunta sobre o documento inteiro (por exemplo, tipo de fonte, organização ou ano). Equivale a atributo ou variável de documento em outros programas: enquanto o código marca passagens, a categoria descreve o caso inteiro.

Os exemplos deste manual acompanham o estudo fictício *IA generativa na advocacia* (onze documentos, de ENT-01 a ENT-08, GF-01, NC-01 e DOC-01), em versão individual já embutida no app para teste rápido e em versão coletiva completa na seção de [projetos coletivos](#coletivos).

#### Vem do NVivo, ATLAS.ti ou MAXQDA? {#de-outros-programas}

Quase tudo o que você já faz existe aqui, com outro nome:

| O que você procura | Onde está no QualiLab |
|---|---|
| Classificação de casos, atributos, variáveis de documento | [**Categorias**](#preencher-categorias), que você também preenche [por planilha](#atributos-planilha) |
| Grupos, pastas ou conjuntos de documentos | As mesmas **Categorias**: a [Leitura](#leitura) cria uma pasta para cada valor, e a lista de documentos agrupa por elas |
| Nós, códigos e grupos de códigos | [**Códigos** e **famílias**](#criar-codigos), numa árvore só. A família agrupa e não recebe trechos |
| Recuperar segmentos codificados | [**Leitura ▸ Trechos**](#leitura) |
| Consulta de codificação (um código, num grupo, junto de outro) | [**Leitura ▸ Trechos** com filtros](#cruzar) |
| Matriz de codificação, *crosstab* | [**Gráficos ▸ Código × Categoria** e **Co-ocorrência**](#graficos): cada célula abre os trechos |
| Busca lexical com autocodificação | [**Repetir Codificação ▸ Texto livre**](#codificar-ocorrencias), sem IA |
| Faixas de codificação na margem | Os nomes dos códigos ao lado do texto, em [**Leitura ▸ Documentos**](#leitura) |
| Redes, mapas conceituais | [**Quadro de conexões**](#quadro-conexoes), para uma hipótese; [**Mapa**](#mapa-conexoes), para arrumar o esquema |
| Memos ligados a tudo | [**Memos**](#memos) do projeto, do documento e do código, e a [nota do trecho](#nota-trecho) |
| Teste de concordância entre codificadores | [**Reconciliação**](#reconciliacao), trecho a trecho. O kappa se calcula fora, [a partir do CSV](#concordancia) |

Para trazer um projeto pronto, veja [Trazer um projeto de outro programa](#importar-projeto).

Três diferenças que costumam surpreender: o QualiLab **não codifica áudio, vídeo nem imagem solta** (traga a transcrição, a legenda ou o PDF); **não se arrasta a borda de um grifo** para corrigi-lo ([veja como fazer](#marcar-casos)); e um código que agrupa outros não recebe trechos próprios.

#### Onde o projeto mora {#onde-mora}

A tela de entrada pergunta **Com quem você vai trabalhar?** e oferece duas portas e um atalho.

![Tela de entrada com as opções Sozinho, neste computador, Com meu grupo e Só testar (rascunho).](manual-img/01-tela-de-entrada.png)

| Onde mora | Como começar | Quando usar | Atenção |
|---|---|---|---|
| **Arquivo `.qualilab`** no seu disco | **Sozinho, neste computador ▸ Novo arquivo** ou **Abrir arquivo existente** | Trabalho individual, material sensível ou vedado, uso sem internet | Só Chrome e Edge gravam direto no arquivo; o navegador pode pedir permissão de leitura e gravação |
| **Nuvem do grupo** (Supabase próprio da equipe) | **Com meu grupo ▸ Entrar** ou **Criar minha nuvem** | Equipe, vários computadores, papéis e codificação cega ([seção dedicada](#coletivos)) | Quem administra o servidor no Supabase alcança os dados armazenados ali |
| **Rascunho** no navegador | **Só testar (rascunho)** | Experimentar a ferramenta | Começa individual; o limite é o do navegador (~5 MB). Ao chegar nele, **Salvar como arquivo** leva o projeto adiante |

Ao escolher **Novo arquivo** ou **Só testar (rascunho)**, a janela pergunta apenas pelos **Recursos de IA**: o projeto nasce individual e com **Sem IA** marcado (ativar não envia nenhum dado, apenas habilita as telas de IA; veja [IA no projeto](#ia-projeto)). A antiga nuvem pública não existe mais: para trabalhar em grupo, use a [nuvem do seu grupo](#coletivos).

**Instalar como aplicativo (opcional).** No Windows, use o botão **Microsoft Store** da tela de entrada; nos outros sistemas, o ícone de instalar na barra de endereços do Chrome ou do Edge. O QualiLab ganha janela própria, abre sem internet depois do primeiro acesso, e o duplo clique num `.qualilab` passa a abri-lo.

#### Salvar, fazer backup e continuar depois {#salvar}

**O que salva sozinho.** O que você faz com **um clique** (aplicar um código, escolher uma opção, marcar uma caixa, concordar) é salvo na hora. O que você **digita** (memo, nota, resposta escrita, nome, instrução) espera o botão **Salvar**, logo abaixo do campo; `Ctrl+S` salva de uma vez tudo o que estiver pendente. Trocar de tela não perde o texto: ele espera onde você o deixou, e a barra de status diz quantos faltam salvar.

**Continuar depois.** Na próxima visita, **Continuar de onde parou ▸ Reabrir** retoma o projeto; o rascunho aparece na mesma lista (**Continuar**). Para abrir outro projeto, clique na **pílula do projeto** e em **Voltar à tela inicial**.

**Três proteções, para três perigos:**

| Contra o quê | O que usar |
|---|---|
| Um engano seu, de agora | `Ctrl+Z`, para códigos aplicados ou removidos; **desfazer** na [Trilha de auditoria](#trilha-auditoria), para o resto |
| Uma mudança grande que deu errado (mesclar, excluir, importar) | Um [espelho](#espelhos): o retrato do projeto, para voltar àquele ponto |
| Computador perdido, arquivo corrompido, navegador limpo | Uma cópia fora dele: **exportar ▾ ▸ .qualilab**, guardada em outro lugar. No rascunho em Chrome ou Edge, a pílula do projeto ▸ **Onde ficam os dados ▸ Backup automático em pasta ▸ Escolher pasta…** mantém um `backup-automatico.qualilab` sempre atualizado; se a permissão expirar, escolha a pasta de novo |

**Em dois computadores.** Num arquivo guardado no Google Drive ou no OneDrive, feche o projeto numa máquina, espere a sincronização terminar e só então abra na outra; nunca trabalhe nas duas ao mesmo tempo. Se o arquivo mudar por fora enquanto está aberto, o QualiLab não grava por cima: mostra a versão nova e avisa se a sua última alteração precisa ser refeita.

**O que sai do seu computador.** Num arquivo, nada do projeto. A única coisa enviada é uma contagem anônima, feita ao criar o arquivo, que a caixa **Contar a criação deste projeto** desliga.

#### Reconhecer a tela, a pílula do projeto e Minha conta {#a-tela}

![Tela de Codificação com menu lateral, cabeçalho, leitor central, minimapa, painel direito e barra de status.](manual-img/19-codificacao.png)

A interface mantém cinco áreas fixas:

- **Menu à esquerda**, em cinco grupos que espelham o fluxo da pesquisa: **Codificar** (*Codificação*, *Auto-codificação*), **Ler e organizar** (*Leitura*, *Memos*, *Esquema*), **Analisar** (*Gráficos*, *Analisar com IA*, *Explorar com IA*), **Publicar** (*Peças prontas*, *Quadro de evidências*, *Relatório*) e **Acompanhar** (*Trilha de auditoria*). Só aparece o que vale para o projeto (em [projetos coletivos](#coletivos), entram também *Reconciliação* e o controle de papéis); em janela estreita o menu vira gaveta.
- **Cabeçalho:** marca e alternância de tema (claro ou escuro), **pílula do projeto** (indica o modo: rascunho, arquivo, nuvem ou sem conexão), **selo IA**, a caixa **pesquisar em todos os documentos…** (na Codificação e na Leitura; nos Memos, **pesquisar em todos os memos…**), **exportar ▾**, **importar ▾** e **Minha conta** (suas iniciais).
- **Área central:** na Codificação, o leitor traz seletor de documento, navegação anterior/próximo, **enviar ▾**, busca, menu **⋯**, funil de código, opções **Aa** (fonte, largura e tema do leitor) e **minimapa** na borda direita marcando onde há grifos e resultados de busca.
- **Painel à direita:** muda conforme a tela. Abre e fecha pelo botão com o nome dele; a divisa se arrasta (duplo clique restaura a largura padrão).
- **Barra de status (rodapé):** mostra **salvo HH:MM** ou o estado da nuvem, os **textos não salvos** (clique para ver quais são e salvar ou descartar dali), avisos de falha, **nova versão disponível**, atalhos (`?`), link do manual e a **versão** do app.

Clique na **pílula do projeto** para abrir a janela de gestão: **Geral** (nome e tipo), **Equipe** (só na nuvem: quem está no projeto, convites e distribuição), **Onde ficam os dados** (quem os alcança, em texto pronto para comitê de ética, e como salvar em arquivo, enviar para a nuvem ou fazer backup), **Espelhos** e **Limpar ou excluir** (só para a administração).

Clique no **selo IA** para abrir a janela **Inteligência artificial**: em cima, se a IA está disponível neste projeto; embaixo, a **sua** chave e o seu modelo ([como configurar](#chave-modelos)).

Clique nas suas iniciais no canto superior direito para abrir **Minha conta** (funciona em todos os modos): ajuste seu **Nome** (é ele que fica gravado nas suas marcas, respostas e notas; confira antes de começar), o **Idioma** (*automático*, Português, English ou Español, também selecionável via `?lang=pt|en|es` sem alterar textos do projeto) e, na nuvem, a senha e a lista **Meus projetos**. Em computador compartilhado, use **Sair e remover a chave**.

Os quatro atalhos mais usados no dia a dia são `Ctrl+K` (**comandos**: ir a uma tela, a um documento, aos trechos de um código ou a uma ação), **botão direito** na seleção ou no grifo, `Ctrl+Z` (desfazer marca) e `?` (ver todos os atalhos no app; veja também o [mapa completo de atalhos](#atalhos)). O endereço do navegador acompanha a tela, a sub-aba e o documento aberto: copie o link para voltar ao mesmo ponto. **Cada tela volta como você a deixou** enquanto o projeto está aberto: filtros, pastas e famílias abertas, códigos marcados e o ponto da lista.

---

### Codificar e categorizar {#codificar}

A tela de **Codificação** é a bancada principal do QualiLab. Nela você coloca seus documentos e faz os **dois gestos** sobre cada um deles: **codificar trechos** (marcar passagens do texto com códigos) e **categorizar o documento** (responder atributos do caso inteiro na aba **Categorias** do painel direito). Os dois gestos podem ser feitos direto daqui, inclusive criando códigos na hora da leitura.

> **Já tem um livro de códigos ou categorias definidas?** Eles podem ser criados e organizados de antemão em **[Esquema](#esquema)** (próximo capítulo) antes de começar a marcar. Se prefere descobrir temas durante a leitura, siga direto nesta tela e organize tudo depois no Esquema.

#### Enviar ou colar documentos {#enviar}

Na barra do leitor da **Codificação**, clique em **enviar ▾** (ou arraste arquivos diretamente para a tela):

- **enviar arquivo(s)…** aceita `.txt`, `.md`, `.pdf`, `.docx` e legendas (`.srt`, `.vtt`), inclusive vários de uma vez.
- **colar texto…** pede título e conteúdo e adiciona o documento com **Adicionar**.

| Seu material | O que fazer |
|---|---|
| Entrevista ou grupo focal gravado | O QualiLab não transcreve nem codifica áudio e vídeo. Transcreva antes e envie o texto ou a legenda (`.srt`, `.vtt`) |
| Texto em `.docx` ou `.txt` | Envie direto: parágrafos e listas são preservados, e acentos de programas antigos do Windows e do Mac são reconhecidos |
| PDF com texto | Envie direto: o app reorganiza colunas, limpa cabeçalhos repetidos e guarda o original junto do documento |
| PDF escaneado, com aviso **`⚠︎ extração`** ou anotado à mão | Envie e resolva o [OCR ou a codificação por área](#pdf-ocr) **antes** de começar a marcar |
| Foto ou imagem solta | Junte num PDF e use a [codificação por área](#pdf-ocr) |
| Respostas de formulário, planilha, Zotero, projeto de outro programa | Entram por [**importar ▾**](#importar) |

O que não é texto fica de fora, assim como arquivos vazios e os que já estão no projeto com o mesmo nome e o mesmo texto; um aviso diz o nome de cada um.

> Dê títulos genéricos desde o início (*ENT-04 · Estagiária · Escritório B*). O título aparece em todas as saídas e a censura não o alcança. Para renomear um documento, use **⋯ ▸ editar título e texto** ou o lápis ao lado do nome, em **Memos**. Antes de importar dados reais, confira a sensibilidade do material em [Classifique o material antes de importá-lo](#classificar).

#### Marcar, trocar e desfazer códigos {#marcar}

1. **Selecione** a passagem no leitor. Surge a **barra flutuante** com os códigos recentes e **aplicar código ▾** (o botão direito abre o mesmo menu; com seleção ativa, clicar num código da árvore à direita também aplica).
2. No menu, **buscar código…** procura pelo nome ou caminho inteiro (*riscos* encontra **Riscos e barreiras ▸ Alucinação e erro factual**); `↑ ↓` e `Enter` aplicam.
3. Se o código ainda não existe, digite o nome dele na busca do menu e tecle `Enter` duas vezes; ou escolha **+ Criar novo código**, informe o nome e a posição e clique em **Criar e aplicar** (ou use **＋ código (topo)** e **＋ subcódigo** no painel direito).

![Menu de aplicar código aberto sobre uma frase selecionada, com a busca por sigilo e o código Confidencialidade e sigilo destacado.](manual-img/21-aplicar.png)

Um mesmo trecho pode receber vários códigos. Uma **linha sob o grifo** sinaliza duas ou mais marcas sobrepostas; no mesmo trecho, a cor é a do último código aplicado.

- **Botão direito sobre o grifo:** lista cada marca daquele lugar com **⇄** (trocar código preservando trecho e nota), **✎** (abrir nota; **✎●** quando já há nota) e **✕** (remover só aquela). Em projetos coletivos, a administração vê também **✓**, que leva a marca ao gabarito.
- **Clique no grifo + `Delete` / `Backspace`:** remove a marca focada com aviso de **desfazer**.
- **`Ctrl+Z` (`⌘Z`):** desfaz as aplicações e remoções de código da sessão, da mais recente para trás. As outras ações (respostas, notas, nomes) voltam pela [trilha de auditoria](#trilha-auditoria).

![Menu de contexto de um grifo exibindo as ações trocar código, nota e remover para cada marca.](manual-img/22-grifo-menu.png)

Os números ao lado dos códigos, na árvore da Codificação, contam só o documento aberto (é o que diz o aviso **neste doc.**). Os totais do projeto estão no Esquema e nos Gráficos.

#### Situações comuns ao marcar {#marcar-casos}

- **O grifo ficou curto ou longo demais.** Não dá para arrastar a borda. Selecione a passagem com os limites certos, aplique o mesmo código e remova o grifo antigo com o botão direito ▸ **✕**. Se ele tinha nota, copie o texto dela antes.
- **Dois códigos na mesma frase, ou um código só para uma palavra dentro de um trecho já marcado.** Selecione por cima do grifo, como se ele não estivesse ali. As marcas convivem, e o botão direito mostra cada uma separada.
- **Código *in vivo*: a fala da pessoa vira o nome do código.** Selecione a expressão, copie (`Ctrl+C`), abra o menu com o botão direito, cole na busca (`Ctrl+V`) e tecle `Enter` duas vezes: o código nasce com aquelas palavras, já aplicado. No estudo de exemplo, *Trabalho invisível de verificação* nasceu assim, de uma fala da ENT-02.
- **Guardar as citações mais fortes.** Crie um código para isso (no exemplo, *Citação emblemática*) e aplique-o por cima do código temático. Na hora de escrever, **Leitura ▸ Trechos** reúne todas; cruzadas com um tema, em **Co-ocorrência com**, sobram as melhores daquele tema.
- **Ler com menos grifos na tela.** Na Codificação, o [funil](#buscar) mostra só os códigos que você escolher. Para o texto limpo, abra o documento na [Leitura](#leitura) e desmarque **grifos**.
- **Mudei de ideia sobre o código, não sobre o trecho.** Botão direito ▸ **⇄** troca o código e mantém o trecho e a nota.

#### Preencher categorias do documento {#preencher-categorias}

Enquanto um código marca passagens, uma **categoria** responde uma pergunta sobre o documento inteiro (tipo de fonte, organização, data, posição geral) e alimenta filtros, pastas da Leitura e o cruzamento **Código × Categoria**.

Na tela de **Codificação**, abra a aba **Categorias** do painel direito e preencha os campos do documento aberto. No topo, **Atributos deste documento** explica o painel: vem aberto na primeira vez e, depois que você o recolhe, continua recolhido neste navegador. A barra logo abaixo indica quantas categorias você já respondeu, e **somente pendentes** esconde as preenchidas.

![Aba Categorias da ENT-04 com duas respostas dadas, a instrução de Posição na hierarquia aberta e, embaixo de cada campo, as respostas das colegas e o gabarito.](manual-img/10-categorias-ent04.png)

A definição de cada categoria (a instrução de preenchimento) vem recolhida, para a lista caber na tela: clique no nome, ao lado da seta, para lê-la, e de novo para recolhê-la. O campo da resposta fica sempre à vista. Escolher numa lista, marcar uma caixa ou clicar em **Sim** ou **Não** já salva; texto, número e data esperam **Salvar** (ou `Enter`). Uma categoria que você ainda não respondeu mostra **sem resposta** ao lado do nome. Em projetos coletivos, as respostas dos colegas e o **Gabarito** aparecem embaixo do campo, que continua vazio: ele guarda a **sua** resposta.

Para criar categorias, alterar valores ou escrever instruções, clique em **Gerenciar esquema de categorias** no fim da aba (ou abra [Esquema ▸ Categorias](#esquema-categorias)). Se os dados já estão no Excel, [importe-os](#atributos-planilha) em vez de digitar.

#### Nota do trecho {#nota-trecho}

Clique num grifo para abrir a nota dele na aba **Memos** do painel direito (em sobreposições, use o **✎** da marca desejada no menu do grifo). Escreva e clique em **Salvar**. A nota aparece ao passar o mouse, acompanha o trecho na Leitura e sai junto à citação no **ATI** e no **W3C**. Use a nota para explicar *esta* passagem; o memo do documento para o caso; o memo do projeto para o que vale para o estudo inteiro.

#### Buscar, termos parecidos e filtro {#buscar}

- **localizar**, na barra do leitor: procura no documento aberto, a partir de onde você está lendo (`Enter` / `Shift+Enter` avançam e recuam).
- **pesquisar em todos os documentos…**, no cabeçalho da Codificação e da Leitura: abre a busca no projeto, agrupando ocorrências com contexto por documento; clicar leva ao ponto exato, e a janela reabre na ocorrência em que você parou. Aceita maiúsculas, palavra inteira e expressão regular.
- **`≈ termos parecidos`**, ao lado dessa caixa (só o `≈` numa janela menor) e também dentro da busca no projeto: sugere palavras **do próprio corpus** com sentido próximo (por exemplo, buscar *medo* sugere *receio*, *susto*, *risco*, *pânico* e *preocupação*). Você clica nos termos que servirem e os trechos trazidos por eles aparecem marcados com `≈ termo` na lista. Roda 100% no navegador (baixa um modelo leve na primeira vez), sem enviar dados para fora.
- **Funil (filtro de código):** exibe só os grifos dos códigos selecionados; escolher uma família inclui os filhos. Se você aplicar um código fora do filtro ativo, a marca é salva normalmente, mas só aparece ao limpar ou ajustar o filtro.

A busca mostra onde a palavra está. Para **codificar** o que ela achou, veja a seguir.

![Pesquisar em todos os documentos com ≈ termos parecidos ativo para medo, sugestões receio e preocupação selecionadas e resultados marcados com ≈ receio.](manual-img/26-termos-parecidos.png)

#### Codificar todas as ocorrências de uma palavra {#codificar-ocorrencias}

É a busca lexical com autocodificação de outros programas: você dá as palavras, o app acha as ocorrências no corpus inteiro, e você aprova. Não usa IA e funciona sem internet, com a IA do projeto desligada.

1. Abra **Codificar ▸ Auto-codificação ▸ Repetir Codificação** e clique em **Texto livre**, no alto.
2. Escreva um termo por linha (*estagiário*, *estagiária*, *júnior*). Palavra inteira vem ligada; dá para diferenciar maiúsculas e usar expressões regulares, como `estagi.*`.
3. Em **Código a aplicar**, à direita, escolha o destino e clique em **Procurar ocorrências**.
4. Leia cada ocorrência no contexto, recuse as que não servem e clique em **Aplicar N codificação(ões)**.

Sem ligar **Texto livre**, a mesma tela parte dos códigos marcados à direita: procura, no resto do corpus, texto idêntico ao que você já codificou com eles. É assim que se [fecha a censura de um nome](#repetir-censura).

> A marca fica do tamanho do termo, não da frase em volta. Serve bem para nomes, siglas e expressões fixas. Para um tema, use as ocorrências como **pista de leitura**: abra cada uma, leia o entorno e marque a passagem que faz sentido.

#### Quando o documento é PDF difícil: vista original, OCR e área {#pdf-ocr}

Na maioria dos textos (`.txt`, `.md`, `.docx` e `.pdf` nativos), você envia e já começa a codificar. Quando um PDF veio escaneado, mal extraído ou contém anotações visuais, o leitor oferece quatro recursos sob medida (se quiser testá-los sem subir um PDF próprio, o [corpus coletivo de exemplo](#coletivos) traz dois PDFs prontos; sobre o envio de PDFs originais na nuvem do grupo, veja [Manter o servidor em dia](#servidor-dia)):

- **original / texto:** na barra do leitor, alterna entre a página real do PDF (com zoom e os grifos desenhados sobre ela) e o texto codificável, no mesmo ponto da leitura. Na página, você seleciona, codifica, clica nos grifos e usa **localizar** como no texto; `PageDown`, a barra de espaço e a roda do mouse descem e, no fim, viram a página, e **Páginas** abre as miniaturas e o sumário do PDF. Cabeçalho, rodapé e número de página repetidos aparecem na página e não estão no texto, e por isso não recebem código. Cada trecho preserva o número da página de origem (**p. N**).
- **Aviso `⚠︎ extração`:** sinaliza texto suspeito (documento vazio, quase sem espaços, caracteres corrompidos como `Ɵ` ou caracteres substituídos, ou OCR de baixa confiança). Passe o mouse para ler o motivo.
- **OCR no navegador:** abra **⋯ ▸ ◎ OCR: ler páginas escaneadas ou ilegíveis**. O reconhecimento roda localmente no seu computador, página a página, preservando páginas nativas legíveis (baixa o modelo só na primeira vez e precisa de rede nessa etapa). Depois dele, as palavras lidas podem ser selecionadas sobre a própria imagem da página. Rode o OCR **antes** de codificar: trocar o texto pode deslocar marcas, e o app avisa quantas seriam afetadas.
- **Codificar por área:** útil para anotações à margem, carimbos, quadros ou tabelas que não viraram texto corrido. Na vista **original**, clique em **Codificar por área**, arraste um retângulo sobre a região, corrija o texto reconhecido em **Revisar texto da área** e clique em **Aplicar e codificar** (`Ctrl+Enter`). O texto entra no documento vinculado à página e ao código; o retângulo permanece clicável na página.

![Nota de campo escaneada na vista original, com o aviso de extração na barra e Codificar por área ativo sobre uma anotação à margem.](manual-img/08-nc01-area.png)

#### Editar título, limpar texto e excluir documento {#editar}

Para correções pontuais no texto importado (erros de OCR, quebras ou rodapés residuais), abra **⋯ ▸ editar título e texto**. Ao clicar em **Salvar**, o QualiLab **reancora** automaticamente os grifos existentes, pergunta antes quando a borda de uma marca caiu dentro do que você reescreveu, ou quando o texto inteiro dela foi apagado (a marca sai com ele), e registra a edição na [Trilha de auditoria](#trilha-auditoria) (**Cancelar** descarta). Dá para abrir outro documento no meio da edição e voltar: o texto continua lá. Não use a edição de texto para anonimizar: isso é papel dos [códigos de censura](#censurar). **excluir documento** apaga o documento com suas marcas, respostas e notas. Antes de editar ou excluir material já codificado, crie um [espelho](#espelhos).

---

### Esquema: códigos, categorias e verbetes {#esquema}

Em **Ler e organizar ▸ Esquema**, você prepara e revisa o instrumento inteiro da pesquisa: a árvore de **Códigos** (com verbetes, cores, mapa e conexões) e o conjunto de **Categorias** dos documentos.

#### Criar códigos e famílias {#criar-codigos}

Em **Esquema ▸ Códigos**, organize a árvore inteira (o botão direito em qualquer nó abre **Editar código** e **Subcódigo aqui**). Você também pode criar códigos direto da aba **Codificar** (**＋ código (topo)** e **＋ subcódigo**) ou na hora de marcar um trecho (**+ Criar novo código**).

**A regra das famílias:** um código **agrupa** subcódigos ou **recebe trechos**, nunca as duas coisas ao mesmo tempo. Quem tem filhos é uma **família** (quadrado vazado, soma as codificações dos descendentes); quem não tem recebe grifos (quadrado cheio). Um código solto no topo está em **Hierarquia 0**.

![Árvore do esquema em Esquema ▸ Códigos mostrando famílias vazadas, códigos cheios e contagens.](manual-img/14-arvore.png)

Quando um código **que já tem trechos** ganha o primeiro subcódigo, a janela **"nome" vai virar família** pede que você indique quais trechos vão para o novo filho; os demais vão para **«nome» (geral)**, uma pendência visível para triagem posterior. Clique em **Converter** para confirmar.

#### Verbete do código {#verbete}

O **verbete** é o memo do código: definição, o que inclui, o que exclui e regra de desempate. Escreva em **Esquema ▸ Códigos**, em **Memos ▸ Códigos** ou, sem sair do texto, na aba **Memos** do painel direito (**Memo do código**). Na aba **Codificar**, clicar num código sem texto selecionado exibe o cartão do verbete abaixo da árvore para consulta rápida.

![Verbete do código Uso na sombra na tela Memos.](manual-img/16-verbete.png)

#### Criar e configurar categorias {#esquema-categorias}

Abra **Esquema ▸ Categorias** (ou **Gerenciar esquema de categorias** no fim da aba **Categorias** da Codificação). Cada cartão traz nome, tipo, valores, **Permitir "Não informado"** e, em listas, **Permitir "Outros"**; o punho **⠿** reordena os cartões. Arraste os valores de uma lista para mudar a ordem deles, que é a de todas as listas e gráficos (com o teclado, `←` e `→`); clique em **✎** (ou dê duplo clique no valor) para renomear uma opção levando junto todas as respostas já preenchidas com ela (na nuvem, exige o servidor atualizado). A **descrição / instrução** orienta o preenchimento e acompanha os envios à IA. Nome e descrição só valem ao clicar em **Salvar** (para evitar mudar a regra sem querer); tipo e valores valem na hora, e o app pergunta antes se algum documento já tem uma resposta que deixaria de caber (ela continua guardada, marcada como **fora da lista**). Excluir uma categoria apaga todas as respostas já preenchidas.

| Tipo | Como se preenche | Uso típico |
|---|---|---|
| **Texto Fechado** | Lista suspensa, um valor | Tipo de fonte, organização, cargo |
| **Múltipla Escolha** | Botões visíveis, um valor | Classificações curtas ou de julgamento |
| **Caixa de Seleção** | Botões, vários valores | Múltiplos atributos simultâneos |
| **Número** | Só número (aceita decimal como `12,5`) | Idade, porte, duração |
| **Data** | `DD / MM / AAAA`, partes opcionais (`//2026`), ou **Não informada** | Data da coleta ou norma (ativa o gráfico **Tempo**) |
| **Sim/Não** | Dois botões | Critério binário |
| **Texto Aberto** | Campo livre; não entra em cruzamentos | Síntese descritiva e observações |

![Esquema de categorias em cartões editáveis, com o tipo de campo, a instrução e as opções de cada uma.](manual-img/11-esquema-categorias.png)

#### Cores da árvore {#cores}

A cor vem da família de topo e clareia a cada nível da árvore. Em **Editar código**, ajuste **Cor da família**, **Saturação**, **cinza** (neutra, útil para um código como "desconsiderar": só a cor muda, os trechos continuam contando) ou **inédita** (uma cor longe das que as outras famílias usam); a mudança se propaga aos subcódigos. Na mesma janela de edição também fica a opção **⦸ Código de censura**, detalhada no capítulo seguinte ([Censurar o corpus](#censurar)).

#### Arrumar a árvore: qual gesto usar {#reorganizar}

Tudo acontece em **Esquema ▸ Códigos**. Clicar no nome de um código abre o painel **Detalhes** dele, à direita; as **caixas** à esquerda dos nomes servem para agir sobre vários de uma vez.

| Quero… | Faço |
|---|---|
| Mudar o nome | Clico no código, escrevo no campo do alto de **Detalhes** e clico em **Salvar** |
| Pôr um código dentro de uma família | **Detalhes ▸ Mover para família…** |
| Pôr vários de uma vez | Marco as caixas e uso **agrupar ou mesclar › ▸ Agrupar** |
| Tirar um código da família | **Detalhes ▸ Promover a Hierarquia 0**: ele volta ao primeiro nível |
| Mudar a ordem | Arrasto pelo punho **⠿** (só entre irmãos, dentro da mesma família) |
| Fazer de dois códigos um só | [Mesclar](#juntar-codigos) |
| Fazer de um código vários | [Dividir em subcódigos](#dividir-codigo) |
| Apagar | **✕**, na linha do código: apaga também os subcódigos e **todas as marcas** dele |

#### Renomear e mover códigos {#mover-codigos}

**Renomear** não mexe em nenhum trecho: todos passam a mostrar o nome novo. Dá para fazer também na Codificação, com o botão direito no código ▸ **Editar código**.

**Mover para família…** pergunta o **Código-pai**: uma família que já existe, qualquer outro código ou **＋ criar novo**. Trechos, notas e verbete vão junto. Se o destino já tinha trechos próprios, ele vira família, e o app avisa que esses trechos vão para um subcódigo **(geral)**, dentro dele.

![Painel Detalhes do código Citação emblemática com Mover para família aberto e a família Trabalho e hierarquia escolhida.](manual-img/14a-mover-familia.png)

**Tirar da família** é **Promover a Hierarquia 0** (o primeiro nível da árvore). Uma família que perde todos os subcódigos volta a ser um código comum, que pode receber trechos.

No [Mapa](#mapa-conexoes), o mesmo se faz com o botão direito na bolha ▸ **mover para dentro de outro…**.

#### Juntar dois códigos num só {#juntar-codigos}

Use quando dois códigos dizem a mesma coisa. Só a administração mescla, em projetos coletivos.

1. Leia os dois. O ícone de livro, no painel, abre os trechos de cada código; na volta, a seleção continua.
2. **Copie o verbete** do código que vai desaparecer, se ele disser algo que o outro não diz: o texto **não passa** para o código que fica.
3. Marque as duas caixas, clique em **agrupar ou mesclar ›** e escolha **Mesclar**.
4. Escolha o código que **fica** (vem marcado o mais usado) e clique em **Mesclar**.

![Painel Detalhes em Mesclar, com dois códigos marcados na árvore e a escolha de qual deles fica.](manual-img/17-mesclar.png)

Trechos, notas, subcódigos e conexões dos outros passam para ele, as caixas deles nos [quadros](#quadro-conexoes) também, e os outros são excluídos. Uma conexão que ficaria repetida, ou ligando o código a ele mesmo, sai, e o app diz quantas. Não dá para mesclar uma família dentro de um subcódigo dela.

#### Dividir um código em subcódigos {#dividir-codigo}

Use quando um código cresceu demais e reúne coisas diferentes. No exemplo, *Uso na sombra* mistura quem usa conta pessoal e quem esconde o uso da chefia.

1. Clique no código e em **⑃ Dividir em subcódigos**.
2. Dê nome a cada subcódigo novo. Cada um ganha uma coluna e um número.
3. Percorra os trechos com `↑ ↓` e tecle o número do destino. Um trecho pode ir para mais de um; **Mutuamente exclusivo** limita a um só, o que a comparação entre codificadores costuma exigir.
4. Clique em **Dividir código**. O que ficou sem destino vai para **(geral)**, dentro da família, e espera você decidir.

![Tela Dividir com os trechos de Uso na sombra em linhas, duas colunas de subcódigos novos e a barra que mostra quantos já têm destino.](manual-img/17a-dividir.png)

> Mesclar, dividir e excluir **não têm Ctrl+Z**. O app guarda um espelho antes (no máximo um a cada 10 minutos). Antes de uma arrumação grande, faça o seu: um [espelho manual](#espelhos), com nome.

#### Mapa de códigos e conexões {#mapa-conexoes}

No alto de **Esquema ▸ Códigos**, alterne entre **Árvore** e **Mapa**. No mapa, cada bolha representa um código (tamanho proporcional às codificações, cor da família) e sua posição fica salva. Arraste bolhas, use **ajustar** para enquadrar, **organizar** para recalcular o arranjo e **linhas** para mostrar a hierarquia. A roda do mouse controla o zoom (de longe aparecem só os nomes das famílias), o ícone **✥** (ou `Espaço` + arrastar) desloca o quadro, `Ctrl+clique` ou laço seleciona vários nós e o **botão direito** numa bolha permite mover, mesclar, criar subcódigo e excluir.

![Vista Mapa do esquema com Proibição informal selecionada e suas conexões no painel Detalhes.](manual-img/18-mapa-conexoes.png)

Uma **conexão** registra uma relação interpretativa entre dois códigos (ou entre código e categoria). No painel **Detalhes** de um código (ou cartão de categoria), abra **Conexões ▸ + conectar** e escolha a **Relação** (*está associado a*, *é parte de*, *é causa de*, *contradiz*, *é um(a)*, *é propriedade de*, ou crie uma com **nova relação…**), a **Seta** (com seta, sem seta ou nos dois lados) e o alvo; o **Comentário** e um trecho como **Evidência** são opcionais. A frase no alto da janela mostra a conexão inteira, com a seta desenhada, a partir do código ou categoria cujo painel está aberto; numa relação com seta, **inverter** troca os dois lados, e o app avisa quando a conexão no sentido contrário já existe. Na lista do painel, a conexão que chega aparece com o outro lado como sujeito (*Pressão do chefe é causa de este código*).

O lápis ao lado de uma conexão abre a mesma janela para **editar**: a relação, a seta, os lados, o comentário e a evidência. A seta é da relação, e não de uma conexão só: trocá-la muda todas as conexões que usam aquela relação, e a janela diz quantas são antes de você salvar. Em [projeto coletivo](#coletivos), só quem criou uma conexão, ou a administração, a edita ou exclui (a que veio de uma importação, ou de quem já saiu da equipe, não tem dono: só a administração a muda); e só a administração troca a seta de uma relação que já existe e abre **gerenciar relações…**, onde também renomeia as relações e exclui as que ninguém usa.

A conexão é uma afirmação sua com autoria, não uma contagem (para sobreposição no texto, use o gráfico de Co-ocorrência). Conexões viajam em `.qualilab` e `QDPX`. Para montar o desenho de uma hipótese, só com os códigos que importam a ela, use o [Quadro de conexões](#quadro-conexoes): o botão **desenhar com caixas e setas, no Quadro**, no mesmo painel, leva até ele.

---

### Censurar o corpus {#censurar}

#### Marcar códigos de censura e aplicar no texto {#codigo-censura}

Crie uma família de censura no **Esquema** (por exemplo, **Censura**, com **Pessoa**, **Organização** e **Lugar ou caso identificável**), abra **Editar código** e ative **⦸ Código de censura**.

A marca vale para a família inteira: qualquer subcódigo criado ou movido para dentro dela nasce censurado (o app avisa quantos trechos passam a ser mascarados). Retirar um código da família **não** desliga a censura; desmarcar exige ação explícita no próprio código. Se um arquivo importado ou antigo trouxer um subcódigo dentro de uma família de censura **sem** a marca, o QualiLab o trata como censura do mesmo jeito em tudo o que sai do app (relatórios, peças prontas, IA e assistentes). Códigos de censura ficam fora de conexões e da reorganização por IA.

Ao aplicar um código de censura a identificadores no texto, o trecho ganha **caixa hachurada** no leitor e continua legível para você trabalhar (tenha cuidado ao projetar ou compartilhar a tela).

![Trecho censurado com destaque hachurado no leitor, ainda legível durante o trabalho.](manual-img/27-censura.png)

#### Fechar todas as ocorrências de um nome {#repetir-censura}

A censura protege apenas o **trecho** marcado, não a palavra em todo o corpus. Para achar as outras ocorrências sem depender de IA, use **Codificar ▸ Auto-codificação ▸ Repetir Codificação**, em duas passadas:

1. **O que já foi marcado.** Marque o código de censura no painel à direita e clique em **Procurar ocorrências**: o app procura, em todos os documentos, os mesmos textos que você já censurou.
2. **As variantes.** Clique em **Texto livre**, escreva um termo por linha (*a Castilho*, *Dr. Sérgio*, siglas), escolha o código de censura em **Código a aplicar** e procure de novo ([passo a passo](#codificar-ocorrencias)).

Nas duas, revise cada ocorrência no contexto, recuse as inadequadas e clique em **Aplicar N codificação(ões)**. O app não identifica sinônimos nem pistas indiretas: a revisão humana continua indispensável.

![Repetir Codificação listando ocorrências idênticas de um nome ainda sem censura para aprovação item a item.](manual-img/28-repetir.png)

#### O que a censura mascara e o que não mascara {#censura-saidas}

| Onde aparece | Como sai o trecho censurado |
|---|---|
| Leitor (Codificação e Leitura) | Inteiro, em claro, com caixa hachurada |
| Prévias de cartões (`Leitura ▸ Documentos`) | Mascarado |
| Relatório Padrão, ATI e W3C | `[trecho censurado]`; códigos de censura somem |
| Peças prontas, Quadro de evidências e *Copiar como citação* | `[censurado]` no lugar da parte censurada; códigos de censura somem |
| Analisar com IA e Auto-codificação | `[trecho censurado]` (salvo inclusão explícita no Analisar) |
| Explorar com IA e *Usar no meu assistente* | Faixa `█` do mesmo tamanho; códigos de censura somem |
| Gráficos (*Ignorar censura*) | Fora das contagens e mascarado na Nuvem |
| **`exportar ▾`** (`.qualilab`, JSON, CSV, QDPX) | **Inteiro, em claro** (de propósito, para intercâmbio sem perda) |

Uma exceção protege o que a máscara esconde: a **nota analítica** de um trecho que encosta numa faixa censurada fica fora do ATI, do W3C, do Quadro de evidências e de tudo o que vai a um modelo de IA, porque ao lado do `[censurado]` ela poderia dizer o nome; a tela diz quantas notas saíram. Fora isso, a censura **não** alcança títulos de documentos, valores de categorias, memos nem as demais notas de trecho. Para transformar essa proteção técnica em anonimização segura para publicar, veja [Anonimização e cópia de publicação](#etica).

---

### Leitura, memos, gráficos e histórico {#ler-contar}

#### Leitura por documentos e por trechos {#leitura}

Em **Ler e organizar ▸ Leitura**, você lê o corpus sem risco de criar grifos por engano, de dois jeitos: um documento inteiro, com os códigos na margem, ou todos os trechos de um código, de todos os documentos. Em [projetos coletivos](#coletivos), o seletor **`Ver:`** no topo escolhe a camada exibida.

**▤ Documentos** abre em pastas: **Todos**, **Sem categoria** e uma pasta por categoria. Cada cartão mostra páginas, número de trechos e uma prévia já com a censura mascarada.

![Leitura ▸ Documentos organizada em pastas Todos, Sem categoria e pastas por categoria.](manual-img/36-leitura-documentos.png)

Dentro do documento, a margem à direita traz o **nome de cada código**, na altura do trecho e com um colchete na cor dele:

- **Clique no nome, ou no grifo,** para ler ali mesmo a nota analítica e ver quem marcou. Um ícone avisa quais códigos têm nota; clicar fora fecha. **abrir na Codificação →** leva ao trecho, para editar.
- **Sobre a folha,** **Pastas** volta às pastas e **Codificar** abre o documento na Codificação; as setas **‹ ›**, ao lado do título, passam ao anterior e ao próximo.
- **A caixa grifos** liga ou desliga as cores e os nomes: sem ela, sobra o texto limpo.
- **Botão direito num grifo:** **Copiar como citação** copia o trecho com a censura aplicada e a referência da fonte, pronto para colar no Word; **Usar num quadro** leva o trecho ao [Quadro de evidências](#quadro-evidencias), já marcado. Com texto selecionado, o botão direito continua sendo o menu do navegador, exceto em projeto coletivo, onde o mesmo menu traz **Concordo** e **Discordo**.

![Documento aberto na Leitura, com os nomes dos códigos na margem e a nota analítica de um trecho aberta ao lado dele.](manual-img/36a-leitura-margem.png)

Numa janela estreita não há margem, e o clique no grifo mostra o mesmo embaixo do texto.

**✎ Trechos** abre uma pasta por código de primeiro nível e lista todos os excertos de um código, agrupados por documento. Clicar no texto abre o documento no ponto exato. No canto de cada cartão, **anotar** abre a nota analítica e, onde já há nota, um ícone mostra o que foi escrito e por quem. Em projetos coletivos, o mesmo recorte marcado por várias pessoas aparece uma única vez, com um balão por autor e o selo **✓ gabarito**; a administração pode consolidar dali mesmo, em **Aceitar no gabarito →**.

![Leitura ▸ Trechos com Uso na sombra mostrando 13 trechos e 22 codificações, autores e notas.](manual-img/37-leitura-trechos.png)

> **Duas unidades:** um **trecho** é um pedaço distinto de texto; uma **codificação** é cada aplicação de um código. Em projetos coletivos, *13 trecho(s) · 22 codificações* significa 13 pedaços marcados 22 vezes no total entre as camadas. A árvore e os Gráficos contam **codificações**.

#### Ler o que um grupo disse sobre um tema {#cruzar}

É a consulta mais comum de uma análise comparada: *o que os sócios dizem sobre alucinação? E os estagiários?* Há dois caminhos, conforme o ponto de partida.

**Você já sabe o que procura.** Em **Leitura ▸ Trechos**, abra o código e restrinja:

- **Filtrar por categorias**, à direita, escolhe os documentos (*Posição na hierarquia: Sócio(a)*). Os filtros se somam.
- **Co-ocorrência com:** deixa só os trechos que se sobrepõem a outro código. O menu é o mesmo de aplicar, aceita uma família inteira, e **e também…** acrescenta um terceiro.

**Você quer ver onde está a diferença.** Em **Gráficos ▸ Código × Categoria**, escolha a categoria e leia a tabela inteira. **Clicar numa célula** abre em Trechos as passagens daquele código, naquele grupo.

![Gráfico Código × Categoria cruzando os códigos com a posição sobre o uso de IA; cada célula abre os trechos correspondentes.](manual-img/39-graficos-codigo-categoria.png)

Uma célula vazia também informa: pode ser silêncio do grupo, ou falta de codificar. Leia os documentos dele antes de concluir.

#### Memos {#memos}

**Ler e organizar ▸ Memos** reúne no índice lateral (com busca por título e conteúdo): **Memo do projeto**, **Documentos**, **Trechos anotados**, **Códigos** (verbetes) e, na parte de IA, **Conversas salvas**, **Memo para a IA**, **Prompts salvos** e **Memória do projeto**. Os trechos anotados vêm por documento, na ordem do texto, e **ver no documento** abre cada um na Leitura; o **Voltar** do navegador traz você à nota. O que você escreve num memo é gravado ao clicar em **Salvar** (ou `Ctrl+S`); até lá, dá para abrir outros memos e voltar. O **Memo do projeto** não vai automaticamente para a IA: apenas o **Memo para a IA** (e o que você marcar em **Configurar Prompt**) entra nos envios.

#### Trilha de auditoria {#trilha-auditoria}

**Acompanhar ▸ Trilha de auditoria**, a última entrada do menu, é o histórico do projeto, por dia, com hora e autor: as **operações** (importações, consolidações, mesclagens, divisões, edições de texto, lotes, espelhos, exportações e trocas de configuração) e **cada ação individual** (criar, renomear ou mover um código, criar ou alterar uma categoria, aplicar e remover um código, responder uma categoria, escrever uma nota).

![Tela Trilha de auditoria, com as barras por dia no alto, a linha do tempo no centro e os filtros à direita.](manual-img/40-trilha-de-auditoria.png)

- **Desfazer:** as suas dez últimas ações individuais têm o botão **desfazer**, no mesmo navegador e enquanto nada mudou por cima delas. Valem aplicar e remover código, resposta, nota, código ou categoria criados ou alterados e nome de documento. Mover um código, marcá-lo como censura e as operações não têm o botão. Desfazer vira mais uma linha da trilha.
- **Barras no alto:** quantas ações houve em cada dia (ou semana, mês, ano, conforme a duração do projeto). Clique numa barra para ver só aquele período; clique de novo para voltar.
- **Busca:** digite o nome de um código ou documento para ver tudo o que já aconteceu com ele.
- **Painel Filtros:** **Só operações** esconde as ações uma a uma; e há filtros por tipo, por pessoa e pelos documentos e códigos mais citados. Os filtros se somam, e **Limpar filtros** desfaz todos.
- **Linhas resumidas:** três ou mais ações iguais seguidas, da mesma pessoa no mesmo dia, viram uma linha que abre em **ver uma a uma**. O espelho automático aparece como a marca *espelho guardado antes* na operação que o motivou.
- **Exportar CSV:** leva a trilha inteira, mesmo com filtro ligado.

A trilha não guarda o texto de trechos, notas e respostas livres, nem o conteúdo apagado, e não registra leitura nem navegação. Para voltar uma operação, use os [espelhos](#espelhos). No Relatório, ela aparece como **histórico do processo**.

#### Gráficos que voltam ao texto {#graficos}

Em **Analisar ▸ Gráficos**, aparece uma figura por vez, com número, título e uma **linha de base** declarativa (*Base · documentos · codificações · camada · filtros*) pronta para copiar na legenda. **SVG** e **PNG** baixam a figura. Ao voltar aos Gráficos, eles reabrem no gráfico em que você estava, e o botão **Voltar** do navegador passa de um gráfico ao anterior.

| Aba | O que mostra | Detalhe importante |
|---|---|---|
| **Frequência** | Aplicações por código (`Top: 10 / 25 / 50 / Todos`) | Conta codificações |
| **Nuvem** | Palavras mais frequentes nos trechos codificados | Clique numa palavra para enviá-la a **⦸ Palavras ignoradas** (aceita curinga como `entrevistad*`) |
| **Co-ocorrência** | Matriz de pares de códigos sobrepostos | Eixos X e Y configuráveis |
| **Código × Categoria** | Distribuição dos códigos pelos valores de uma categoria | Sem gabarito, conta a resposta de cada pessoa. A coluna `(sem valor)` aponta documentos sem resposta |
| **Conexões** | As [conexões](#mapa-conexoes) do projeto. Abre no **[Quadro](#quadro-conexoes)**, que você monta; **Rede**, **Matriz** e **Tabela** mostram todas | Com mais de 24 conexões, a **Rede** abre na **vizinhança** do código com mais conexões (troque o centro na barra, ou peça **ver a rede inteira**); a **Matriz** vai até 15 nós; acima disso, use a **Tabela** ou filtre por tipo de relação |
| **Cobertura** | % de caracteres do corpus coberta por cada código | Sobreposição do mesmo código é contada uma única vez |
| **Tempo** | Codificações por ano | Aparece quando há uma categoria do tipo **Data** |
| **Codificadores** | **Produção:** quantas codificações cada pessoa fez. **Concordância:** quantas pessoas usaram cada código (em [projetos coletivos](#coletivos)) | Não é percentual de acordo nem kappa: dois codificadores podem usar o mesmo código em trechos diferentes. O acordo trecho a trecho está na [Reconciliação](#reconciliacao) |

![Matriz de co-ocorrência em Gráficos exibindo a linha de base logo abaixo do título.](manual-img/38-graficos-coocorrencia.png)

**Clicar numa barra ou célula abre os trechos correspondentes** em **Leitura ▸ Trechos**, preservando os mesmos filtros. Os gráficos saem como imagem; para ter os números numa planilha, use **exportar ▾ ▸ CSV (trechos codificados)**. No painel direito, **Filtrar por categorias** recorta documentos, **Ignorar censura** (ligado por padrão) exclui códigos de censura e mascara o texto na Nuvem, e **Texturas nas barras** melhora a leitura em impressão monocromática.

#### Quadro de conexões {#quadro-conexoes}

Em **Analisar ▸ Gráficos ▸ Conexões**, o **Quadro** é uma folha em branco para montar uma hipótese só com os códigos e as categorias que importam a ela. São três gestos:

1. **Trazer:** arraste um código ou uma categoria da lista à direita para a folha, ou clique no nome para pô-lo no meio. Se o projeto já tem conexões, o botão **trazer os N que já têm conexão** monta o primeiro desenho de uma vez.
2. **Ligar:** pare o mouse sobre uma caixa e puxe um dos pontos da borda dela até a outra (ou `Alt` + arrastar). Enquanto o quadro não tem nenhuma seta, os pontos ficam sempre à vista. A janela **Nova conexão** abre com os dois lados escolhidos: escolha a **Relação** e a **Seta**, e clique em **Conectar**.
3. **Arrumar:** arraste a caixa para movê-la e o fundo para andar; a roda do mouse dá zoom. O botão **organizar** aproxima o que está ligado; logo depois aparece **desfazer**, que volta ao arranjo anterior.

![Quadro com cinco códigos do estudo ligados por setas, o cartão de uma conexão aberto no canto e a lista de códigos à direita.](manual-img/38a-quadro-conexoes.png)

As setas são as [conexões](#mapa-conexoes) do projeto, não um desenho à parte: a que você cria aqui aparece no **Esquema**, na **Rede**, na **Matriz** e na **Tabela**, e uma criada no Esquema aparece aqui quando as duas pontas estão no quadro. Por isso são dois gestos diferentes: **tirar do quadro** (ou a tecla `Delete`, com a caixa selecionada) só tira a caixa deste desenho, e o código continua no projeto; **excluir conexão**, no cartão da seta (ou `Delete`, com a seta selecionada), apaga a conexão do projeto inteiro, e o app pergunta antes.

Clique numa caixa ou numa seta para abrir o cartão dela: o comentário e a evidência da conexão, os trechos do código e os vizinhos que ficaram fora do quadro (um clique traz cada um). Um duplo clique na seta, ou **editar** no cartão dela, abre a janela para trocar a relação, a seta ou os lados. Um projeto pode ter vários quadros, um por hipótese: **＋ novo quadro** cria outro, e o lápis ao lado do nome renomeia. Códigos de censura não entram. **SVG** e **PNG** baixam o quadro inteiro, inclusive o que está fora da tela.

Em [projetos coletivos](#coletivos), quem pode editar códigos arruma os quadros e liga as caixas; renomear ou excluir um quadro, e editar ou excluir uma conexão, cabe a quem os criou ou à administração. Numa nuvem de grupo criada antes da 2.0, o **Quadro** só funciona depois de **Atualizar o servidor**. Os quadros viajam no `.qualilab` e saem no `QDPX` (o QualiLab ainda não lê de volta os diagramas de um `QDPX`).

---

### Auto-codificação, IA e assistentes (opcional) {#ia}

Se você prefere trabalhar sem IA, pode pular este capítulo inteiro (o recurso **Repetir Codificação**, que não usa IA, está no [capítulo de censura](#repetir-censura)).

#### IA no projeto {#ia-projeto}

Clique no **selo IA** do cabeçalho: em **Neste projeto**, você define a disponibilidade da IA (em projeto coletivo, apenas a administração altera essa escolha):

| Escolha | Quem vê as telas de IA |
|---|---|
| **Ativados** | Todos (em equipe, exceto papel somente leitura) |
| **Só para administradores** | Apenas a coordenação (em projetos coletivos) |
| **Desativados** | Ninguém, administração inclusive |

Com a IA desativada, somem **Analisar com IA**, **Explorar com IA**, **Usar no meu assistente** e os quatro assistentes com IA da Auto-codificação. Permanecem a **Repetir Codificação** (local, sem IA) e as conversas e memórias já gravadas.

#### Chave, modelos oficiais, preços e OpenRouter {#chave-modelos}

Clique em **configurar chave**, no cabeçalho (ou no **selo IA**): é a parte **Sua chave e modelo** da janela. A chave serve a todos os seus projetos neste navegador.

![Janela Inteligência artificial, com o provedor escolhido, a chave preenchida e os modelos Econômico, Equilibrado e Mais capaz, com preço.](manual-img/48-minha-conta.png)

1. **Provedor:** escolha **Google Gemini**, **OpenAI**, **Anthropic**, **OpenRouter**, **Azure OpenAI**, **Personalizado** (API compatível com OpenAI) ou **Ollama (local)** (`http://localhost:11434/v1`, sem custo de API). Uma linha logo abaixo informa a rota da chamada.
2. **Chave e endereço:** cole sua chave de API (dispensada no Ollama). Azure, Personalizado e Ollama pedem também a **URL base**.
3. **Modelos e preços:** nas rotas hospedadas, clique em **Consultar modelos disponíveis e preço** para carregar a **lista oficial** acessível à sua chave junto aos **preços de referência do OpenRouter** (US$ por milhão de tokens, com data da consulta). Os três botões de escolha rápida passam a mostrar automaticamente as faixas **Econômico**, **Equilibrado** e **Mais capaz** entre os modelos mais recentes da sua chave, e o seletor traz *Sugeridos* e *Outros disponíveis*. Se preferir, digite qualquer ID manualmente.
4. **Salvar.** O botão **Remover a chave** a tira do navegador.

**Não há modelo padrão.** A lista vem sempre do próprio provedor, com a sua chave: sem um modelo escolhido, o QualiLab não envia nada. O selo **IA** do cabeçalho mostra o estado: **amarelo** enquanto faltar chave ou modelo, com o aviso **configurar chave** (ou **escolher modelo**) ao lado, e **verde** depois de configurado, com o modelo em uso ao lado (no OpenRouter, no Ollama e em servidor próprio, também o nome do serviço). Clicar no selo, nesse aviso ou no modelo abre esta janela.

**No OpenRouter:** clique em **Consultar lista e preços** para carregar sugestões ao digitar `empresa/modelo`, e use **Salvar como preferido** para fixar seus modelos frequentes no topo em **Preferidos** (com preço e indicação de suporte a ferramentas; **Remover dos preferidos** desfaz). Modelos marcados **sem ferramentas** funcionam em *Analisar com IA* e em *Sugerir Codificação / Categorização / Organizar Códigos*, mas falham em **Definir Categoria** e **Explorar com IA**.

> **Privacidade da chave e rota:** a chave fica **só neste navegador**, que fala direto com o provedor escolhido. Exceções: o **Ollama** processa na sua máquina (autorize o endereço do app na variável `OLLAMA_ORIGINS` dele e, se o navegador bloquear `localhost`, abra o app servido localmente); o **OpenRouter** atua como intermediário antes de quem executa o modelo; **Azure** e **Personalizado**, quando o servidor do modelo não aceita chamadas feitas direto do navegador, podem passar pela função `ai-ask` da nuvem conectada, que então vê o material; sem nuvem conectada, não há segunda tentativa.

**Custo estimado e limites:** cada tela exibe tokens e estimativa (**≈ R$**) antes do envio; sem preço consultado, aparece **Custo indisponível** e apenas os tokens. Em **Custo estimado (calculadora)**, ajuste o câmbio e tarifas manuais de Azure/Personalizado (valores são ordem de grandeza e podem não refletir cache ou cobrança final). Cada envio aceita cerca de **400 mil caracteres por documento** (≈133 páginas) e **600 mil no total** (≈200 páginas): acima disso, uma faixa de aviso informa exatamente o que foi cortado ou omitido. O **Explorar com IA** tem um limite próprio, de 250 mil caracteres por conversa, porque a IA lê aos poucos; o contador fica embaixo da tela.

#### Auto-codificação: visão geral e os cinco cartões {#auto-codificacao}

**Codificar ▸ Auto-codificação** abre numa visão geral com cinco cartões (com IA desativada, abre direto em **Repetir Codificação**). Em todos eles, nada é gravado sem você conferir e clicar em **Aplicar**. Use o botão de retorno no cabeçalho para voltar aos cartões ou alterne pelas abas no topo.

![Visão geral da Auto-codificação com o cartão local Repetir Codificação (inclui Texto livre) e os quatro assistentes com IA.](manual-img/47-hub-autocodificacao.png)

| Cartão | IA? | O que faz | Cuidado principal |
|---|---|---|---|
| **Repetir Codificação** | **Não (local)** | Procura, no corpus inteiro, textos idênticos aos já codificados ou palavras que você digita ([passo a passo](#codificar-ocorrencias)) | Funciona offline e sem chave; aplica como marca manual |
| **01 · Sugerir Codificação** | Sim | Propõe trechos para códigos existentes (não cria códigos) | Confira especialmente **≈ localização aproximada**; para mudar limites, recuse e marque à mão |
| **02 · Sugerir Categorização** | Sim | **Normal:** sugere campos vazios (filtro **sem valor**) ou divergentes. **Avaliação às cegas:** 1 chamada por documento sem mostrar gabarito, Memo para a IA nem Memória | No modo cego, o **Placar** separa *concorda / diverge / a IA não respondeu / sem gabarito* |
| **03 · Definir Categoria** | Sim (*tools*) | Com mínimo de 6 respostas humanas, separa **treino** e **guardados**, induz a definição operacional e testa o rascunho às cegas nos guardados | Leia **Casos que a regra não explica**, **Pontos em aberto** e **Casos sem evidência** |
| **04 · Organizar Códigos** | Sim | Analisa o esquema (com ou sem amostras de trechos) e propõe mesclar, agrupar, mover, renomear e promover | Códigos de censura ficam fora; faça um [espelho](#espelhos) antes de aplicar |

**Como usar cada um:**

- **Sugerir Codificação.** Marque documentos e códigos no painel **Material** e peça as sugestões. Leia cada uma com o motivo, abra **ver no documento** na dúvida e aceite ou recuse. Funciona melhor com poucos códigos por vez, e com [verbetes](#verbete) escritos: é por eles que o modelo decide.
- **Sugerir Categorização.** No modo normal, escolha categorias e documentos (o filtro **sem valor** pega só os vazios) e aprove valor por valor. **Avaliar às cegas** serve para outra coisa: testar se a instrução da categoria está clara. Onde a IA diverge de você, releia a instrução antes de culpar a IA ou a si mesmo; se ela estiver ambígua, reescreva-a e avalie de novo.
- **Definir Categoria.** Para quando você classifica bem, mas não sabe dizer a regra. Escolha uma categoria já respondida, clique em **Propor definição**, leia os **Casos que a regra não explica** (é onde mora o critério que você usa sem perceber), edite o texto, clique em **Testar a definição** nos documentos guardados e só então em **Aplicar à categoria**.
- **Organizar Códigos.** Peça a análise e trate cada proposta como uma pergunta: *estes dois são mesmo a mesma coisa?* Aplique uma por vez, começando pelas que não mexem em trechos (renomear, mover), e deixe as mesclagens para o fim, depois de ler os trechos dos dois códigos.

Na primeira vez que você entra em qualquer ferramenta de IA (no *Analisar com IA* ou num dos quatro cartões de IA da *Auto-codificação*), o app lembra de abrir **⚙ Configurar Prompt** para conferir instruções, memos, memória e a prévia exata do envio. No painel **Material** à direita, escolha documentos, códigos, categorias e se o texto vindo de **OCR** entra ou fica de fora. Toda codificação aceita a partir de sugestões de IA entra na sua camada identificada como originada por IA. A resposta de categoria aceita também: em **Categorias** e na **Reconciliação** ela aparece como **IA, aceita por** e o nome de quem a aceitou, até alguém mudá-la à mão. As aceitas antes da versão 2.0 não trazem essa marca.

**Você pode sair da tela no meio do trabalho.** Com o projeto aberto, a conversa, as sugestões em revisão e o que você marcou no **Material** ficam como estavam, e a resposta que estava a caminho chega mesmo com outra tela aberta. **ver no documento** abre o trecho de uma sugestão; na volta, ela acompanha o texto que você tiver corrigido e não passa por cima do que você codificou ou respondeu à mão. Nada disso é guardado no projeto: fechar a página, trocar de projeto ou sair da conta descarta o que não foi salvo nem aplicado, e o QualiLab pergunta antes.

#### Analisar com IA {#analisar-ia}

1. **Escopo e material:** escolha **Documentos** (texto integral), **Trechos + Código** (citações com verbetes, autoria e gabarito) ou **Documentos + Trechos + Código**, e marque os itens no painel **Material** (com filtro por categoria quando útil). Códigos de censura ficam fora e trechos censurados saem como `[trecho censurado]`.
2. **Tarefa:** escreva a pergunta no topo ou escolha um ponto de partida na **biblioteca de prompts** (e clique em **Salvar** para guardar os seus).
3. **⚙ Configurar Prompt:** escolha a **postura** (*Padrão*, *Indutivo*, *Dedutivo*, *Abdutivo* ou *Personalizado*), ajuste **Instruções próprias à IA** (compartilhadas com a Auto-codificação), **Memos injetados**, **Memória do projeto** e **Categorias dos documentos**. O que você escreve nas instruções ou na postura personalizada já vai na análise que você iniciar; **Salvar** guarda no projeto, para as próximas e para a equipe. Inspecione a prévia seção por seção, os alertas de corte e a estimativa de custo (ou use **Copiar prompt**).
4. **Iniciar Análise:** continue a conversa com perguntas de acompanhamento (o material inicial fica fixo). **Analisar de novo** inicia outra conversa com a seleção atual; **Salvar Conversa (Memos)** guarda respostas e configuração; **Sugerir memórias** propõe frases curtas para você aprovar antes de entrarem na **Memória do projeto**.

![Configurar Prompt com dois documentos escolhidos: à esquerda, a postura; à direita, a prévia do que será enviado, com o texto já censurado.](manual-img/41-analisar-ia.png)

#### Conferir as citações da resposta {#conferir-citacoes}

Um modelo de IA pode escrever entre aspas uma frase que ninguém disse. Por isso, embaixo de cada resposta de **Analisar com IA** e de **Explorar com IA**, o app confere as citações: compara cada texto entre aspas, com 5 palavras ou mais, com o material que a IA recebeu, e lista as que não aparecem lá. Pode ser reescrita, tradução ou invenção.

![Resposta de Analisar com IA com três citações; o quadro embaixo avisa que uma delas não aparece no material que a IA recebeu.](manual-img/41a-analisar-resposta.png)

- **Documento trocado.** Quando a resposta diz de que documento é a citação, o app confere também isso e, se ela estiver em outro, diz em qual. Vale para o nome, um pedaço dele (*Entrevista 3*), a posição na lista (*o segundo documento*) ou um atributo que só um documento tem (*a entrevista com a juíza*). O aviso diz como leu.
- **Na Auto-codificação,** a justificativa de cada sugestão passa pela mesma conferência, e o cartão só ganha aviso quando algo não bate. As memórias que a IA sugere também são conferidas antes de você aprovar.
- **Nas conversas salvas,** o resultado vai junto do texto, em **Memos**. As que foram salvas antes desta versão são conferidas contra o texto **atual** do projeto: um documento editado depois pode fazer uma citação certa aparecer como ausente.

A conferência diz se a frase existe, não se ela sustenta o argumento. Isso só a leitura do entorno responde.

#### Explorar com IA {#explorar-ia}

Em **Analisar ▸ Explorar com IA**, você faz uma pergunta aberta e o próprio modelo consulta o corpus usando **ferramentas de somente leitura** (retrato do projeto, documentos, buscas, códigos, trechos, memos e cruzamentos).

![Explorar com IA exibindo a pergunta, a trilha de chamadas de ferramentas e a resposta.](manual-img/42-explorar-ia.png)

A tela abre com **Instruções que a IA recebe**: o texto fixo, palavra por palavra, que vai antes da sua pergunta. Logo abaixo ficam as ferramentas, como a IA as lê. Depois da primeira pergunta, os dois continuam no alto da conversa, recolhidos. A IA responde na língua da interface, a não ser que você peça outra, e as citações ficam na língua do material.

Cada consulta que a IA faz aparece como um cartão numerado (**Consulta 1**, **Consulta 2**…), que você abre para ver o que ela pediu e o que recebeu. É por ali que se sabe quanto do corpus ela leu antes de responder. Garantias: nenhuma ferramenta altera o projeto e toda censura chega mascarada em blocos `█` do mesmo comprimento. Exige modelo com suporte a ferramentas, consome mais tokens por fazer várias chamadas e não salva sozinho: **Salvar Conversa (Memos)** guarda as perguntas, as respostas, as consultas feitas para cada resposta e a conferência das citações, em **Memos ▸ Conversas salvas**.

#### Usar no meu assistente (Claude, Codex e outros) {#assistente}

Se você já tem assinatura de um assistente de IA (**Claude**, **Codex**, **Antigravity (Gemini)**, **Claude Code** ou **Gemini CLI**) e prefere analisar o projeto lá (sem assinatura adicional e sem chave de API paga por uso), o QualiLab prepara uma cópia reduzida e mascarada para esse assistente ler pelo plugin oficial (MCP). Abra **Analisar ▸ Explorar com IA** e clique em **Usar no meu assistente** (disponível quando a IA do projeto está ligada):

1. **Instale o plugin (só na primeira vez):** escolha o seu assistente no seletor e abra **Ver como instalar ↗** para seguir o passo a passo. Há três caminhos principais, iguais entre si: o **Claude** (app), pela extensão `.mcpb`, instalada em **Configurações ▸ Aplicativo para desktop ▸ Extensões ▸ Configurações avançadas ▸ Instalar extensão** (o duplo clique no arquivo funciona em poucos computadores); o **ChatGPT** (app), pelo marketplace do plugin (no Codex pelo terminal, instale antes o Node.js); e o **Gemini**, no Google Antigravity, pedindo ao agente que instale o plugin a partir do endereço do repositório. No ChatGPT, use uma conversa com execução local: as que rodam na nuvem da OpenAI não alcançam a sua pasta, e o modo **Sol 6.2 Instantâneo** não chamou as ferramentas nos testes do QualiLab (prefira um modo com raciocínio).
2. **Prepare e baixe a cópia:** clique em **Conferir a cópia** para inspecionar o conteúdo, depois em **Baixar cópia para análise** (`QualiLab-MCP.qualilab`) e salve o arquivo na pasta **Documentos/QualiLab**.

![Janela Usar no meu assistente depois de Conferir a cópia, com o conteúdo à vista e o botão Baixar cópia para análise.](manual-img/42a-assistente.png)
3. **Inicie a conversa:** clique em **Copiar prompt** e cole no assistente para que ele localize o projeto na pasta e comece a responder sobre o corpus. Antes de analisar, ele costuma confirmar a língua da conversa e avisar que você pode ler as instruções que recebeu.

**O que vai (e o que fica de fora):** para reduzir a exposição de dados, a cópia mascara trechos censurados com `█`, substitui títulos por `D1, D2…` e autores por `P1, P2…`, e omite PDFs originais, categorias, notas e histórico. Mesmo assim, o restante do texto segue integral e pode ser recebido pelo provedor do assistente; mantenha o projeto original separado.

**Trazer sugestões de volta (opcional):** se você pedir ao assistente sugestões de codificação, ele pode devolvê-las num pacote de propostas (`propose_codings`). Na mesma janela do QualiLab, abra **Revisar propostas de codificação**, cole o conteúdo ou escolha o arquivo `.json`, clique em **Conferir propostas** e decida trecho a trecho (**Aceitar e codificar** ou **Descartar**). Nada é gravado sem sua confirmação, e cada trecho aceito entra registrado como vindo de IA no Histórico; se o projeto mudar depois da exportação, baixe uma nova cópia antes de aceitar propostas.

---

### Relatório e publicação {#relatorio}

O grupo **Publicar**, no menu à esquerda, tem três telas: **Peças prontas**, que todo projeto já tem sem configurar nada; **Quadro de evidências**, para mostrar a evidência de um argumento; e **Relatório**, com as saídas de transparência. O atalho **exportar ▾ ▸ Publicar · censura mascarada** abre direto numa das saídas do Relatório.

**Se aparecer um aviso de que citações guardam um texto que não está mais no documento.** Cada trecho guarda uma cópia do texto e a posição dele. As duas deixam de bater quando o documento muda por baixo dos grifos, em geral porque o OCR rodou depois da codificação. O aviso, no alto destas telas, lista as citações; em cada uma, **abrir na Leitura** mostra o texto atual, para você codificar de novo o trecho certo.

Até lá, vale saber o que cada saída publica: as peças prontas, o Quadro de evidências, o Relatório Padrão, **Copiar como citação**, o CSV e o JSON levam a **cópia guardada**; o leitor interativo (ATI), o W3C e o QDPX, **o que está naquela posição hoje**, inclusive para as marcas de censura. O aviso não sai em nenhuma delas.

#### Qual saída escolher na hora de escrever {#qual-saida}

| Preciso de… | Uso |
|---|---|
| Uma citação, já com a fonte, para colar no texto | **Botão direito no grifo ▸ Copiar como citação**, na [Leitura](#leitura), ou **Peças prontas ▸ Citações** |
| Um quadro com as citações que sustentam um argumento | [**Quadro de evidências**](#quadro-evidencias) |
| Todas as citações, agrupadas por código, para reler ou imprimir | [**Relatório Padrão**](#saidas), com a seção **Trechos por código** |
| Todos os trechos numa planilha, para filtrar no Excel ou no R | [**exportar ▾ ▸ CSV (trechos codificados)**](#exportar): documento, código, trecho, página, autor e camada (sem censura) |
| A tabela de participantes, o livro de códigos, a tabela de frequência ou um rascunho de métodos | [**Peças prontas**](#pecas-prontas) |
| Uma figura | [**Gráficos**](#graficos) ou o [**Quadro de conexões**](#quadro-conexoes), em SVG ou PNG |
| Material suplementar, para o leitor conferir a análise | [**Relatório Interativo (ATI)**](#saidas) |
| Continuar o trabalho em outro programa | [**exportar ▾ ▸ QDPX**](#exportar) |

#### Peças prontas para o seu texto {#pecas-prontas}

São o que quase toda pesquisa leva para a dissertação ou o artigo, já montado a partir do projeto. Cada peça tem **Copiar para o Word**, e as tabelas também saem em **CSV**:

- **Tabela de participantes:** um documento por linha, com as categorias que você escolher como colunas. Onde não há resposta consolidada e as pessoas responderam diferente, as respostas aparecem separadas por barra: a tabela mostra a divergência, não a resolve.
- **Livro de códigos:** os códigos na ordem do esquema, com a definição tirada do [verbete](#verbete) de cada um e o número de trechos; famílias em negrito. A opção **incluir um exemplo de cada código** acrescenta um trecho de cada código.
- **Citações:** escolha um código e copie qualquer trecho dele com **Copiar citação**, já com a referência da fonte. Em **Fonte nas citações:**, escolha **nome do documento**, **nome e categorias** ou **só as categorias**; com esta última, o nome do documento nunca aparece, e um documento sem resposta nas categorias escolhidas sai como *sem categoria*.
- **Frequência dos códigos:** trechos e documentos por código.
- **Gráficos:** **Abrir Gráficos** leva aos [gráficos](#graficos), que exportam em SVG ou PNG.
- **Texto de métodos:** um rascunho com o tamanho do corpus e do esquema, quantas pessoas codificaram, a censura, a declaração sobre uso de IA e, quando for o caso, a do desenho do estudo, para você revisar no Word.

O botão copia uma tabela de verdade: o Word a cola como tabela editável, com legenda, cabeçalho que se repete quando a tabela muda de página e linhas que não se partem; junto vai o mesmo conteúdo em texto separado por tabulação, para programas que não leem tabela. Numere a legenda no próprio Word. Todas as peças usam a mesma regra: o gabarito quando ele existe e, sem ele, as codificações individuais; um trecho marcado por mais de uma pessoa conta **uma vez**, e uma família soma os trechos dos seus subcódigos. As colunas da tabela e o formato da referência ficam guardados por projeto, neste navegador.

> **Área de transferência.** O que você copia vai para a área de transferência como qualquer Ctrl+C. Se o seu sistema guarda um histórico dela ou o sincroniza com outros aparelhos (no Windows, o Win+V e a sincronização na nuvem), o trecho vai para lá também. Com material sob sigilo, confira essa configuração.

![Peças prontas do Relatório: tabela de participantes, livro de códigos, citações, frequência e texto de métodos, cada uma com Copiar para o Word.](manual-img/43a-relatorio-pecas.png)

#### Quadro de evidências {#quadro-evidencias}

Para mostrar a evidência de um argumento, abra **Quadro de evidências** (no menu, em **Publicar**, ou em **Montar um quadro**, logo abaixo das peças). São três passos: **Escolha um código** (a lista traz cada código com o número de trechos), **Marque os trechos** que entram (a linha de cobertura diz quantos você marcou, de quantos existem e de quantas fontes) e **Copie para o Word**.

O título é opcional: sem ele, o quadro se chama *Evidências: nome do código*. Por padrão o quadro tem duas colunas, **Fonte** e **Excerto**. Se algum trecho **contraria** o argumento, marque **contrário** naquela linha: o quadro ganha a coluna **Papel**, com ● sustenta e ○ contrário. A nota do quadro declara a cobertura (por exemplo, *4 de 5 citados*), para quem lê saber de que conjunto os trechos foram escolhidos. Em **Mais opções**, inclua a nota analítica de cada trecho (a de um trecho com conteúdo censurado fica de fora, e a tela diz quantas) e troque o formato da referência. O quadro usa o gabarito quando ele existe; um trecho que só existe na codificação individual não aparece ali, e, se a Reconciliação ainda não terminou, uma faixa diz quantos grupos faltam. Além de copiar para o Word, dá para baixar em **CSV**.

Também dá para começar pela [Leitura](#leitura): botão direito num grifo ▸ **Usar num quadro** abre o quadro naquele código, com o trecho já marcado. O quadro em andamento fica guardado enquanto o QualiLab está aberto.

![Quadro de evidências montado a partir de um código, com os trechos marcados e a prévia de como vai sair.](manual-img/43b-relatorio-quadro.png)

#### As três saídas do Relatório {#saidas}

Em **Relatório**, escolha em **Opções ▸ Tipo de saída**:

| Saída | Para quem | O que entrega | Ação |
|---|---|---|---|
| **Relatório Interativo (ATI)** | Leitores, pareceristas e material suplementar | Página HTML única que abre sem internet, com documentos grifados, notas clicáveis e verbetes | **exportar HTML** |
| **Relatório Padrão** | Seção de resultados e síntese | Texto por seções configuráveis (resumo, documentos, esquema, frequências, distribuição, trechos); não inclui notas de trecho | **copiar texto** ou **imprimir / PDF** |
| **Web Annotation (W3C)** | Repositórios abertos e interoperabilidade | Arquivo JSON-LD com cada trecho como anotação (posição, citação e nota) | **exportar JSON** |

No Relatório Padrão, **Trechos por código** traz as citações de **todos** os códigos. Para levar só alguns, monte um [Quadro de evidências](#quadro-evidencias) de cada um, ou filtre o CSV de trechos.

![Prévia do Relatório Interativo (ATI) com documento grifado e substituição por trecho censurado.](manual-img/43-relatorio-ati.png)

Em [projetos coletivos](#coletivos), **ATI** e **W3C** usam o **gabarito** quando existe (se ainda não houver nenhum gabarito, usam as marcas individuais), enquanto o **Relatório Padrão** segue o seletor **Ver** escolhido. Em projetos grandes, clique em **Gerar a prévia** sob demanda (exportar não depende da prévia). **Tela cheia** mostra a saída ocupando a janela; feche, ou tecle **Esc**, para voltar com a seleção e a anotação abertas preservadas. No ATI e no W3C, **Ocultar autoria** remove os nomes de quem codificou para revisão cega, mas não anonimiza o conteúdo do texto. No ATI e no W3C, a nota analítica de um trecho que encosta em conteúdo censurado fica de fora, e o quadro **Antes de publicar** diz quantas notas saíram. Confira o alcance exato do mascaramento em [O que a censura mascara](#censura-saidas).

**Imprimir outra tela:** `Ctrl+P` imprime, inteiro, o que está na tela: o documento com os grifos, um gráfico, a lista de códigos. É uma cópia de trabalho, em que o trecho censurado aparece legível (a própria folha avisa); para mostrar a outras pessoas, use o **Relatório**.

#### Declarações e "Antes de publicar" {#declaracoes}

No painel **Opções**, confira o quadro **Antes de publicar** (resumo da máscara ativa, limites da censura, declarações e autoria) e escolha as declarações:

- **Incluir informações sobre uso de IA:** separa **disponibilidade** no projeto e **registros de uso** (conversas, memórias, e as codificações e respostas de categoria aceitas da IA), inclusive anteriores a uma eventual desativação. Havendo conversas salvas com citações, diz também quantas apareceram no material que a IA recebeu e quantas não apareceram ou estavam atribuídas ao documento errado (ver [Analisar com IA](#analisar-ia)).
- **Incluir o histórico do processo:** resume a quantidade de operações registradas, a data inicial e os tipos de ação.
- **Desenho do estudo:** aparece automaticamente (sem opção de desligar) em projetos coletivos na nuvem que ativaram *Categorias como metadado do desenho* sob [codificação cega](#convites).

![Painel Opções do Relatório com o quadro Antes de publicar e declarações de IA e histórico.](manual-img/44-relatorio-declaracoes.png)

Antes de enviar um relatório para fora da equipe, percorra a [lista de conferência "Antes de publicar"](#lista-conferencia) e prepare uma [cópia de publicação](#laboratorio-copia).

#### Como citar o QualiLab {#citar}

Para citar o software em artigos e relatórios, anote a **versão** exibida na barra de status e use o DOI de conceito do QualiLab: `10.5281/zenodo.21935682`.

---

### Espelhos, backup e intercâmbio {#guardar-trocar}

#### Espelhos (pontos de restauração) {#espelhos}

Um **espelho** grava um retrato do projeto inteiro em um instante, guardado junto ao projeto para restaurar depois. Abra a pílula do projeto ▸ **Espelhos**, escreva um rótulo opcional e clique em **Espelhar agora**.

![Painel Espelhos exibindo um espelho manual rotulado e a opção de restaurar.](manual-img/45-espelhos.png)

- **Automáticos** (ligado por padrão): disparam antes de excluir documento/código/categoria, mesclar, dividir, editar texto e importar em um projeto que já tem conteúdo (no máximo um a cada 10 minutos; ficam os 5 mais recentes) e, sempre, antes de limpar o conteúdo ou de converter um projeto da nuvem para individual.
- **Restaurar:** substitui o estado atual pelo retrato escolhido (o tipo do projeto, individual ou coletivo, também), criando antes um espelho do estado que está saindo (assim a própria restauração pode ser desfeita). Enquanto ela roda, as telas dão lugar a um aviso, **importar** e **exportar** esperam, e tudo volta com o projeto restaurado. Se ela parar no meio (uma queda de rede, por exemplo), o app avisa que o projeto pode ter ficado incompleto: restaure o mesmo espelho de novo, que continua inteiro. Na nuvem, ela só começa depois de enviar as alterações que ainda aguardam a rede.
- **Limites:** espelhos não guardam **PDFs originais**, não revertem a **Trilha de auditoria** e não mudam a equipe nem a decisão de IA. Como vivem no mesmo lugar que o projeto, **não substituem uma cópia externa** em **exportar ▾ ▸ .qualilab**.
- **Na nuvem, com o servidor em dia,** o espelho é montado no próprio servidor, sem baixar o projeto para o seu computador: em projeto grande, a diferença é de minutos. Se espelhar demora, [atualize o servidor](#servidor-dia).
- **Num projeto da nuvem:** a [distribuição de documentos](#convites) continua a de agora: cada documento volta para quem já o tinha, e o app conta as atribuições que não voltaram (a de um documento que não está no espelho, por exemplo). Trechos, discordâncias, conexões e quadros voltam na conta de quem os fez; os de quem já saiu da equipe, só com o nome. Das **respostas de categoria** e das **conversas e memórias de IA**, só as de quem restaura voltam para a conta da pessoa: ninguém grava uma resposta no lugar de um colega, nem a administração. As dos outros voltam com o nome de quem as deu e, ao lado, **espelho restaurado por** e o nome de quem restaurou. Sob codificação cega, a pessoa deixa de ver as respostas dela que voltaram assim (e, também com documentos distribuídos, as conversas e memórias); a administração continua vendo todas. Se ela responder de novo, a resposta antiga fica ao lado da nova, e as duas contam na comparação entre codificadores.

#### Exportar para trabalho, dados e esquema {#exportar}

O menu **exportar ▾** no cabeçalho agrupa os formatos por intenção (lembre que exportações de trabalho e dados saem **em claro**, sem mascarar a censura):

- **Trabalho · sem perda:** **`.qualilab`** (cópia completa do projeto, inclusive PDFs e registros; se um PDF original não puder ser lido, o app diz) e **JSON** (para scripts).
- **Dados e esquema:** **CSV de trechos**, **CSV de atributos por documento** (retorna via `importar ▸ atualizar categorias`), **QDPX** (REFI-QDA, permitindo escolher levar só o gabarito, marcas por pessoa ou tudo) e **QDC** (só livro de códigos, com o verbete de cada código).
- **Publicar · censura mascarada:** abre diretamente as três saídas do [Relatório](#saidas).

#### Importar: o que cada entrada faz {#importar}

No cabeçalho, o menu **importar ▾** traz duas famílias de entrada:

| Entrada | O que faz |
|---|---|
| **Documentos** | O mesmo que [**enviar ▾**](#enviar) na Codificação |
| **Planilha → documentos + categorias** | Cada linha vira um documento ([respostas de formulário](#importar-planilha)) |
| **Planilha → atualizar categorias** | Preenche atributos de documentos que já existem ([passo a passo](#atributos-planilha)) |
| **Planilha → codificar trechos** | Aplica códigos a trechos que já estão numa planilha ([formatos](#trechos-planilha)) |
| **Pasta do Zotero** | Cada referência com PDF vira um documento ([como exportar](#importar-zotero)) |
| **`.qualilab`** | **Acrescenta** o conteúdo de outro projeto a este. Documentos e códigos entram como novos, mesmo que já existam aqui: não serve para [juntar as cópias de uma equipe](#equipe-arquivo). Para continuar um projeto, use **Abrir arquivo existente** |
| **QDPX**, **`.sqlite3`** (Taguette), **`.qdc`** | Projetos e livros de códigos [de outros programas](#importar-projeto) |

Planilhas podem ser `.xlsx` ou `.csv`. Todas as janelas mostram o que vai entrar antes de gravar, e o **resumo de importação**, no fim, lista o que entrou, o que foi ignorado e o que não foi localizado: leia-o sempre. Num projeto que já tem conteúdo, o app guarda um [espelho](#espelhos) antes.

#### Trazer as respostas de um formulário {#importar-planilha}

Serve para Google Forms, Microsoft Forms e qualquer planilha em que **cada linha é uma pessoa** (ou um caso) e uma das colunas é um texto a codificar.

1. Baixe a planilha do formulário. A primeira linha tem de ser o título das colunas.
2. Em **importar ▾ ▸ planilha (→ documentos + categorias)**, escolha o arquivo.
3. Confira o papel de cada coluna. O app sugere pelo conteúdo, e você muda o que quiser: uma coluna é o **Texto**; outra pode ser o **Nome do documento**; as demais viram **Categoria**, **Memo do documento** ou **(ignorar)**.
4. Clique em **Importar**.

![Janela Importar planilha com seis colunas de um formulário e o papel de cada uma: data, nome, número, lista, caixa de seleção e texto.](manual-img/12a-planilha.png)

As perguntas de marcar várias viram **Caixa de Seleção**, e a coluna com o nome de uma categoria do projeto responde essa categoria. Chegaram mais respostas? Importe a planilha nova inteira: só as linhas novas entram.

> **Várias perguntas abertas?** Só uma coluna pode ser o **Texto**. Junte as respostas numa coluna só, no Excel, antes de importar, ou importe uma vez por pergunta. E use um pseudônimo como nome do documento, nunca o nome da pessoa.

#### Preencher atributos por planilha {#atributos-planilha}

Para dados de participantes que você já tem no Excel (idade, cargo, cidade) e documentos que já estão no projeto. O caminho mais seguro é partir da planilha do próprio QualiLab, que já traz o nome exato de cada documento:

1. **exportar ▾ ▸ CSV (atributos por documento)**.
2. Abra no Excel (**Dados ▸ De Texto/CSV**, se tudo aparecer numa coluna só), preencha ou acrescente colunas, e **não mude o nome dos documentos**. Salve em `.xlsx`.
3. **importar ▾ ▸ planilha (→ atualizar categorias)**. Uma coluna nova vira categoria: escolha **Criar categoria** e o tipo.
4. Leia **O que vai mudar** e clique em **Aplicar**.

![Janela Atualizar categorias pela planilha criando a categoria Anos de profissão e listando, documento a documento, o valor que será preenchido.](manual-img/12b-atualizar-categorias.png)

Célula em branco não apaga nada, a menos que você marque **Célula em branco limpa a resposta**. Um valor que não existe numa lista é acrescentado às opções dela: confira se não é erro de digitação. Em projeto coletivo, **Gravar em** escolhe entre o gabarito e a sua resposta.

#### Aplicar códigos a partir de uma planilha {#trechos-planilha}

**importar ▾ ▸ planilha (→ codificar trechos)** localiza cada excerto no documento de mesmo nome e aplica o código. Servem dois formatos, e o app reconhece as colunas: **uma linha por trecho** (o documento, o trecho e o nome do código, como no CSV de trechos que ele exporta) ou **uma coluna por código**, com o excerto na célula. O nome do código pode ser o caminho (`Família > Código`), e vários na mesma célula se separam com `;`. O código que não existe é criado. O excerto precisa ser literal: um resumo não é achado, e a janela diz quais ficaram de fora.

#### Trazer uma coleção do Zotero {#importar-zotero}

No Zotero, clique com o botão direito na coleção ▸ **Exportar coleção**, formato **Zotero RDF**, com **Exportar arquivos** marcado. No QualiLab, **importar ▾ ▸ pasta do Zotero** e escolha a pasta inteira. Cada referência com PDF vira um documento; tipo, ano, autores e palavras-chave viram categorias; a referência, o resumo e as notas vão para o memo do documento.

#### Trazer um projeto de outro programa {#importar-projeto}

NVivo, ATLAS.ti, MAXQDA e QualCoder trocam projetos pelo formato aberto **REFI-QDA** (`.qdpx`). No programa de origem, procure a exportação de projeto **REFI-QDA** (ou *QDPX*); no QualiLab, **importar ▾ ▸ QDPX**, de preferência num projeto vazio.

| Entra | Entra diferente | Não entra |
|---|---|---|
| Textos e PDFs, com o original | Atributos de casos e documentos viram **categorias** | Áudio, vídeo e imagem solta |
| Códigos, com a hierarquia e a cor | Grupos de documentos viram uma categoria **Caixa de Seleção** | Grupos de códigos (aqui a família vem da hierarquia) |
| Trechos de texto codificados | Notas livres vão para o memo do projeto | Marcas feitas sobre uma região da página, sem texto |
| Memos e comentários de documento, código e trecho | | Citações sem nenhum código, redes e gráficos |

**Confira logo depois:** o resumo de importação; os tipos inferidos em **Esquema ▸ Categorias**; e dois ou três documentos na **Leitura**, comparando os grifos com os do programa de origem.

**De volta:** **exportar ▾ ▸ QDPX** leva o projeto para esses programas. A janela diz o que se perde: camadas separadas, discordâncias, histórico e conversas de IA só viajam no `.qualilab`. Os [quadros de conexões](#quadro-conexoes) saem, mas não voltam. A marca de censura volta quando o arquivo é reimportado aqui.

**Taguette:** importe o `.sqlite3` do projeto, com documentos, tags e trechos. **`.qdc`** traz só o livro de códigos.

---

### Projetos coletivos e nuvem do grupo {#coletivos}

Se você trabalha sozinho, pode pular esta seção. Tudo o que envolve equipe, nuvem própria no Supabase, camadas separadas, papéis, codificação cega e Reconciliação fica reunido aqui. Se você recebeu um convite, vá direto a [Para quem foi convidado](#entrar); se vai montar o servidor e o projeto, siga por [Para quem coordena](#criar-nuvem).

> **Corpus coletivo de exemplo (para testar sem criar nuvem):** o corpus individual embutido no botão de rascunho do app omite camadas de equipe para não confundir quem trabalha sozinho. Para experimentar camadas separadas, Reconciliação com divergências pendentes e os dois PDFs do estudo fictício (Marina, Rafael e Júlia codificando; Beatriz coordenando), baixe [`QualiLab_synthetic_realistic_legal_ai_7.qualilab`](https://qualilab.app/examples/QualiLab_synthetic_realistic_legal_ai_7.qualilab) e abra em **Abrir arquivo existente** no Chrome ou Edge.

#### Como funciona um projeto coletivo: camadas, `Ver:` e foco {#camadas-coletivo}

O **modo de armazenamento** (arquivo, rascunho ou nuvem) é independente do **tipo de projeto** (individual ou coletivo). Um arquivo `.qualilab` pode guardar um projeto coletivo, como o corpus acima, e serve para ler e reconciliar o que veio da nuvem. Mas contas, papéis, codificação cega e a separação entre as pessoas só existem na **nuvem do grupo** ([o que dá para fazer sem ela](#equipe-arquivo)).

Em um **projeto coletivo**, o trabalho se divide em duas **camadas**:

- **Camada individual:** guarda as codificações e respostas de categorias de cada pessoa, sem sobrescrever o trabalho de ninguém. Na nuvem, cada participante remove apenas as próprias marcas.
- **Camada final (o gabarito):** guarda o que a coordenação consolidou na Reconciliação (ou enviou direto ao gabarito pelo botão **✓** no menu do grifo). Em projeto individual, toda marca vai direto ao gabarito.

Três controles extras aparecem na interface em projetos coletivos:

- **Seletor `Ver:`** (na Codificação e na Leitura): escolhe de quem são os grifos exibidos (todos os individuais, os seus, os de uma colega ou o gabarito). Você sempre codifica na própria camada, mesmo visualizando outra. Sob codificação cega, o seletor some.
- **Botão `admin`** (no cabeçalho, só para a administração): clique, e ele vira **`● foco`**. Você passa a codificar com a visão limpa de um membro, sem mudar suas permissões (a tela de Esquema fica oculta enquanto isso); outro clique volta.
- **Categorias, memos e Gráficos em equipe:** na aba **Categorias**, cada pessoa responde na própria camada, e as respostas dos colegas e o gabarito aparecem embaixo do campo; em **Memos**, todos os textos são compartilhados na equipe (mesmo quem tem papel somente leitura pode comentar), e, se um colega salvar o mesmo memo enquanto você escreve, o campo avisa: **ver o gravado** mostra o texto dele antes de você decidir; em **Gráficos**, a aba **Codificadores** conta sempre a camada individual ([o que ela mede](#graficos)), e **Código × Categoria** usa o gabarito da categoria ou, no documento que ainda não tem um, as respostas de cada pessoa.

#### Equipe que não pode usar nuvem {#equipe-arquivo}

Quando o comitê de ética ou a instituição veda qualquer servidor, a equipe pode trabalhar com um arquivo `.qualilab`, com um limite que é melhor conhecer **antes** de desenhar o estudo: **num arquivo, o QualiLab conta todo mundo como uma pessoa só.**

- O nome de cada um (ajuste em **Minha conta** antes de começar) fica gravado em cada marca, resposta e nota. Mas a Reconciliação e o gráfico Codificadores não separam quem marcou, e a segunda pessoa que aplicar o mesmo código ao mesmo trecho não acrescenta nada.
- **Duas cópias não se juntam.** Importar o `.qualilab` de um colega acrescenta os documentos e os códigos dele como novos: você fica com tudo em dobro.

**O que funciona:** um arquivo só, numa pasta controlada da instituição, com **uma pessoa por vez** (feche antes de passar adiante). Divida o corpus por documentos, conversem sobre os casos difíceis e registrem as decisões nos memos.

**Se o método exige codificação independente,** para comparar pessoas, use a [nuvem do grupo](#criar-nuvem). Vale levar ao comitê o que ela é: um servidor criado na conta da própria equipe, com os dados em São Paulo se ela quiser, que o autor do QualiLab não alcança. O painel **Onde ficam os dados** traz esse texto pronto.

#### Para quem foi convidado: entrar na nuvem e no projeto {#entrar}

Em **Com meu grupo ▸ Entrar**, escolha uma nuvem lembrada ou clique em **Outra nuvem…** e digite o nome curto passado pela coordenação. Na primeira vez que um nome curto aponta para um servidor novo (ou ao abrir um link recebido pela equipe), o app exibe o endereço para confirmação (**Conferir e conectar**) antes de pedir a senha: confira com quem enviou o convite.

Cada participante cria sua própria conta (**Primeira vez nesta nuvem? Criar conta**); a senha pode ser trocada depois em **Minha conta**. Quando a nuvem exige código por e-mail no cadastro ou em **Esqueci a senha**, digite todos os dígitos do e-mail mais recente (o código vale por uma hora). Se o código não chegar, veja [Quando alguém esquece a senha](#senha-esquecida). Depois de entrar, **Meus projetos** mostra sua lista e o botão **Entrar com código** para aceitar o convite do projeto. Dentro do projeto, você codifica e responde categorias normalmente na sua própria camada.

#### Para quem coordena: criar a nuvem e o projeto {#criar-nuvem}

Uma pessoa (em geral quem coordena) cria a nuvem uma única vez; os colegas apenas entram. A nuvem é um projeto gratuito do Supabase na conta dessa pessoa: o banco pertence ao grupo e o material trafega direto do navegador para esse servidor, sem passar pelo autor do QualiLab.

1. Na entrada, clique em **Com meu grupo ▸ Criar minha nuvem**. Escolha um **Nome curto da nuvem** (3 a 40 letras sem acento, números ou hífen; prefira o nome do grupo, não de uma pessoa) e a **Região**, que é onde os dados ficam guardados e não pode ser trocada depois (**São Paulo** os mantém no Brasil; há também Virgínia, Frankfurt, Singapura e Sydney). O app já sugere a mais próxima, pelo fuso horário do computador; se a pesquisa exigir outra, troque aqui.
2. Responda **Você já tem conta no Supabase?**. Com **Sim, já tenho**, você vai direto ao passo 3. Com **Não, é a primeira vez**, o guia mostra o que fazer na outra aba: criar a conta (com um e-mail de verdade, porque o Supabase bloqueia contas feitas com e-mail temporário) e a organização, no plano **Free**, que não pede cartão. Ao chegar em *Create a new project*, pare e volte: quem cria o projeto é o QualiLab.
3. Clique em **Autorizar no supabase.com**, confira a organização e confirme **Authorize QualiLab**.
4. O QualiLab cria a nuvem, monta o banco e configura o login (cerca de dois minutos). Deixe a aba aberta até concluir.
5. Em **A nuvem do seu grupo está pronta**, confira a região em que os dados ficaram (se a tela avisar que não é a que você pediu, e isso importar para a pesquisa, não comece a usar: exclua o projeto no painel do Supabase e crie outra). Guarde o **nome curto** e o **link** (**Mandar para o meu e-mail** abre uma mensagem pronta no seu programa de e-mail). Clique em **Baixar arquivo com o endereço** para salvar também a **senha de emergência do banco**, que na tela vem recolhida e o app não armazena. Em seguida, clique em **Entrar e criar minha conta**.

![Assistente Criar a nuvem do seu grupo com nome curto, região e opção de configuração manual.](manual-img/46a-nuvem-criar.png)

![Tela final da criação da nuvem, com o nome curto, o link para compartilhar e a senha de emergência recolhida.](manual-img/46d-nuvem-pronta.png)

**Já tem servidor ou prefere configurar à mão?** Escolha **Já tenho um servidor, ou prefiro configurar à mão** para seguir cinco passos (*Criar*, *Endereço e chave*, *Banco*, *Login* e *Conferir*). Informe apenas a chave **pública** (`anon` ou `publishable`), nunca a *service_role* ou *secret*.

> A nuvem criada pelo assistente não exige confirmação de e-mail no cadastro (filtros institucionais costumam invalidar links de confirmação). Ninguém vê um projeto sem o código de convite, mas um convite travado por e-mail protege menos do que parece.

**Criar o projeto na nuvem:** em **Meus projetos ▸ Criar projeto**, defina nome, **Projeto Individual** ou **Projeto Coletivo**, **Recursos de IA** e, se coletivo, **O que cada papel pode fazer** ([Papéis e regras de acesso](#papeis)). Clique em **Criar**. O tipo do projeto pode ser alterado depois na pílula do projeto ▸ **Geral**: passar de individual para coletivo não perde nada; passar de **coletivo para individual** junta as codificações numa pessoa só e, das categorias, deixa só o gabarito (as respostas sem divergência vão para ele; as outras são excluídas). O app guarda antes um [espelho](#espelhos), e restaurá-lo traz de volta também o tipo do projeto.

![Formulário Criar projeto com tipo individual ou coletivo, recursos de IA e regras de acesso.](manual-img/03-criar-projeto.png)

#### Papéis, regras de acesso e tipos de estudo {#papeis}

Na **nuvem do grupo**, o servidor impõe as permissões diretamente no banco de dados.

| Papel | O que faz por padrão |
|---|---|
| **Administrador** | Tudo; é sempre exclusivo da administração gerenciar esquema de categorias, Reconciliação e gabarito, exclusões, edição do texto-base, importação de codificações de outras pessoas, mesclagens/divisões de códigos, códigos de censura, disponibilidade de IA, gravação de definições geradas pela IA, convites, distribuição, regras e espelhos |
| **Membro** | Codifica na própria camada, responde categorias, adiciona documentos, cria e edita códigos (sem excluir), edita verbetes, comenta e usa IA |
| **Somente leitura** | Lê o projeto e comenta por memos e notas de trecho (ideal para orientadores e pareceristas); não codifica e não vê Auto-codificação, IA nem *Usar no meu assistente* |

Ao criar um projeto coletivo na nuvem, **O que cada papel pode fazer** ajusta as permissões linha a linha e traz o bloco **Desenho do estudo** (**Codificação cega**, **Distribuição restritiva** e **Categorias como metadado do desenho**). Desmarcar **Edita o verbete dos códigos** trava as definições para os demais papéis: só a coordenação altera verbetes e a janela do projeto exibe **verbete travado**. Quatro **Tipos de estudo** preenchem tudo de uma vez (e podem ser ajustados depois):

| Tipo de estudo | O que configura |
|---|---|
| **Equipe aberta** | Todos veem tudo (padrão) |
| **Confiabilidade entre codificadores** | Liga **Codificação cega** até a Reconciliação |
| **Dividir o corpus** | Liga **Distribuição restritiva** (cada pessoa vê só os documentos atribuídos) |
| **Painel de juízes** | Cego + **Categorias como metadado do desenho** + instrumento congelado (membros não criam códigos, não editam verbetes nem enviam documentos) |

![Bloco O que cada papel pode fazer com os quatro tipos de estudo e regras por papel e desenho.](manual-img/04-regras-de-acesso.png)

Para alterar depois, abra a pílula do projeto ▸ **Equipe ▸ Distribuição e sigilo ▸ Regras de acesso…**. Cada caixa vale assim que é clicada.

#### Convites, distribuição e codificação cega {#convites}

Em pílula do projeto ▸ **Equipe**:

- **Quem está no projeto** lista os membros; a administração muda o papel de cada um ali.
- **Convidar** (administração): escolha o **Papel**, opcionalmente um **E-mail** (só essa pessoa entra com o convite), marque **Reutilizável** se for para várias pessoas e clique em **Gerar convite**. O QualiLab não envia e-mail: você manda o link ou o código. O convite vale por 7 dias para administrador e por 30 dias para os outros papéis, e a lista mostra até quando.
- **Código do projeto** (10 caracteres, que só a administração vê): um só para todos, dá entrada como **membro** em **Meus projetos ▸ Entrar com código**. **Trocar o código** (administração) cria outro no lugar; quem já está na equipe não precisa fazer nada.

![Painel Equipe, com o convite por papel, a trava opcional por e-mail e as opções de compartilhamento.](manual-img/05-convite.png)

O QualiLab **não envia e-mail**: compartilhe com **Copiar link** (já leva o endereço da nuvem do grupo), **Copiar código** ou **Abrir e-mail**. O ícone da lixeira revoga convites não usados. Em **Quem está no projeto**, altere papéis ou remova participantes (o projeto nunca fica sem administrador).

**Quem sai e quem volta.** Quem foi **removido** só volta com um convite novo: o código do projeto e os convites de antes deixam de servir para aquela conta. Quem conhece o código (porque entrou por ele, ou foi administrador) poderia voltar com outra conta, e por isso o app oferece trocá-lo logo depois da remoção; confira também se há convite **Reutilizável** aberto na lista. Quem **saiu por conta própria** volta pelo código do projeto, com o papel que tinha e no máximo como membro. Quando alguém deixa de ser administrador, os convites que essa pessoa criou deixam de valer.

Em **Distribuir documentos…**, marque a grade documento × pesquisador (o selo **C** indica quem já codificou; digite parte do nome para achar um documento) ou use o **rodízio automático** (define quantas pessoas por documento e substitui o plano anterior). Sem **Distribuição restritiva** (em **Regras de acesso**, na mesma janela), a grade é apenas um plano. Para comparar codificadores, atribua o mesmo documento a duas ou mais pessoas e ative **Codificação cega** antes do primeiro grifo. Durante a cegueira, o gabarito, o seletor `Ver:`, a Reconciliação e *Usar no meu assistente* ficam ocultos aos membros; se **Categorias como metadado do desenho** estiver ligado, as categorias consolidadas permanecem visíveis e o Relatório registra essa escolha automaticamente.

![Janela Distribuição e sigilo, com a grade de documentos por pesquisador.](manual-img/13-distribuir.png)

#### Reconciliação por pastas, Concordo e Discordo {#reconciliacao}

Abra **Codificar ▸ Reconciliação** (só existe em projeto coletivo e fica oculta para membros sob codificação cega). As marcas individuais nunca são apagadas; a coordenação constrói a camada **final** (o gabarito). Um **grupo** reúne marcas sobrepostas do mesmo código no mesmo documento, e a barra do alto acompanha o progresso.

![Entrada da Reconciliação com barra de progresso, quatro pastas por decisão e pastas por documento.](manual-img/31-reconciliacao.png)

| Pasta | O que reúne | Gesto esperado |
|---|---|---|
| **Divergem** | Recortes diferentes, código rival no mesmo trecho, alguém leu e não marcou, ou há um **Discordo** | Ler, discutir, justificar e decidir |
| **Todos concordam** | Mesmo recorte e mesmo código por todas as pessoas que leram o documento | Conferir e usar **Consolidar tudo** em lote (só existe aqui) |
| **Só uma pessoa marcou** | Uma pessoa marcou e as outras que leram não marcaram | Decidir se o trecho entra no gabarito |
| **No gabarito** | Grupos já consolidados | Consultar ou **remover do gabarito** |

Abaixo aparecem pastas **por documento** (os mais divergentes primeiro) e **por código**. Use **Filtros** para recortar por codificador e categoria, **todas as pastas** para voltar à entrada e **pendente anterior / próximo pendente** para percorrer a pasta atual.

Nos cartões de **Divergem**, nomes em pontilhado indicam quem leu o documento e não marcou aquele código, a **régua de caracteres** mostra onde cada recorte começa e termina e uma faixa avisa quando há **código rival** no mesmo lugar:

- **Concordo:** cria uma marca sua no trecho.
- **Discordo:** registra que o código não se aplica ali, sem apagar a marca de ninguém.
- **justificar:** grava o argumento na seção **Justificativas** do cartão.
- **Consolidar no final** (administração): leva a decisão ao gabarito (**remover do gabarito** desfaz).
- **ver no documento:** abre o trecho na Leitura, com o que está em volta. O **Voltar** do navegador traz você ao mesmo cartão.

![Cartão em Divergem exibindo a régua de limites e os participantes que marcaram ou não marcaram.](manual-img/32-divergem.png)

![Veredito Discordo com justificativa registrada no cartão de divergência.](manual-img/33-discordo.png)

**Aba Categorias:** no topo da Reconciliação, lista cada categoria pela quantidade de divergências. Clique para comparar respostas individuais (`✓` igual ao gabarito, `✗` diferente, `·` sem gabarito) e montar o gabarito (coordenação): **consolidar**, ao lado de uma resposta, leva essa resposta para ele; o campo **Gabarito** aceita outra. **consolidar onde todos concordam** faz isso de uma vez para as respostas que duas pessoas ou mais deram iguais, na categoria aberta ou, na entrada da aba, no projeto inteiro. Em **Sua resposta**, cada pessoa muda a própria. Resposta em branco não conta como divergência.

![Aba Categorias da Reconciliação com a pasta de Posição sobre o uso de IA aberta: as respostas de cada pessoa e o gabarito, documento a documento.](manual-img/34-categorias.png)

**Revisar no contexto da Leitura:** em **Leitura ▸ Documentos**, o botão direito sobre o grifo de um colega também oferece **Concordo**, **Discordo** e **justificar**, e **próximo pendente ↓** leva ao próximo grifo sem veredito.

#### Quando alguém esquece a senha {#senha-esquecida}

**Esqueci a senha** manda um código por e-mail. Se a nuvem não tem um serviço de e-mail próprio (é o caso das criadas pelo assistente), o Supabase só entrega mensagens a quem é da conta que a criou, e o código não chega aos demais colegas. O botão **Send password recovery**, no painel do Supabase, usa o mesmo caminho e também não resolve. Nesse caso, quem criou a nuvem define uma senha provisória:

1. No painel do Supabase, abra o projeto da nuvem e entre em **SQL Editor**.
2. Cole o comando abaixo, troque a senha e o e-mail e clique em **Run**.

```sql
update auth.users
   set encrypted_password = extensions.crypt('senha-provisoria', extensions.gen_salt('bf'))
 where email = lower('pessoa@exemplo.com')
returning email;
```

3. Se o e-mail aparecer no resultado, a senha mudou. Se nada aparecer, não há conta com esse e-mail.
4. Passe a senha à pessoa, que entra com ela e a troca em **Minha conta**.

Para que os códigos cheguem a todos, configure um serviço de e-mail no Supabase, em **Authentication ▸ Emails ▸ SMTP Settings**.

#### Manter o servidor em dia, PDFs na nuvem e trabalho sem rede {#servidor-dia}

Algumas versões do QualiLab atualizam a estrutura do banco. Se o servidor estiver atrás do app, a barra de status mostra **servidor desatualizado**. Quem administra a conta do Supabase clica em **Atualizar o servidor ▸ Atualizar pelo supabase.com** para aplicar a atualização sem tocar nos dados (roda inteira ou não roda). A alternativa manual (**Prefiro fazer à mão**) é executar o `schema.sql` no editor de SQL do Supabase, operação segura para repetir. Vale fazer logo: sem isso, renomear uma opção de categoria e abrir o [Quadro de conexões](#quadro-conexoes) podem não funcionar, e os [espelhos](#espelhos) de projetos grandes demoram mais.

**Nuvem pausada.** No plano gratuito, o Supabase pausa a nuvem que passa cerca de sete dias quase sem uso. Os dados continuam guardados, mas ninguém entra até ela ser reativada. O QualiLab avisa que **a nuvem não está respondendo e parece pausada**: quem a criou clica em **Reativar a nuvem ▸ Reativar pelo supabase.com**, autoriza e espera alguns minutos; as outras pessoas do grupo só precisam avisar quem criou. À mão, o botão é **Resume project**, no painel do Supabase. A reativação vale por até um ano depois da pausa; antes de uma parada longa, baixe um `.qualilab`.

- **PDFs originais na nuvem:** ao enviar um PDF, o QualiLab pergunta se o **arquivo original** também sobe ao servidor. Ele contém o documento inteiro (que quem administra o banco e a equipe poderão abrir); sem enviá-lo, a vista **original** e o OCR em outro aparelho não ficam disponíveis.
- **Sincronização do esquema:** marcas de trecho e respostas de categoria aparecem ao vivo para os colegas. Documentos, códigos e categorias novos ou alterados chegam em poucos segundos (ou em cerca de um minuto, se alguém estiver numa versão anterior do app), e um código recém-criado chega junto com o primeiro trecho marcado com ele. Conexões e quadros exigem recarregar a página (`F5`).
- **Trabalho sem rede:** se a internet cair durante o uso da nuvem, a pílula do projeto avisa a desconexão e as ações do dia a dia (codificações, categorias, vereditos e notas) entram numa fila local neste navegador; o aviso **N alterações aguardando envio · tentar agora** permite reenviar quando a rede voltar. Mudanças estruturais (documentos, árvore de códigos, conexões, quadros, importações) exigem conexão e avisam na hora se falharem; no [Quadro](#quadro-conexoes), o que não pôde ser salvo volta ao que estava. Para trabalhar muito tempo sem rede, exporte um `.qualilab` antes.

---

## Parte 2 — Aproveitando potenciais do QualiLab {#parte-2}

### Antes de começar: ética, sensibilidade e desenho {#antes-de-comecar}

#### Classifique o material antes de importá-lo {#classificar}

| Nível | Exemplo | Nuvem do grupo | IA remota | Publicação |
|---|---|---|---|---|
| **Público ou sintético** | Decisões públicas, dados abertos, estudo fictício | Sim | Sim | Sim |
| **Sensível** | Entrevistas sem vedação formal de saída | Sim, conhecendo quem administra o servidor (região São Paulo) | Com chave própria e censura conferida, ou modelo local | Caso a caso, via cópia de publicação |
| **Vedado ou sigiloso** | Comitê que proíbe saída, dados clínicos identificáveis, segredo de justiça | **Não** (use apenas arquivo `.qualilab` local) | **Desativada**, ou **Ollama local** com app rodando localmente | **Não** |

Na dúvida, trate no nível mais restritivo. A nuvem do grupo protege o material de terceiros e controla papéis, mas quem administra o servidor no Supabase alcança o banco. O painel **Onde ficam os dados**, na pílula do projeto, resume, em linguagem pronta para comitê de ética, onde o material está guardado e quem pode acessá-lo.

#### Decida cedo o que custa caro mudar {#decisoes-caras}

Uma pesquisa qualitativa rigorosa não é a que acumula mais códigos, e sim a que consegue explicar cada decisão. Quatro escolhas são baratas antes do primeiro documento e caras depois:

- **Pergunta e critério de refutação.** Formule uma pergunta que diga o que você quer compreender, em que situação e com quais fontes. Em vez de *"como se usa IA?"*, *"quem verifica respostas da IA, em quais tarefas e com quais consequências para o prazo?"* orienta buscas concretas e deixa claro que evidência contrariaria a hipótese inicial.
- **Sozinho ou em equipe, e para quê.** Se a comparação independente entre pessoas faz parte do método (confiabilidade ou painel de juízes), o projeto nasce coletivo, na **nuvem do grupo** (num arquivo ela [não é possível](#equipe-arquivo)), e a **codificação cega** se liga antes dos convites. O que alguém já viu não se desvê.
- **Sensibilidade do material.** Define onde o projeto mora e se IA remota pode entrar (tabela acima e [Anonimização e cópia de publicação](#etica)).
- **Unidade de codificação.** Combine quanto texto um trecho leva. Uma regra prática funciona melhor que tamanho rígido: *a menor porção que, lida sozinha, sustenta o código; inclua a frase anterior quando ela diz quem fala ou a que o pronome se refere*.

#### O memo do projeto como diário de método {#diario-metodo}

Comece o estudo abrindo o **Memo do projeto**: escreva a pergunta, os critérios de inclusão do corpus (o que entrou e o que ficou de fora), a unidade de codificação e a posição da equipe. A cada guinada, acrescente uma linha datada dizendo o que mudou, por quê e quais documentos anteriores precisam ser revisitados.

No estudo de exemplo, o memo registra a virada da análise: *"a hipótese inicial apostava em divisão etária. Dois casos negativos (ENT-05, 57 anos; ENT-06, 52 anos) e o debate no GF-01 deslocaram a explicação para a posição na hierarquia."* Uma nota escrita no calor da leitura vale mais na seção de métodos do que uma página reconstruída de memória meses depois.

> **Regra prática:** toda leitura que mudou o que você pensa vira uma linha num memo. Rigor não é congelar cedo; é tornar cada revisão intencional e rastreável.

---

### O instrumento: categorias e livro de códigos vivo {#livro-codigos}

#### Categorias são o eixo da comparação {#categorias-comparacao}

Como as categorias moram no mesmo projeto que os códigos, você elimina a planilha paralela e alimenta diretamente as pastas da Leitura, os filtros da Reconciliação e o gráfico **Código × Categoria**. Aproveite isso com disciplina:

- **Crie uma categoria só se for filtrar, comparar ou contar por ela.** Cada coluna extra é trabalho repetido em todo documento.
- **Escolha o tipo pela análise futura.** Número permite ordenar e exportar como número; Data aceita data parcial (`//2026`) sem inventar dias; Texto Aberto serve para leitura, não para porcentagem.
- **Separe fato observável de julgamento interpretativo.** *Tipo de fonte* é metadado do desenho (lembre que um grupo focal, uma política escrita e uma nota de campo têm condições de produção distintas, mesmo quando aparecem lado a lado na Leitura). Já *Posição sobre o uso de IA* é julgamento: exige instrução de desempate e reconciliação de gabarito como qualquer código.
- **A descrição é a instrução.** No estudo, *Posição sobre o uso de IA* termina assim: *"julgue pelo que a pessoa faz ou autoriza, não apenas pelo tom emocional. Fontes institucionais e notas de campo recebem Não se aplica."* Mudar a descrição no meio da rodada muda a regra do trabalho; por isso o QualiLab só grava no clique em **Salvar**. Registre qualquer revisão no memo do projeto e use **Permitir "Não informado"** para separar ausência de dado de resposta negativa.

#### Indutivo, dedutivo e abdutivo {#inducao-deducao}

A escolha entre começar marcando direto na tela de [Codificação](#codificar) ou montar antes o [Esquema](#esquema) é uma escolha de método. Saiba de onde nasce cada parte do esquema e deixe isso explícito no memo:

- **Dedutivo:** monte famílias, categorias e verbetes em **Esquema** antes da leitura e trave os verbetes na rodada.
- **Indutivo:** leia aberto criando códigos na hora (**+ Criar novo código**), inclusive [com as palavras de quem fala](#marcar-casos), e depois organize na Árvore ou no Mapa.
- **Abdutivo (misto):** parta de poucos eixos teóricos, incorpore subcódigos empíricos e registre cada versão do livro.

Em qualquer abordagem, evite um código por frase (rótulo que aparece uma vez costuma ser detalhe de caso, não tema) e mantenha a árvore rasa, em dois ou três níveis.

#### Um verbete que decide casos difíceis {#verbete-decide}

O livro de códigos é o conjunto dos verbetes, e é ele que faz a décima entrevista ser codificada com o mesmo critério da primeira. Uma estrutura em quatro linhas resolve a maioria das dúvidas:

> **Definição:** uso de IA no trabalho fora dos canais homologados ou ocultado de superiores.  
> **Inclui:** conta pessoal no celular, troca rápida de aba quando o sócio passa.  
> **Exclui:** teste aberto conduzido por quem tem autoridade de decisão (→ *Experimentação de quem autoriza*).  
> **Desempate:** se há ocultação diante da hierarquia, é *Uso na sombra*, independentemente do aparelho usado.

A linha que mais trabalha é o **Exclui**, porque nomeia o código vizinho com o qual a fronteira costuma borrar. Famílias também têm verbete, usado para orientar a escolha entre os subcódigos filhos.

#### Piloto, ajuste, espelho e congelamento {#piloto}

1. **Piloto (2 ou 3 documentos contrastantes):** as mesmas pessoas aplicam os mesmos verbetes e comparam na Reconciliação.
2. **Leia o que o piloto diz sobre o instrumento:** recortes diferentes pedem regra de delimitação; códigos concorrentes no mesmo trecho pedem cláusula de *Exclui*; código sem uso ou usado para tudo pede mesclar ou dividir.
3. **Ajuste, registre e espelhe:** corrija os verbetes, anote no memo do projeto a data, o motivo e quais documentos serão revistos, e salve um **espelho rotulado** (*Fim do piloto*).
4. **Congele para a rodada:** na nuvem, desmarque **Edita o verbete dos códigos** para os demais papéis (**verbete travado**); em arquivo local, registre no memo a data de congelamento. Ideias novas durante a rodada vão para um memo à parte para só entrarem na fase seguinte.

---

### Da codificação à interpretação {#interpretacao}

#### Frequência aponta onde olhar, não prova {#caso-negativo}

Um número nos Gráficos é o começo de uma pergunta, não a conclusão. Doze codificações em uma entrevista longa contam outra história que doze distribuídas em dez participantes, e as contagens variam conforme a camada escolhida em **`Ver:`**. Pratique o ciclo **contar → ler → contrapor → revisar**:

1. Observe o padrão nos **Gráficos** (note que a coluna `(sem valor)` em **Código × Categoria** denuncia categorias que ninguém respondeu; clique nela para ver os trechos).
2. **Clique na barra ou célula** para ler os trechos reais em **Leitura ▸ Trechos**.
3. **Procure o caso negativo:** busque onde um código *deveria* aparecer e não apareceu (use também a busca no projeto e **`≈ termos parecidos`**). Explicar as exceções (como ENT-05 e ENT-06 no exemplo) fortalece o argumento muito mais do que empilhar citações confirmatórias.

#### Reorganizar é formular um argumento {#reorganizar-argumentar}

[Juntar](#juntar-codigos) afirma que dois códigos expressam o mesmo fenômeno; [dividir](#dividir-codigo) afirma que o material sustenta uma distinção analítica. Antes de qualquer mudança estrutural, leia em sequência todos os trechos do código em **Leitura ▸ Trechos**, crie um espelho e atualize o verbete enquanto o critério está fresco. O subcódigo **(geral)** preserva a triagem pendente em vez de esconder decisões não tomadas.

#### Cadeia de memos e conexões teóricas {#memos-analiticos}

| Onde escrever | Papel na análise |
|---|---|
| **Nota do trecho** | Explica por que *esta* passagem recebeu *este* código (vai ao ATI e ao W3C) |
| **Memo do documento** | Sintetiza o caso, suas condições de produção e com quais outros casos conversa |
| **Verbete** | Define fronteiras e regras de aplicação do código |
| **Memo do projeto** | Registra pergunta, desenho, revisões do instrumento e sínteses teóricas |
| **Conexão** | Afirma uma relação teórica entre códigos ou categorias (*é causa de*, *contradiz*), ancorada em evidência |
| **Memória do projeto (IA)** | Fatos e hipóteses já refutadas que a IA deve respeitar nas próximas rodadas |

No estudo, o memo da ENT-07 registra que *"considero que o uso em contas pessoais acabou"* é desmentido pela ENT-02 e pelo GF-01: contradição que só aparece quando os casos são lidos em conjunto. Da mesma forma, comparar uma **Conexão** (o que você argumenta) com a **Co-ocorrência** (o que de fato se sobrepõe no texto) costuma revelar lacunas ou descobertas. Para ver uma hipótese inteira de uma vez, monte um [Quadro de conexões](#quadro-conexoes) só com os códigos dela.

---

### Rigor em equipe: cegueira e reconciliação {#cegueira}

#### Independência antes da conversa {#por-que-cegar}

Quem viu as marcas de uma colega antes de marcar não está sendo comparado: está sendo influenciado. A **codificação cega** garante leituras independentes na fonte porque o servidor impede que membros vejam o trabalho alheio antes da Reconciliação ([como configurar na Parte 1](#convites)). Escolha o desenho coerente com seu objetivo: **Confiabilidade entre codificadores** (mesmos documentos para duas ou mais pessoas, às cegas), **Dividir o corpus** (distribuição sem sobreposição quando o foco é cobertura) ou **Painel de juízes** (cego com instrumento congelado).

Se ligar **Categorias como metadado do desenho**, avalie antes se conhecer o atributo consolidado do documento pode enviesar a leitura; quando ativo sob cegueira, o Relatório declara essa configuração sem opção de ocultação.

#### A divergência é dado, não erro a apagar {#divergencia-dado}

Consolidar o **gabarito** nunca apaga as **camadas individuais**. Você preserva os dois registros: o que cada pessoa viu de forma independente *antes* da conversa e o que a equipe sustentou *depois* de deliberar. Antes de abrir a reconciliação, salve um espelho do estado pós-leitura individual e percorra as pastas com método:

1. **Divergem** primeiro e com calma: identifique se o desacordo veio de limite de recorte, fronteira entre códigos rivais, leitura de contexto ou ambiguidade do verbete.
2. **Só uma pessoa marcou:** pergunte se houve omissão das demais ou percepção legítima de uma leitora.
3. **Todos concordam** por último: confira uma amostra antes de usar **Consolidar tudo** em lote (o lote só existe aqui para não atropelar desacordos).
4. **No gabarito:** mantenha como registro auditável, reabrindo casos se uma regra mudar.

**Justifique pela evidência, não pela senioridade.** Use **justificar** nos casos difíceis citando o verbete e a passagem (no estudo, Beatriz discordou de *Uso na sombra* na ENT-04: *"O trecho fala da falta de formação, não de uso escondido."*). Inclua quem codificou na deliberação e registre divergências mantidas quando não houver base para síntese única: o gabarito deve refletir uma decisão explícita, não a marca de quem fala mais alto.

#### Ler e relatar a concordância com honestidade {#concordancia}

- **Declare a camada:** com `Ver:` em todas as camadas, a frequência cresce com o tamanho da equipe. Para resultados do estudo, analise o gabarito; para estudar a concordância, analise as camadas individuais.
- **Codificação dupla não é divergência:** se todas as pessoas aplicaram dois códigos ao mesmo trecho, ambos os grupos ficam em *Todos concordam*.
- **O gráfico Codificadores não mede acordo:** ele conta quantas codificações cada pessoa fez e quantas pessoas usaram cada código. Se o periódico pedir kappa ou alpha, parta do **CSV (trechos codificados)**, que traz autor, camada e a posição de cada trecho, defina a unidade e a regra de sobreposição e descreva o cálculo.
- **IA na rodada individual muda o que se mede:** combine antes se sugestões de IA entram nas camadas individuais durante uma rodada de confiabilidade.

---

### Anonimização e cópia de publicação {#etica}

#### Censura estrutural protege trechos; anonimização protege pessoas {#censura-limites}

A censura do QualiLab é estrutural porque a marcação acompanha o trecho em toda saída feita para terceiros (relatórios, prompts de IA e *Usar no meu assistente*), enquanto os arquivos de trabalho saem em claro para intercâmbio sem perda ([matriz completa](#censura-saidas)). Mas o QualiLab **não anonimiza sozinho**. Pense em cinco camadas de proteção:

| Camada | O que conferir |
|---|---|
| **Coleta e consentimento** | O participante sabe onde o dado fica, quem acessa e se haverá IA ou publicação? |
| **Armazenamento** | Arquivo local, nuvem do grupo, pastas sincronizadas, espelhos e cópias `.qualilab` respeitam o protocolo de acesso e descarte? |
| **Corpo do texto** | Identificadores diretos (nomes, contatos, locais) foram censurados e fechados com **Repetir Codificação** (inclusive **Texto livre** para siglas e variantes)? |
| **Identificação indireta** | Uma combinação de cargo raro, data, porte da organização e sequência de eventos permite reconhecer alguém mesmo sem nome próprio? |
| **Metadados e tela** | Títulos de documentos, categorias, memos e notas (que a censura **não** mascara) estão limpos? Em reuniões, lembre que trechos censurados continuam legíveis no leitor. |

Pratique **minimização** (leve só os atributos necessários) e faça uma **leitura adversarial** da prévia do relatório perguntando se alguém da própria comunidade estudada conseguiria reconhecer os participantes. Se uma passagem continuar sensível mesmo mascarada, omita-a da versão pública e declare a restrição de acesso.

#### Laboratório, cópia de publicação e chave externa {#laboratorio-copia}

Mantenha três peças fisicamente separadas:

1. **O laboratório (`.qualilab` integral):** onde a equipe trabalha com os dados como coletados, guardado em acesso controlado pelo prazo do comitê de ética (lembre que espelhos e backups internos também entram na política de retenção e descarte).
2. **A cópia de publicação:** criada por **exportar ▾ ▸ .qualilab** e importada num projeto novo. Nela, troque títulos por rótulos neutros (`ENT-01`), generalize ou suprima categorias raras, releia todos os memos e notas e feche a censura no corpo. Gere ATI, W3C e Relatório Padrão somente a partir dessa cópia.
3. **A chave de identificação** (`ENT-01 = nome real`): mantida **fora** do QualiLab e fora dos arquivos de trabalho.

---

### Uso crítico e responsável de IA {#ia-critica}

#### Decida antes, declare depois {#decidir-declarar}

Há duas razões legítimas para restringir a IA: o estudo que precisa **declarar** que não a utilizou e a coordenação que não quer sugestões de modelo misturadas ao julgamento humano numa rodada de confiabilidade. **Desativados** bloqueia inclusive a coordenação para sustentar a afirmação *"ninguém aqui usa, eu inclusive"*. Não é bloqueio técnico contra copiar texto à mão: o que a trava impede é a automação em massa, enquanto a declaração do Relatório separa **disponibilidade** de **uso registrado**.

#### Protocolo mínimo: a IA propõe, você decide {#ia-propoe}

Nenhuma tela grava nada sozinha, mas o risco maior é o **viés de automação** (aprovar lotes por fadiga). Seis passos preservam sua autoria:

1. **Autorização:** confira consentimento, sensibilidade e rota do provedor antes de ligar a IA.
2. **Finalidade:** defina a tarefa e trate a IA como **segunda leitura**, nunca como primeira interpretação. *Sugerir Codificação* responde *"o que deixei passar?"*; *Organizar Códigos* ajuda a enxergar redundâncias, mas não conhece as distinções teóricas do seu argumento.
3. **Material e prompt:** trate **Configurar Prompt** como parte do método. Escolha o mínimo necessário, revise censura, OCR, postura, memos e cortes, e salve o registro do recorte.
4. **Modelo e custo:** consulte a lista oficial, verifique suporte a ferramentas quando necessário e registre provedor, modelo e data.
5. **Validação na fonte:** toda saída é hipótese. Comece pelo que o app já mostra: a [conferência das citações](#conferir-citacoes), embaixo da resposta, e os cartões de consulta, no **Explorar com IA**, que dizem quanto do corpus o modelo leu de fato. Depois abra cada citação que você pretende usar em **Leitura** e leia o entorno, com mais cuidado nas que trazem **≈ localização aproximada**. Uma resposta fluente não é uma resposta apoiada no material.
6. **Registro:** salve conversas relevantes, aprove memórias com critério e descreva no texto exatamente em que etapa a IA entrou e como cada achado foi verificado (incluindo usos por assistente externo via MCP, que não entram sozinhos na declaração interna do app).

#### Memória contra repetição de erros e avaliação às cegas como régua {#ia-regua}

Use a **Memória do projeto** para registrar explicações já derrubadas pelo material. No estudo, Beatriz registrou: *"Idade não explica a adoção neste corpus: ENT-05 e ENT-06 são casos negativos. Não use faixa etária como explicação sem citar os dois."* Assim, as rodadas seguintes deixam de insistir numa hipótese já refutada. Sob cego ou distribuição, cada pessoa vê apenas as próprias memórias e as do gabarito.

Dois recursos da Auto-codificação servem para **testar a clareza do seu instrumento** como alguém de fora da sala:

- **Avaliação às cegas (Sugerir Categorização):** responde sem ver gabarito, Memo para a IA nem memória. Divergência alta não prova erro da IA nem acerto humano: sinaliza que a instrução pode estar ambígua ou que o gabarito merece revisão. Não confunda ausência de resposta com divergência conceitual.
- **Definir Categoria (treino + guardados):** explicita a regra que explicaria suas respostas e a testa em documentos reservados. Foque nos **Casos que a regra não explica**: 100% de acerto no treino é sinal de sobreajuste, e repetir ciclos sobre o mesmo conjunto torna a medida otimista (reserve casos virgens para um teste limpo). Use ambos como régua do instrumento, nunca como gabarito automático.

#### Escolher provedor com honestidade {#provedor}

> **Regra de bolso:** se você não colaria este dado num chat comercial (ChatGPT, Gemini ou Claude), não o envie por API na nuvem. A API muda cláusulas de política, não o fato de o dado sair para um terceiro.

Camadas gratuitas costumam treinar com o conteúdo; APIs pagas costumam não treinar, mas retêm dados por alguns dias, e políticas mudam: confie na instituição provedora, não só na cláusula. O **OpenRouter** facilita comparar modelos e preços, mas acrescenta um intermediário à rota (ponto contra em dados sensíveis). O recurso **Usar no meu assistente** usa sua assinatura pessoal sobre uma cópia reduzida e mascarada (`QualiLab-MCP.qualilab`), sujeita às políticas do assistente escolhido. Para material **vedado**, use somente **Ollama** rodando na sua máquina com o app local, ou mantenha a IA **Desativada** (*Repetir Codificação* e `≈ termos parecidos` seguem funcionando offline).

---

### Transparência analítica, ATI e conferência final {#transparencia}

#### Evidência verificável ao lado da interpretação {#evidencia}

Transparência em pesquisa qualitativa não é promessa de replicação mecânica: é permitir que leitores e pareceristas examinem a passagem da fonte à interpretação, dentro dos limites éticos do estudo. Ela é gradual e sua: você escolhe o que abrir, para quem e quando.

Trabalhe de trás para frente a partir de cada afirmação do artigo: localize a passagem que a sustenta, confira a nota analítica, verifique a camada e procure o caso que a tensiona. O **Relatório Interativo (ATI)** (inspirado na *Annotation for Transparent Inquiry*, do Qualitative Data Repository) entrega uma página offline com documentos mascarados, grifos clicáveis, notas de trecho e verbetes, pronta para anexo suplementar (Zenodo, OSF, repositório institucional ou GitHub Pages). O **W3C** entrega o mesmo em padrão aberto de anotações. **Termine a Reconciliação antes de exportar:** ATI e W3C levam o gabarito, e documentos ainda em revisão sairiam incompletos. Em avaliação duplo-cega, marque **Ocultar autoria** (sabendo que isso oculta codificadores, não participantes).

#### Cada número com a sua base {#numero-base}

Ao levar figuras `SVG` ou `PNG` para o manuscrito:

1. **Copie a linha de base para a legenda:** número de documentos, codificações, camada e filtros aplicados.
2. **Declare a unidade:** codificação (aplicação por pessoa) ou trecho (pedaço distinto de texto).
3. **Clique na barra ou célula antes de citar:** nenhum número vai ao texto sem conferência nos trechos reais. Ative **Texturas nas barras** quando a publicação puder ser impressa em preto e branco.

#### Combinar a trilha, os memos e os espelhos {#trilha}

A **Trilha de auditoria** informa *o que* foi feito e *quando*; o **memo** explica *por quê*; o **espelho rotulado** (e o `.qualilab` arquivado) fixa *qual estado* do projeto gerou o resultado. Vincule os três pela data ou pela rodada: uma linha no memo como *"Rodada 2, após revisar o verbete de Uso na sombra, reavaliamos oito documentos e mantivemos três casos limítrofes"* dá sentido metodológico ao lote listado na trilha. Para a seção de métodos, junte esse trio às **declarações do Relatório** (IA, histórico e desenho), ao **CSV da trilha**, à **versão** do QualiLab e ao DOI do software.

#### Lista de conferência "Antes de publicar" {#lista-conferencia}

- [ ] O **Memo do projeto** registra a pergunta, a amostra, a regra de delimitação e todas as revisões do instrumento, com data.
- [ ] Cada código usado na análise tem **verbete** com definição, inclui, exclui e regra de desempate.
- [ ] Em equipe: houve piloto, o livro de códigos congelou antes da rodada e a **codificação cega** estava ligada antes do primeiro grifo.
- [ ] A pasta **Divergem** está vazia, ou o que permaneceu nela tem justificativa registrada.
- [ ] Todo número de gráfico tem unidade (trecho ou codificação), camada e linha de base na legenda, e foi conferido nos trechos.
- [ ] Os casos negativos foram buscados e registrados em memo.
- [ ] Toda afirmação vinda da IA foi verificada na fonte; a configuração de IA do projeto corresponde ao que você declara.
- [ ] As saídas públicas foram geradas da **cópia de publicação**; títulos, categorias, memos e notas foram relidos; a censura foi fechada com **Repetir Codificação** (trechos e texto livre) e busca, e passou por leitura adversarial.
- [ ] O quadro **Antes de publicar** foi revisado e as declarações de IA, histórico e desenho estão coerentes com o texto de métodos.
- [ ] O `.qualilab` de laboratório está em arquivo controlado, a chave rótulo × pessoa está fora dele, e a **versão** do QualiLab e o DOI estão anotados para citação.

---

### Solução de problemas, atalhos e glossário {#problemas}

#### Solução de problemas {#sintomas}

**Arquivos, salvamento e recuperação**

| Sintoma | O que conferir e fazer |
|---|---|
| Não vejo **Novo arquivo** nem backup em pasta | Recursos de arquivo local exigem **Chrome** ou **Edge**; no Firefox ou Safari, use rascunho ou nuvem |
| App baixado (`index.html`) abre em branco | Abra em [qualilab.app](https://qualilab.app), instale como app ou sirva a pasta (`python -m http.server 8000` e acesse `http://localhost:8000`) |
| Projeto abriu vazio | Confira o endereço do app, o navegador, a conta e a nuvem escolhida; em arquivo, reabra o `.qualilab` correto |
| Faixa vermelha **"NÃO foram salvas"** | Baixe o `.qualilab` imediatamente pelo botão de backup; libere espaço no navegador ou migre para arquivo ou nuvem |
| Duplo clique no `.qualilab` abre outro programa | [Instale o aplicativo](#onde-mora) e associe a extensão `.qualilab` ao **QualiLab QDA** em *Abrir com* |
| Importei o `.qualilab` de um colega e ficou tudo em dobro | O app acrescenta, não junta ([por quê](#equipe-arquivo)). Abra a pílula do projeto ▸ **Espelhos** e restaure o espelho guardado antes da importação |
| Mesclei dois códigos por engano | Restaure o espelho guardado antes, em pílula do projeto ▸ **Espelhos**. O verbete do código absorvido só volta assim |
| Excluí documento, código ou categoria sem querer | `Ctrl+Z` só desfaz marcas de trecho. Abra pílula do projeto ▸ **Espelhos ▸ Restaurar** ou importe uma cópia `.qualilab` externa (PDF excluído não volta pelo espelho) |

**Documentos, telas e importação**

| Sintoma | O que conferir e fazer |
|---|---|
| PDF veio vazio, embaralhado ou com caracteres corrompidos | Confira a vista **original**, rode **⋯ ▸ ◎ OCR** antes de codificar, use **Codificar por área** ou prefira `.docx`/`.txt` |
| `.xlsx` não carrega ou categoria QDPX veio com tipo errado | `.xlsx` precisa de internet no primeiro uso (ou salve em `.csv`). Ajuste tipos inferidos em **Esquema ▸ Categorias** |
| Não consigo aplicar um código: ele não aceita o trecho | Ele é uma família (quadrado vazado). Abra-a e aplique um dos subcódigos, ou crie um |
| O número ao lado do código não bate com o dos Gráficos | Na Codificação, a árvore conta só o documento aberto; no Esquema e nos Gráficos, o projeto inteiro. E a contagem é de [codificações, não de trechos](#leitura) |
| A planilha abriu no Excel com tudo numa coluna só | Use **Dados ▸ De Texto/CSV** para abri-la, ou veja [Preencher atributos por planilha](#atributos-planilha) |
| Uma tela ou painel sumiu | Em janela estreita, abra a gaveta no canto superior esquerdo; reabra o painel pelo botão da barra. Reconciliação só existe em coletivo fora da cegueira; Esquema some em **● foco**; IA depende do projeto e do papel |
| Relatório ou tela agregada demora | Reduza filtros ou recorte; em projetos grandes, use **Gerar a prévia** sob demanda |

**IA, modelos e limites**

| Sintoma | O que conferir e fazer |
|---|---|
| Selo IA amarelo, ou telas de IA sumiram | Clique no **selo IA** do cabeçalho: a janela mostra se a IA está ativada no projeto e se falta a chave ou o modelo |
| IA omitiu documentos ou parou no meio | Procure a faixa de aviso de limite (≈400 mil chars/doc ou ≈600 mil no total) e selecione menos documentos |
| *Definir Categoria* ou *Explorar com IA* falha no OpenRouter | Escolha um modelo sem a marca **sem ferramentas** e consulte a lista oficial novamente |

**Nuvem, equipe e sincronização**

| Sintoma | O que conferir e fazer |
|---|---|
| Colega não vê códigos ou categorias novos | Eles chegam em poucos segundos, ou em cerca de um minuto se alguém estiver numa versão anterior do app. Conexões e quadros exigem recarregar a página (`F5`) |
| Código de cadastro recusado ou "limite de e-mails" | Digite todos os dígitos do e-mail mais recente (vale uma hora), confira o spam ou tente **Já confirmei: quero entrar**; se atingir a cota da hora do servidor, aguarde |
| **"servidor desatualizado"** | Quem administra a conta do Supabase abre **Atualizar o servidor ▸ Atualizar pelo supabase.com** (não apaga dados) |
| **"parece pausada"**, ou ninguém consegue entrar depois de dias sem uso | Quem criou a nuvem clica em **Reativar a nuvem** ([Nuvem pausada](#servidor-dia)); os dados continuam guardados |

Ao relatar um erro em [github.com/LuizPF42/QualiLab/issues](https://github.com/LuizPF42/QualiLab/issues), informe a **versão** da barra de status, o navegador, o modo de armazenamento e os passos para reproduzir. Nunca anexe dados sensíveis do corpus.

#### Mapa completo de atalhos {#atalhos}

| Atalho | O que faz |
|---|---|
| `Ctrl+K` (`⌘K`) | Abre os **comandos** (ir a uma tela, a um documento, aos trechos de um código ou a uma ação, inclusive baixar `.qualilab`; o que você digitar também pode ser pesquisado no texto) |
| `?` | Mostra o mapa de atalhos dentro do app |
| **Botão direito** na seleção / no grifo | Aplica código / abre o menu da marca |
| `1` a `5` | Com texto selecionado, aplica um dos cinco códigos recentes |
| `/` | Leva ao filtro da árvore de códigos (`Enter` aplica ou cria) |
| `↑` `↓` | Percorre árvores, listas e menus; `Enter` escolhe |
| `←` `→` | Fecha e abre uma família, na árvore; passa de uma tela a outra, no menu à esquerda |
| `Enter` / `Shift+Enter` | Próxima ocorrência / anterior, em **localizar** |
| `1` a `9` | Na tela [Dividir em subcódigos](#dividir-codigo), manda o trecho em foco para aquela coluna |
| `Ctrl+S` (`⌘S`) | Salva tudo o que foi digitado e ainda não foi salvo |
| `Ctrl+Z` (`⌘Z`) | Desfaz a última marca aplicada ou removida na sessão |
| `Delete` / `Backspace` | Remove o grifo focado, com aviso de **desfazer** |
| `Ctrl+P` | Imprime a tela aberta, inteira |
| `Esc` | Fecha menu, busca, paleta, painel aberto por cima da tela (janela estreita) ou janela |

#### Glossário essencial {#glossario}

| Termo | Sentido no QualiLab |
|---|---|
| **ATI** | Relatório Interativo inspirado na *Annotation for Transparent Inquiry*, ligando interpretação, notas e fontes numa página offline |
| **BYOK** | *Bring your own key*: cada pesquisador configura e paga a própria chave de IA no navegador |
| **Camada** | Em projeto coletivo, separa o trabalho **individual** de cada pessoa da camada **final** (**gabarito**) |
| **Categoria** | Atributo do documento inteiro (metadado ou classificação do caso); não agrupa códigos |
| **Espelho** | Ponto de restauração do projeto salvo junto dele (não inclui PDFs originais nem substitui backup `.qualilab` externo) |
| **Família** | Código com subcódigos; organiza a árvore e soma as marcas dos filhos, sem receber grifos diretamente |
| **Gabarito** | Camada final consolidada pela coordenação na Reconciliação |
| **Memo** | Texto analítico ligado ao projeto, documento, código ou trecho |
| **OCR** | Reconhecimento óptico de caracteres em páginas escaneadas, executado localmente no navegador |
| **QDPX / QDC** | Formatos abertos REFI-QDA para troca de projetos (`.qdpx`) e livros de códigos (`.qdc`) |
| **Reconciliação** | Revisão por pastas das camadas individuais para discutir divergências e montar o gabarito |
| **Trecho × codificação** | Pedaço distinto de texto × aplicação individual de um código por pessoa e camada |
| **Verbete** | Definição operacional de um código (definição, inclui, exclui e desempate) |
| **W3C Web Annotation** | Padrão aberto JSON-LD usado para exportar trechos e notas de forma interoperável |
