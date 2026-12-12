<p align="center">
  <a href="https://luizpf42.github.io/QualiLab"><img src="../images/logo.png" alt="QualiLab" width="160"></a>
</p>

# Manual do QualiLab

**Guia completo de uso, do primeiro acesso à publicação dos resultados.**

**Português** · [English](MANUAL.en.md) · [Español](MANUAL.es.md) · [Ler no navegador](https://qualilab.app/manual-pt)

Este manual ensina a *usar* o QualiLab passo a passo. Para a lista de recursos e a parte técnica (instalação, Supabase, formatos), veja o [README](../README.md). Para contribuir com o código, veja o [repositório no GitHub](https://github.com/LuizPF42/QualiLab).

> O QualiLab roda inteiro no navegador, num único arquivo. Não há instalação, login obrigatório nem servidor próprio. Você pode começar agora mesmo em **[luizpf42.github.io/QualiLab](https://luizpf42.github.io/QualiLab)**. Quer experimentar antes de ler? Os **[Primeiros 5 minutos](#primeiros-5-minutos)** colocam você a codificar já.

---

## Índice

> ⚡ **Com pressa?** Os [**Primeiros 5 minutos**](#primeiros-5-minutos), logo abaixo, colocam você a codificar antes de qualquer leitura. Volte depois para aprofundar.

0. [A ideia do QualiLab](#0-a-ideia-do-qualilab): para que serve, que problemas ataca, como planejar o uso
1. [Conceitos fundamentais](#1-conceitos-fundamentais): o modelo mental antes de tudo
2. [Começando](#2-começando): acessar, escolher onde salvar, criar projeto, criar a nuvem do grupo
3. [A interface](#3-a-interface): cabeçalho, barra de status, paleta de comandos, painéis, teclado e acessibilidade
4. [Documentos](#4-documentos): enviar, colar, renomear, editar o texto, ver o PDF original e OCR
5. [Codificação de trechos](#5-codificação-de-trechos): o coração da ferramenta
6. [Categorias (atributos do documento)](#6-categorias-atributos-do-documento)
7. [Esquema](#7-esquema): organizar códigos e categorias em lote, e conectá-los entre si
8. [Reconciliação](#8-reconciliação): consolidar o gabarito (projeto coletivo)
9. [Leitura](#9-leitura): ler o corpus e os trechos codificados
10. [Gráficos](#10-gráficos)
11. [Memos](#11-memos): notas analíticas
12. [Relatório](#12-relatório): o hub de publicação e transparência
13. [Colaboração](#13-colaboração): equipe, papéis, convites, distribuição e codificação cega
14. [Minha conta](#14-minha-conta)
15. [Importar e exportar](#15-importar-e-exportar)
16. [Salvamento, backup e modos de armazenamento](#16-salvamento-backup-e-modos-de-armazenamento)
17. [Codificar e Analisar com IA](#17-codificar-e-analisar-com-ia): Auto-codificação, Analisar e Explorar com IA: opcional (BYOK), opt-in e transparente
18. [Solução de problemas](#18-solução-de-problemas)
19. [Atalhos de teclado](#19-atalhos-de-teclado)
20. [Glossário](#20-glossário)

---

## Primeiros 5 minutos

*Quer sentir a ferramenta na mão antes de mergulhar no método? Este é o caminho mais curto até o seu primeiro código, sem criar conta nem instalar nada.*

1. Abra **[luizpf42.github.io/QualiLab](https://luizpf42.github.io/QualiLab)** e clique em **Só testar (rascunho)**. O QualiLab pergunta se o projeto terá **recursos de IA**; para começar, **Continuar sem IA** basta (dá para ativar depois). O projeto abre na hora, só neste navegador.
2. Na aba **Codificação**, clique em **colar texto…** e cole um trecho: uma fala de entrevista, um parágrafo de decisão, uma notícia (ou use **＋ enviar ▾** para um `.txt`, `.pdf` ou `.docx`, ou **experimentar com um corpus de exemplo** para ver grifos e gráficos prontos).
3. **Selecione** com o mouse uma frase que lhe chame atenção, clique com o **botão direito** e escolha **+ Criar novo código**. Dê um nome ao tema (ex.: *acesso à justiça*) e clique em **Criar e aplicar**. Pronto, seu primeiro trecho codificado.
4. Codifique mais alguns trechos: **repita o mesmo código** onde o tema volta, **crie outros** onde surgem temas novos.
5. Abra a aba **Leitura**, vá em **Trechos** e clique no seu código: todos os trechos que você marcou aparecem juntos, lado a lado. É a sua análise começando a tomar forma.

> Gostou? Antes de ir longe, decida **onde salvar** o trabalho (o rascunho é efêmero, [seção 16](#16-salvamento-backup-e-modos-de-armazenamento)) e leia a **[seção 0](#0-a-ideia-do-qualilab)** para tirar o máximo da ferramenta. O resto do manual aprofunda cada um destes passos.

---

## 0. A ideia do QualiLab

*Se você caiu de paraquedas aqui, comece por esta seção: ela explica para que serve o QualiLab, que problemas ele ataca e como tirar bom proveito dele, para você planejar o uso antes de sair clicando.*

### Em uma frase

QualiLab é o seu **laboratório de pesquisa qualitativa em um único arquivo**: você abre um documento, seleciona um trecho e já codifica, e tem onde **experimentar** com o material (ler, visualizar, cruzar, testar ideias) e **transformar** o resultado em algo que outras pessoas possam ler e aproveitar.

### O espírito: um laboratório, não um arquivo morto

O nome não é enfeite. Laboratório é onde se **experimenta**: você levanta uma hipótese, mistura materiais, testa uma ideia, descarta o que não se sustenta e transforma o que sobra em algo útil. O QualiLab é feito para esse vaivém, não para "guardar" a análise, mas para **mexer** nela.

Por isso **Leitura**, **Gráficos** e o **Relatório Interativo (ATI)** não são acessórios pregados no fim do processo: são as bancadas do laboratório. Em **Leitura** você relê o documento inteiro com os grifos no contexto, ou junta todos os trechos de um código; em **Gráficos** você levanta e derruba hipóteses olhando frequências, cobertura e co-ocorrências; no **Relatório** você **transforma a exploração em produto**: um relatório pronto, uma página interativa, um conjunto de anotações. Exploração de um lado, produto do outro, e o caminho entre os dois curto o bastante para você ir e voltar quantas vezes precisar.

### Os problemas que ele ataca

A análise qualitativa de dados (QDA) costuma cobrar caro em três moedas. O QualiLab foi desenhado contra as três:

1. **Custo e barreira de entrada.** As ferramentas de referência (ATLAS.ti, MAXQDA, NVivo) são caras, fechadas e têm uma curva de aprendizado que consome horas *antes* de a primeira análise começar. O QualiLab é **gratuito, de código aberto (MIT) e abre direto**: sem instalação, sem servidor próprio, sem assinatura. Carregou um documento, selecionou, codificou.

2. **A planilha paralela.** Codificação temática numa ferramenta; atributos estruturados (ano, fonte, tribunal, perfil do entrevistado) numa planilha à parte. O QualiLab **integra os dois**: códigos de **trecho** (o que o texto diz) e **categorias** do documento (o que o documento é) convivem no mesmo ambiente, sem alternar de ferramenta.

3. **A evidência que fica para trás.** Um argumento qualitativo forte fica ainda mais forte quando quem lê pode **ver o material que o sustenta**, mas mostrar esse caminho sempre foi trabalhoso: preso em ferramentas caras ou espalhado por arquivos soltos. O QualiLab encurta esse caminho: codificação, categorias, memos e reconciliação ficam **explícitos e exportáveis**, e dá para publicá-los em padrões abertos (ATI / W3C Web Annotation), **na medida e no formato que você escolher**, sem depender de nenhum fornecedor.

### Para o que serve

Qualquer corpus de **texto** que você queira interpretar de forma sistemática: entrevistas e transcrições, decisões e peças judiciais, documentos de política pública, notícias, respostas abertas de survey, atas, relatórios, literatura. Funciona sozinho ou em equipe, online ou totalmente offline.

### O que uma boa pesquisa com o QualiLab quer alcançar

Pense nestes como **objetivos** que orientam o uso, não recursos, mas o que você está construindo:

- **Afirmações com lastro.** Cada ponto apoiado em trechos concretos, que você pode mostrar quando quiser dar peso ao argumento.
- **Profundidade interpretativa _e_ comparabilidade estruturada.** Memos e codificação rica capturam o sentido; categorias permitem contar, cruzar e comparar. Os dois lados da pesquisa qualitativa, no mesmo lugar.
- **Autoria explícita e acordo entre codificadores.** Em equipe, cada um codifica na sua camada e o grupo consolida um gabarito na Reconciliação: o **desacordo vira dado**, não ruído varrido para baixo do tapete.
- **Controle sobre os seus dados.** Você escolhe onde eles ficam, e sabe o que cada opção implica (veja *Dados sensíveis e responsabilidade*, abaixo).

### Transparência a serviço do seu argumento

Uma palavra sobre transparência, porque o termo é carregado. Aqui ela **não** significa prestação de contas, nem a promessa de "replicar" uma análise interpretativa: isso seria medir a pesquisa qualitativa por uma régua que não é a dela. A ideia é mais simples e mais a seu favor: **mostrar a evidência ao lado da leitura que você faz dela fortalece o que você defende.** Quando quem lê pode percorrer os trechos que sustentam um achado, o seu argumento ganha credibilidade, sem que você abra mão de uma vírgula da sua interpretação.

E sempre com as cautelas que a pesquisa qualitativa exige: o sentido é situado e construído, nem tudo pode ou deve ser exposto, e o sigilo das fontes vem antes de qualquer coisa. Por isso, no QualiLab, a transparência é **opcional, gradual e sua**: você decide o que mostrar, para quem e quando, e os trechos marcados como **censura** saem mascarados nos relatórios de transparência e no que vai para a IA (os arquivos de trabalho, como `.qualilab`, QDPX e CSV, levam o texto inteiro). A ferramenta oferece os meios; o juízo é seu.

### Dados sensíveis e responsabilidade

Antes de carregar qualquer material, decida **o quanto da ferramenta você pode usar**, porque isso depende da **sensibilidade do dado**, e não é uma escolha lateral neutra. A regra de ouro: **o material só sai do seu dispositivo se você deixar**, ao trabalhar em **nuvem** (sincroniza via Supabase), ao usar **IA remota** (vai ao provedor que você escolher) ou ao **publicar** um relatório. Nos modos **arquivo** e **rascunho**, e com a **IA local**, nada sai do seu computador.

> **Regra prática (safe-by-default):** na dúvida, trate o material como mais sensível. Dado **público ou sintético** libera tudo; dado **sensível** pede o modo arquivo e, se usar IA, a **sua própria** chave (de preferência paga/institucional) com a censura conferida; dado **vedado** (comitê de ética que proíbe saída, saúde identificável, segredo de justiça) fica **offline**, sem nuvem e sem IA remota. E lembre: a **censura mascara só o que você marcou à mão** (não é anonimização automática) e **anonimizar** nas exportações apenas omite a autoria. A **matriz de decisão completa** e o que a censura **não** faz estão na [seção 16](#16-salvamento-backup-e-modos-de-armazenamento). Leia antes de escolher onde salvar.

> **Aviso legal.** O QualiLab é um projeto **pessoal**, distribuído sob licença **MIT, sem qualquer garantia**. Não representa posição nem implica responsabilidade de qualquer instituição (incluindo a FGV). O autor não se responsabiliza por perda de dados, vazamento ou uso indevido. Use por sua conta e risco, com as cautelas éticas e legais que a sua pesquisa exige.

### Como planejar o uso (um roteiro mínimo)

1. **Declare o objetivo** da pesquisa num **memo de projeto** ([seção 11](#11-memos)). Ele orienta a codificação. Para orientar a IA, escreva o **Memo para a IA** (ou marque o memo do projeto no ⚙ Configurar Prompt).
2. **Escolha onde os dados ficam** ([seção 16](#16-salvamento-backup-e-modos-de-armazenamento)) conforme a sensibilidade do material e se há equipe (releia *Dados sensíveis e responsabilidade*, acima).
3. **Escolha o tipo de projeto**, individual ou coletivo ([seção 2](#2-começando)).
4. **Traga os documentos** e preencha as **categorias** que vai querer comparar depois ([seções 4](#4-documentos) e [6](#6-categorias-atributos-do-documento)).
5. **Codifique**, deixe os códigos emergirem (indutivo) ou siga um esquema prévio; registre decisões em memos ([seção 5](#5-codificação-de-trechos)).
6. **Reconcilie** (em equipe) ou revise (sozinho) ([seção 8](#8-reconciliação)).
7. **Experimente e publique**, explore em Leitura e Gráficos e transforme em produto pelo Relatório ([seções 9](#9-leitura)–[12](#12-relatório)).

### Como o QualiLab foi feito (e o que esperar)

Vale ser honesto sobre a origem da ferramenta. O QualiLab foi escrito, **em sua maior parte, com o [Claude Code](https://claude.com/claude-code)** (a IA de programação da Anthropic), **guiado pelo autor** a partir de problemas reais encontrados na própria prática de pesquisa e no diálogo com a comunidade e a literatura de métodos qualitativos. Em parte, o projeto é ele mesmo um experimento sobre uma pergunta: **até onde dá para transformar uma IA guiada numa ferramenta de pesquisa?**

Na prática, o QualiLab está em desenvolvimento ativo: recebe melhorias constantes e, como todo software nessa fase, pode apresentar erros. Salve o seu trabalho com frequência ([seção 16](#16-salvamento-backup-e-modos-de-armazenamento)) e, se encontrar um problema ou tiver uma ideia, relate em [github.com/LuizPF42/QualiLab](https://github.com/LuizPF42/QualiLab/issues). Esse retorno é parte de como a ferramenta evolui.

### Uma palavra sobre a IA dentro do QualiLab

Coerente com o que foi dito acima, o QualiLab incorpora IA como **assistente, nunca como substituta do julgamento do pesquisador**, sob três regras inegociáveis. **Opt-in:** a IA fica desligada por padrão; nada é enviado a um modelo sem você pedir, análise a análise. **Transparência:** você pode ver o prompt exato, a IA devolve **propostas** que você aprova ou recusa uma a uma, e ela é obrigada a **citar a fonte** (trecho e documento) de cada observação. **Controle:** trechos marcados como censura são mascarados antes de qualquer envio, e você usa a **sua própria** chave e modelo (ou um modelo local, via Ollama). A IA acelera leitura e organização; a interpretação e a decisão continuam suas. Detalhes na [seção 17](#17-codificar-e-analisar-com-ia).

---

## 1. Conceitos fundamentais

Antes de clicar em qualquer botão, vale entender cinco ideias. Elas se repetem em todas as telas.

### Documento
Um texto a ser analisado: uma entrevista, uma decisão judicial, um artigo, uma transcrição. Você importa (`.txt`, `.md`, `.docx`, `.pdf`) ou cola o texto direto. Cada linha de uma planilha (`.csv`/`.xlsx`) também pode virar um documento.

### Código
Um rótulo que você aplica a **trechos** do texto ("este parágrafo fala de *acesso à justiça*"). Códigos são **hierárquicos**: um código pode conter subcódigos, e estes podem conter os seus. A **cor** vem da família (o matiz) e a **tonalidade** indica a profundidade. É a codificação temática clássica de QDA.

### Código e família: uma regra só

> **Um código ou agrupa outros códigos, ou recebe trechos. Nunca as duas coisas.**

Quem tem subcódigos é uma **família**: ela organiza, e por isso não recebe trechos diretamente. Quem não tem subcódigos recebe trechos — seja um código de **Hierarquia 0** (solto no topo) ou um **subcódigo** dentro de uma família. Na árvore isso é visível: a família aparece com o quadradinho de cor **vazado**, só o contorno; quem recebe trechos aparece **preenchido**. No Mapa, a mesma coisa com as bolhas.

**Por que essa regra existe.** Sem ela, um código pode acabar sendo as duas coisas ao mesmo tempo — ter subcódigos *e* trechos próprios —, e aí toda contagem fica ambígua: quando a família mostra "23", são os trechos dela, os dos filhos, ou a soma? Pior, a mesma pergunta atinge a análise: ao comparar "Riscos" com "Adoção", você está comparando conjuntos que não são do mesmo tipo. É por isso que o ATLAS.ti e o QualCoder também separam as duas coisas, e o argumento deles é **metodológico**, não técnico.

No QualiLab a família mostra a **soma dos subcódigos** (o número inclui os filhos; o tooltip avisa). Assim ela continua dizendo quanto aquele tema pesa no material, sem ter trechos próprios.

**Você não precisa decidir nada disso na frente.** Crie códigos à vontade enquanto lê; um código novo nasce simples e recebe trechos. A família aparece **quando você decide subdividir**: no instante em que um código ganha o primeiro subcódigo, ele vira família — e, se já tiver trechos próprios, o QualiLab pergunta ali mesmo para onde eles vão (veja [5.1](#51-criar-códigos) e [7.2](#72-códigos-reorganização-em-lote)). Nada é movido sem você ver.

> **Sobre a profundidade.** O QualiLab permite quantos níveis você quiser (`Adoção ▸ Ganhos ▸ Aceleração`). A literatura recomenda parcimônia: Bazeley sugere algo como 10 a 25 famílias no topo e **2 a 3 níveis** no total. Mais fundo que isso e os códigos tendem a se duplicar nos níveis baixos, o que atrapalha justamente a comparação que a codificação deveria permitir.

### Categoria (atributo do documento)
Diferente do código: a categoria descreve o **documento inteiro**, não um trecho. "Ano", "Tribunal", "Tipo de fonte", "Gênero do entrevistado". É o que normalmente vira coluna numa planilha paralela; aqui fica integrado. Há sete tipos (Texto Fechado, Texto Aberto, Número, Data, Sim/Não, Múltipla Escolha, Caixa de Seleção).

> **Código × Categoria, em uma frase:** *código* marca um **pedaço** do texto; *categoria* responde uma pergunta sobre o **documento todo**.

> **Se você vem de outra ferramenta, atenção à palavra "categoria".** Ela é um falso amigo. Aqui significa **atributo do documento**; em duas das ferramentas mais usadas significa o **oposto**: um agrupador de códigos.

| No QualiLab | MAXQDA | NVivo | QualCoder | ATLAS.ti |
|---|---|---|---|---|
| **categoria** (atributo do documento) | variável de documento | atributo (numa classificação de caso) | atributo | *não existe*; vira **grupo de documentos** |
| **família** (código com subcódigos) | código e subcódigos | nó-pai e nós-filhos | **categoria** | **categoria** |

O ATLAS.ti é o único dos quatro que não tem atributo de documento: o manual dele recomenda usar **grupos de documentos** no lugar ("document groups can be regarded as attributes or variables"). É por isso que, ao exportar para ele, cada valor de categoria vira um grupo separado, e uma categoria de texto livre acaba gerando um grupo por documento. Não é um defeito da exportação: é a única representação que o modelo dele admite.

Na **volta** o caminho é o mesmo, invertido: ao importar um `.qdpx`, cada **grupo de documentos** vira valor de uma categoria do tipo *Caixa de Seleção* (um documento pode estar em vários grupos, e todos aparecem). Quando o grupo tem nome no formato `Categoria::Valor`, a categoria original é reconstruída com o nome dela. Já **grupo de códigos não vira família**, porque aqui a família é definida pela hierarquia do próprio código: o resumo do import lista pelo nome os grupos de códigos que ficaram de fora, para você recriá-los como subcódigos se quiser.

### Camadas e autoria
Toda codificação e toda resposta de categoria registra **quem** fez. Há duas camadas:

- **Individual**: o trabalho de cada pesquisador, separado.
- **Final (gabarito)**: a versão consolidada da equipe.

Em **projeto individual**, tudo já vai direto para o gabarito. Em **projeto coletivo**, cada um trabalha na sua camada individual e a equipe consolida o gabarito na tela de **Reconciliação**.

### Papéis (projeto coletivo)
- **Admin**: define o esquema de categorias, edita o gabarito, gerencia membros, define as cores de família e a **censura**, edita o **texto** dos documentos, **importa** material e faz as operações **estruturais e destrutivas**: **excluir** documentos ou códigos e **mesclar** códigos (que afetam o trabalho de toda a equipe).
- **Membro**: codifica na sua camada, preenche as próprias respostas de categoria, **adiciona documentos**, **cria e renomeia** códigos, edita o **verbete** deles, escreve memos e usa os painéis de IA (quando o projeto tem IA).
- **Somente leitura**: lê o projeto inteiro — documentos, códigos, as codificações da equipe, categorias, gráficos, Reconciliação e Relatório — e **escreve memos**. Não codifica, não responde categoria, não mexe no esquema, não envia documento e não importa; as telas de IA não aparecem para ele. É o papel do **orientador**, do **parecerista** ou do colega a quem você pede uma segunda leitura: a opinião dele volta para a equipe pelos memos, dentro do projeto. As restrições de **codificação cega** e de **distribuição** continuam valendo para ele como valem para um membro.

> Esses são os valores **padrão**. Num projeto coletivo, quem cria decide item a item o que membro e somente leitura podem fazer, e o desenho do estudo (como a codificação cega): veja [O que cada papel pode fazer](#o-que-cada-papel-pode-fazer-decidido-na-criação).

> **Como atribuir:** em **Projeto ▸ Membros & administradores**, o admin clica em **tornar somente leitura** na linha da pessoa (e em **devolver a codificação** para desfazer). Ela entra no projeto com o mesmo código de acesso de sempre. O projeto nunca fica sem admin: o botão recusa rebaixar o último que existe. E a **configuração do estudo** — as instruções da IA, a postura, os prompts salvos e as palavras ignoradas na nuvem — é guardada como memo mas **não** é comentário: fica com quem coordena.

> Essas restrições são impostas pelo **servidor**, não apenas escondidas na interface: um membro não consegue (nem por chamada direta à API) escrever no gabarito, excluir documentos/códigos, editar o texto compartilhado, remover a censura de um código ou importar. Essas ações exigem o papel de admin.

> Onde os dados ficam (nuvem, navegador ou arquivo no disco) é uma escolha **separada** do tipo de projeto. Veja a [seção 16](#16-salvamento-backup-e-modos-de-armazenamento).

---

## 2. Começando

> **Antes de carregar material, uma escolha que não se desfaz de graça: onde os seus dados vão ficar.** Em resumo: **arquivo** e **rascunho** ficam no seu dispositivo e não saem dele; a **nuvem** sincroniza entre pessoas e aparelhos, e por isso o conteúdo passa a ser legível por quem administra o banco. A matriz completa, por sensibilidade do material, está na [seção 16](#16-salvamento-backup-e-modos-de-armazenamento) — e a regra é **na dúvida, trate o material como mais sensível**.

### 2.1. Como acessar

| Forma | Como | Quando usar |
|---|---|---|
| **Online** | Abra [luizpf42.github.io/QualiLab](https://luizpf42.github.io/QualiLab) | O caminho normal |
| **Instalado (offline)** | [Instale como aplicativo](#instalar-como-aplicativo-e-abrir-sem-internet) — no Windows, **pela Microsoft Store** | Abrir sem internet, janela própria, duplo clique no `.qualilab` |
| **Arquivo único** | [Baixe o `index.html`](https://github.com/LuizPF42/QualiLab/releases/download/alpha/index.html) e dê duplo clique | Sem internet e sem instalar nada; dados sensíveis |

Ao baixar o arquivo único, ele abre direto no navegador (`file://`) sem precisar de servidor, e abre sem internet. Só quando você usa PDF, DOCX, planilha, OCR ou busca semântica ele baixa a biblioteca correspondente (o navegador costuma guardá-la em cache). (Se a sua política de navegador bloquear, sirva com `python -m http.server 8000` na pasta do arquivo.)

> **Chrome ou Edge** são recomendados: só neles funciona o **modo Arquivo local** (salvar um `.qualilab` visível no disco) e o **backup automático em pasta**. Firefox e Safari funcionam em **nuvem** ou **rascunho** (`localStorage`); só o modo arquivo fica indisponível neles.

### 2.2. A tela de entrada

![A tela de entrada do QualiLab numa primeira visita: a pergunta "Com quem você vai trabalhar?" e as duas portas, Sozinho, neste computador (Novo arquivo e Abrir arquivo existente) e Com meu grupo (Entrar e Criar minha nuvem), com "Só testar (rascunho)" e "Conectar à nuvem pública (deprecado)" logo abaixo.](manual-img/01-welcome.png)

A primeira tela pergunta **Com quem você vai trabalhar?** e oferece duas portas:

1. **Sozinho, neste computador**:
   - **Novo arquivo**: cria um projeto salvo como arquivo `.qualilab` no seu disco (Chrome/Edge): portátil, offline, sem nuvem. Ideal para dados sensíveis. Na primeira vez, uma dica explica como usar o mesmo arquivo em mais de um computador; **Escolher onde salvar** segue adiante.
   - **Abrir arquivo existente**: reabre um `.qualilab` do seu disco.
2. **Com meu grupo**:
   - **Entrar**: para quem já tem conta na nuvem do grupo, ou recebeu dos colegas o nome curto dela. Veja **O painel Entrar**, abaixo.
   - **Criar minha nuvem**: abre um assistente que monta **um servidor só do seu grupo**, numa conta grátis do Supabase que é de vocês, para trabalho colaborativo e sincronizado entre dispositivos. Depois que você autoriza no supabase.com, o assistente faz a montagem sozinho, e a nuvem ganha um **nome curto**, que os colegas digitam para encontrá-la. O passo a passo, o caminho à mão e a manutenção estão em [2.4](#24-criar-a-nuvem-do-seu-grupo-supabase).

Logo abaixo das portas, **Só testar (rascunho)** abre na hora um projeto de **rascunho** neste navegador, sem configurar nada. É efêmero (some se você limpar os dados do site), bom para experimentar; migre para arquivo ou nuvem quando quiser (um clique no hub do projeto).

**Criou uma conta? O passo seguinte é um código.** Ao criar a conta, o QualiLab manda um **código por e-mail** e abre a tela **"Confirme seu cadastro"**: digite ali **todos os números** do código e clique em **Confirmar e entrar**. Não há link para clicar no e-mail, e isso é de propósito — filtros de segurança de caixas corporativas costumam abrir os links sozinhos e queimá-los antes de você, o que dava "link inválido ou expirado" em quem nunca tinha clicado. O código **vale por uma hora**. Se ele não chegar, veja o **spam** e use **Reenviar código**; tendo reenviado, vale o do e-mail **mais recente** (o anterior deixa de valer). Se a sua conta já estava confirmada, **"Já confirmei — quero entrar"** volta ao login. Numa nuvem privada isso depende de como ela foi configurada: sem a confirmação por e-mail, a conta entra direto, sem código.

Ao criar um projeto (rascunho, arquivo ou nuvem), o QualiLab pergunta se ele terá **recursos de IA**: **Sem IA** (o padrão: as telas de IA não aparecem, e a Auto-codificação fica só com a Repetir Codificação, que não usa IA) ou **Ativar IA**. Dá para mudar depois ([17.7](#177-desligar-a-ia-neste-projeto)).

Quando o navegador permite instalar, a tela de entrada mostra também **Instalar o QualiLab** (no Windows com Chrome, em destaque **Instalar pelo Edge**): veja [Instalar como aplicativo](#instalar-como-aplicativo-e-abrir-sem-internet).

A interface segue o primeiro idioma suportado nas preferências do navegador: português, espanhol ou inglês (inglês também é o padrão quando nenhum é suportado); troque em **Minha conta ▸ Idioma** ([seção 14](#idioma-da-interface)).

No fim da tela fica **Conectar à nuvem pública (deprecado)**: leva ao **login** na nuvem pública do QualiLab (**Continuar com Google**, ou e-mail e senha; ou **Criar conta** na mesma tela, informe um **nome de exibição**, e-mail e senha de no mínimo 6 caracteres). Há **Esqueci minha senha** para redefinir por e-mail, **Conectar a uma nuvem privada** para ir ao assistente, e **← Voltar** retorna à tela de entrada. Essa nuvem continua funcionando, mas deixou de ser o caminho recomendado: logo abaixo do botão, o link **Dados visíveis para o desenvolvedor** lembra que ali o conteúdo fica **visível para quem administra o banco**. Vale ler a [seção 16](#16-salvamento-backup-e-modos-de-armazenamento) antes de subir material sensível.

**O painel Entrar.** Clicar em **Entrar** troca as portas pelo formulário de login, sem abrir outra janela. Escolha a **Nuvem** na lista (as que este navegador já usou) ou **Outra nuvem…**, para digitar o nome curto que o grupo passou; depois o e-mail e a senha da sua conta lá, e **Entrar**. Logo abaixo ficam **Primeira vez nesta nuvem? Criar conta** e **Esqueci a senha**, e o **×** ao lado de uma nuvem a esquece neste navegador. A lista guarda só o endereço, a chave pública e o nome curto, nunca o seu e-mail ou a sua senha. Embaixo do formulário, **Sem o nome curto? Conectar pelo endereço e chave** abre o assistente no passo **Endereço e chave**, e **O grupo ainda não tem nuvem? Criar a nuvem do meu grupo** abre o assistente de criação. **Voltar** traz as portas de volta. O caminho mais curto para um colega continua sendo o **Link para a equipe**: quem criou a nuvem o copia na tela de entrada e manda aos colegas, e quem abre o link confirma o servidor em **Conferir e conectar**. O link de um convite (**copiar link**, na [seção 13](#13-colaboração)) leva o servidor junto.

**Continuar de onde parou.** Depois que você usa o QualiLab neste navegador, a tela de entrada abre com uma faixa em cima: o arquivo da última sessão (**Reabrir**; o navegador pede permissão para abrir) e as nuvens que este navegador já usou (**Entrar**, que abre o painel Entrar com aquela nuvem escolhida). As portas ficam logo abaixo, em **Ou comece algo novo**. Numa primeira visita a faixa não existe, e por isso ela não aparece na imagem acima. Conectado a uma nuvem privada, o fim da tela mostra **Conferir servidor** e **Link para a equipe**.

> Um projeto em nuvem ou arquivo já aberto **reabre na próxima vez**; se o navegador pedir de novo a permissão do arquivo, o arquivo aparece em **Continuar de onde parou**, e um clique em **Reabrir** basta.

### 2.3. Escolher / criar um projeto

Depois do login aparece **"Meus projetos"**:

- **Abrir um projeto existente**: clique nele na lista, ou em **abrir**.
- **Criar projeto**:
  1. Confirme o **seu nome de exibição**.
  2. Digite o **nome do projeto**.
  3. Escolha o tipo: **Projeto Individual** (uso solo, tudo vai direto pro gabarito, sem reconciliação) ou **Projeto Coletivo** (vários pesquisadores, com reconciliação).
  4. Decida os **Recursos de IA**: o projeto nasce **Sem IA** (veja [17.7](#177-desligar-a-ia-neste-projeto)).
  5. *(Coletivo)* Escolha o **tipo de estudo** (equipe aberta, confiabilidade entre codificadores, dividir o corpus, painel de juízes) e ajuste a matriz **O que cada papel pode fazer**. Decida antes de convidar ([seção 13](#o-que-cada-papel-pode-fazer-decidido-na-criação)).
  6. Clique em **Criar**. No coletivo, o hub do projeto abre em seguida, já nos convites.
- **Entrar com código**: para participar de um projeto coletivo de outra pessoa, cole o **código de acesso** ou de **convite** (10 caracteres, ex.: `9F2A1C7B40`) e clique em **Entrar**.
- **Arquivo local** (Chrome/Edge): **Novo arquivo…** cria um `.qualilab` no disco; **Abrir arquivo…** reabre um existente. Ideal para dados sensíveis (sem nuvem, sem rede). **Em mais de um computador:** salve o arquivo na pasta do Google Drive ou do OneDrive, com o programa deles instalado nos dois computadores. Feche o projeto em um e espere sincronizar antes de abrir no outro, porque com os dois abertos um pode sobrescrever o trabalho do outro. Nessa pasta o arquivo vai para a nuvem do serviço, então confira antes se a sua instituição permite, se o material for sensível.

> O tipo do projeto pode ser mudado depois (admin). Converter **Coletivo → Individual é irreversível**: colapsa todas as codificações num único autor e mantém só o gabarito das categorias.

### 2.4. Criar a nuvem do seu grupo (Supabase)

Para trabalhar em equipe, o QualiLab precisa de um servidor onde os projetos fiquem e sincronizem. Esse servidor é **do seu grupo**: um projeto [Supabase](https://supabase.com) (banco de dados com login) numa conta de alguém do grupo, no plano grátis. O banco é de vocês, as chaves ficam com quem vocês autorizarem, e o material não passa pelo autor do QualiLab. A nuvem pública, que servia a todos, **será desativada em 31/12/2026** (veja [Levar um projeto da nuvem pública para a do grupo](#levar-um-projeto-da-nuvem-pública-para-a-do-grupo)).

Uma pessoa do grupo faz isto **uma vez**, normalmente quem coordena; os colegas só entram ([Trazer a equipe](#trazer-a-equipe)). Há dois caminhos:

- **Pelo assistente**, o caminho normal: o QualiLab cria o servidor na sua conta do Supabase depois que você autoriza no supabase.com. Leva uns dez minutos na primeira vez, contando a criação da conta.
- **À mão**: você cria o projeto no painel do Supabase e o assistente guia os cinco passos. Serve a quem já tem um servidor, a quem prefere não autorizar o QualiLab na própria conta e a quem usa uma cópia própria do app.

> **A nuvem do grupo não muda o que vale para material sensível.** O conteúdo fica legível para quem administra o projeto no Supabase e para a empresa Supabase, que o hospeda; não há criptografia ponta a ponta ([seção 16](#modo-nuvem-supabase-o-que-é-e-como-os-dados-ficam-protegidos-ou-não)). Para material vedado, o modo arquivo continua sendo a resposta.

#### Criar pelo assistente

1. Na tela de entrada, em **Com meu grupo**, clique em **Criar minha nuvem**.

   ![A janela "Criar a nuvem do seu grupo": o campo Nome curto da nuvem (preenchido com labdados-exemplo) e a Região (São Paulo), a explicação do nome curto, a pergunta "Você já usa o Supabase?" com os botões "Não, é a primeira vez" e "Sim, já uso", as seções recolhidas "O que é grátis, e o que não é" e "Quem vê o quê", e no pé "Já tenho um servidor, ou prefiro configurar à mão".](manual-img/20-nuvem-criar.png)

2. Dê um **Nome curto da nuvem** e escolha a **Região**. O nome curto é o que você e os colegas vão digitar para achar a nuvem em outro computador: de 3 a 40 letras sem acento, números ou hífen (maiúsculas e espaços viram minúsculas e hífen enquanto você digita). Ele também vira o nome do projeto no painel do Supabase. **Use o nome do grupo, não o de uma pessoa**: os nomes ficam num cadastro aberto, ao lado do endereço e da chave pública de cada nuvem. Na região, **São Paulo** fica perto de quem usa no Brasil e mantém os dados hospedados no país, o que pode pesar numa avaliação de comitê de ética; há também Virgínia (EUA) e Frankfurt (Alemanha).
3. Responda **Você já usa o Supabase?**. O Supabase só deixa autorizar o QualiLab numa conta que já tenha uma **organização** (a pasta em que ele guarda os projetos):
   - **Não, é a primeira vez**: um guia de quatro telas mostra, com a imagem de cada uma, o que fazer no supabase.com, numa **outra aba**: criar a conta (com GitHub, com ChatGPT, ou com e-mail e senha, confirmando pelo link que o Supabase manda) e criar a organização (**Create organization**, com **Plan** em **Free - $0/month**, que não pede cartão). Quando aparecer a tela **Create a new project**, pare: quem cria o projeto é o QualiLab. Feche as abas do Supabase, volte à do QualiLab e clique em **Próximo**.
   - **Sim, já uso**: vai direto à autorização.

   Se o nome curto já for de outra nuvem, o aviso aparece aqui, antes de você ir ao supabase.com.

   ![O guia do assistente no passo 3 de 5, "Crie a organização": o texto diz o que preencher em Name, Type e Plan, e a imagem da tela "Create a new organization" do Supabase mostra o botão Create organization contornado em vermelho. Embaixo, os botões Voltar e Próximo.](manual-img/21-nuvem-guia.png)

4. Clique em **Autorizar no supabase.com**. Na mesma aba abre a tela **Authorize QualiLab** do Supabase (se ele pedir, entre com a sua conta de lá). Confira em **ORGANIZATION** a organização em que o servidor vai nascer, leia em **PERMISSIONS** o que o QualiLab poderá fazer nela e clique em **Authorize QualiLab**. Apareceu **No organizations found**? A conta ainda não tem organização: clique em **Create an organization**, confira o plano Free, e o Supabase volta sozinho à autorização.

   ![O passo 5 de 5, "Autorize o QualiLab": o texto explica ORGANIZATION e PERMISSIONS, a imagem mostra a tela "Authorize QualiLab" do Supabase com o botão de autorizar contornado em vermelho, e embaixo ficam o botão "Autorizar no supabase.com" e a ajuda recolhida para quando aparece "No organizations found".](manual-img/22-nuvem-autorizar.png)

5. O Supabase traz você de volta e o QualiLab faz o resto, marcando cada etapa: recebe a autorização, escolhe a organização (se a conta tiver mais de uma, pergunta em qual), cria o projeto, espera o servidor ficar pronto (uns dois minutos), monta o banco, configura o login, busca a chave pública e registra o nome curto. Deixe a aba aberta.
6. A tela final diz **A nuvem do seu grupo está pronta** e mostra o **nome curto** e o **link** da nuvem. Guarde os dois: este navegador já lembra da nuvem, mas em outro computador é por eles que você volta a ela. **Mandar para o meu e-mail** monta a mensagem no seu programa de e-mail; **Baixar arquivo com o endereço** salva um `.txt` com o nome, o link e a **senha de emergência do banco**. O Supabase exige essa senha ao criar o projeto: o QualiLab a criou, mostra só agora (em **Senha de emergência do banco**) e não guarda cópia. O app não precisa dela; ela serve para emergências e para quem um dia administrar o banco diretamente. Guarde o arquivo num lugar seguro. **Conferência técnica** mostra o que o app conferiu no servidor novo.

   ![A tela final da criação: "A nuvem do seu grupo está pronta", o lembrete de que falta criar a conta, o bloco "Guarde o endereço da sua nuvem" com o nome curto labdados-exemplo e o link da nuvem (cada um com Copiar), os botões "Mandar para o meu e-mail" e "Baixar arquivo com o endereço", o botão principal "Entrar e criar minha conta" e, recolhidas, a senha de emergência do banco e a conferência técnica.](manual-img/23-nuvem-pronta.png)

7. Clique em **Entrar e criar minha conta**. A página recarrega já na nuvem nova, e a tela de entrada oferece **Criar minha conta**: a conta mora nesse servidor, e a primeira é a sua, de quem coordena. Depois é criar o projeto (como em 2.3, acima) e chamar a equipe.

**Quem vê o quê.** A autorização dá ao QualiLab, enquanto o servidor é criado, o poder de criar e configurar um projeto na organização que você escolheu. As chamadas passam por uma função do QualiLab, que fala com o Supabase em seu nome e **não guarda nada**; as chaves secretas do projeto novo nunca saem dela. Os dados da pesquisa **nunca passam por ela**: vão do navegador direto para o servidor do grupo. O código da função é aberto e está no [repositório](https://github.com/LuizPF42/QualiLab/tree/main/supabase/functions/server-setup).

**Uma consequência que vale saber.** A nuvem criada pelo assistente **não confirma o e-mail no cadastro**: quem tem o endereço da nuvem cria conta na hora, sem código. É de propósito: o servidor de e-mail embutido do Supabase manda uns dois e-mails por hora, e os filtros das caixas institucionais queimam os links de confirmação antes de a pessoa clicar. Para um grupo fechado isso basta, porque **ninguém vê projeto nenhum sem o código de convite**. O preço é que ninguém comprova ser dono do e-mail que digitou, então um [convite travado num e-mail](#convite-com-papel-fixo) protege menos do que parece. Para fechar a porta depois que a equipe entrou, veja [Manutenção e limites do plano gratuito](#manutenção-e-limites-do-plano-gratuito).

**Se algo der errado**, a tela diz o que houve e oferece **Tentar de novo**, que volta ao começo:

- **A autorização não foi concedida**: nada foi criado.
- **A volta do supabase.com chegou numa aba diferente** (costuma acontecer quando a confirmação do e-mail do Supabase abre outra aba): nada foi criado, e a conta e a organização continuam lá. Na aba do QualiLab, tente de novo, responda **Sim, já uso** e autorize.
- **A conta grátis já tem dois projetos ativos**, o máximo do plano: pause ou apague um no painel do Supabase e tente de novo.
- **O servidor está demorando mais que o normal**: espere alguns minutos e tente de novo; o projeto já criado aparece no painel.
- **A criação parou depois de criar o projeto**: a tela diz qual é. Termine pelo caminho à mão, ou apague-o no painel e comece de novo.
- **O nome curto foi registrado por outra nuvem no meio-tempo**: a nuvem está pronta; escolha outro nome, ou siga sem ele.

#### Montar à mão

Na primeira tela do assistente, **Já tenho um servidor, ou prefiro configurar à mão** abre os cinco passos (e **Voltar à criação automática** volta). Cada passo tem botões que abrem a página certa do painel do Supabase. O painel está em inglês, e este manual cita os nomes como aparecem lá; se um botão mudar de lugar, procure pelo nome.

![O caminho à mão, no passo "4. Login": no alto, as abas 1. Criar, 2. Endereço e chave, 3. Banco, 4. Login e 5. Conferir; embaixo, o endereço para a "Site URL" (https://luizpf42.github.io/QualiLab/) e o para as "Redirect URLs" (o mesmo, terminado em **), cada um com Copiar, os botões que abrem as páginas do painel, a explicação da confirmação de cadastro por e-mail e o modelo "Confirm signup" com o código, pronto para colar.](manual-img/24-nuvem-manual.png)

1. **Criar.** Crie a conta no Supabase, uma organização no plano **Free** e um projeto novo (**New project**). Em **Region**, escolha **South America (São Paulo)**. O Supabase pede uma **Database password**: gere uma e guarde com quem administra o servidor (o QualiLab não a usa). Em **Security**, deixe as opções como vêm: o **Enable Data API** precisa ficar ligado.
2. **Endereço e chave.** O endereço é a **Project URL** (`https://<código>.supabase.co`), que aparece no painel do projeto, logo abaixo do nome. A chave fica em **Project Settings → API Keys**: use a chave **pública**, a **anon public** ou a **publishable**. **Nunca** a **service_role** nem a **secret**: elas passam por cima de todas as regras de acesso, e o assistente as recusa. A chave pública pode circular pela equipe: ela vai em toda página que fala com o servidor, e quem protege os dados são as contas e as regras de acesso que o banco instala.
3. **Banco.** Clique em **Copiar o schema.sql** e em **Abrir o editor de SQL**; cole tudo e clique em **Run**. O Supabase avisa **Potential issues detected**, porque o script tem comandos de apagar: é esperado (eles existem para o script poder rodar de novo sem duplicar nada, e num projeto novo não há o que apagar), então clique em **Run query**. **Success. No rows returned** é o resultado certo.
4. **Login.** Em **Authentication → URL Configuration**, ponha em **Site URL** e em **Redirect URLs** os dois endereços que o assistente mostra, com **Copiar** ao lado. É para lá que voltam o link de "esqueci minha senha" e o login com Google; sem eles, o Supabase manda a pessoa para `localhost:3000`, que não abre nada. Depois decida a **confirmação de cadastro por e-mail**:
   - **Desligar**, o mais simples para um grupo fechado: desligue **Confirm email** em **Authentication → Sign In / Providers → Email**. A conta entra direto, sem código, com a mesma consequência da nuvem criada pelo assistente.
   - **Manter**: o QualiLab pede um **código digitado**, não um link, então o modelo de e-mail **Confirm signup** precisa trazer o código (`{{ .Token }}`; o assistente mostra um modelo pronto para colar). Para editar o modelo, o Supabase exige um **servidor de e-mail próprio (SMTP)**, em **Authentication → Emails → SMTP Settings**. Qualquer serviço com SMTP serve, e o Brevo dispensa domínio próprio. Sem SMTP próprio, o projeto inteiro manda uns dois e-mails por hora.

   O login com Google é opcional (**Sign In / Providers → Google**, com um cadastro no Google Cloud).
5. **Conferir.** **Conferir agora** consulta o servidor com a chave pública, sem entrar em conta nenhuma, e lista o que achou: se ele responde e aceita a chave, se o banco está na versão que o app espera, se existem os depósitos de arquivos (PDFs e espelhos), se as atualizações ao vivo estão ligadas e como está o login. Corrija o que vier com ✗ e confira de novo. Com tudo certo, clique em **Conectar a este servidor**; o **link para a equipe** aparece logo abaixo.

#### Trazer a equipe

Cada pessoa cria a **própria conta** na nuvem do grupo (a conta da nuvem pública não vale lá) e entra no projeto pelo convite. Um colega chega ao servidor de três jeitos, e nenhum deles leva senha, só o endereço e a chave pública:

- **Pelo nome curto.** Na tela de entrada, em **Com meu grupo → Entrar**, escolha **Outra nuvem…** e digite o nome. Na primeira vez em que um nome leva a uma nuvem que este navegador não conhece, o app mostra o **endereço** antes de pedir a senha: confira com quem passou o nome e clique em **É esta, continuar**. Um nome curto é um atalho, não uma garantia de quem é a nuvem, porque qualquer pessoa pode registrar um nome livre.
- **Pelo link da nuvem**, o da tela final ou o de **Link para a equipe**, no fim da tela de entrada: quem abre vê para que servidor ele aponta e confirma em **Conferir e conectar**. O link nunca troca de servidor sozinho, e o app recusa link que traga a chave secreta.
- **Pelo link do convite** (**copiar link**, na [seção 13](#convite-com-papel-fixo)): leva o servidor e o código do projeto juntos, e depois de criar a conta a pessoa já cai em **Entrar no projeto**.

![O painel Entrar, aberto na tela de entrada: a nuvem labdados-exemplo escolhida na lista (com o endereço dela e o × para esquecê-la), a opção "Outra nuvem…", os campos de e-mail e senha, o botão Entrar, "Primeira vez nesta nuvem? Criar conta" e "Esqueci a senha"; embaixo, "Conectar pelo endereço e chave", "Criar a nuvem do meu grupo" e "Conectar à nuvem pública (deprecado)".](manual-img/25-entrar.png)

Depois da primeira vez, a nuvem fica na lista do painel **Entrar** e em **Continuar de onde parou** ([2.2](#22-a-tela-de-entrada)). A lista guarda só o endereço, a chave pública e o nome curto, nunca o e-mail; o **×** ao lado de uma nuvem a esquece neste navegador.

#### Manter o servidor em dia

Algumas versões do QualiLab mudam o banco, e o CHANGELOG avisa quando. Ao entrar numa nuvem do grupo, o app confere a versão do banco; se o servidor estiver atrás desta versão do QualiLab, a tela de entrada mostra um aviso e a barra de status mostra **servidor desatualizado**. Até a atualização, algumas funções podem falhar.

![A tela de entrada conectada a uma nuvem do grupo, com o aviso de que o servidor está na versão 2 do banco e o app precisa da 3, e por cima a janela "Atualizar o servidor do grupo": o que a atualização faz, quem pode fazê-la, o botão "Atualizar pelo supabase.com" e, recolhido, "Prefiro fazer à mão".](manual-img/26-servidor-desatualizado.png)

**Atualizar o servidor** abre a janela da atualização:

- **Atualizar pelo supabase.com** pede de novo a autorização no Supabase e instala no servidor a estrutura do banco desta versão (tabelas, regras de acesso e funções). Os projetos e os dados ficam. A atualização roda inteira ou não roda: se o banco recusar, o servidor fica como estava. Leva alguns segundos. Só funciona para quem tem a conta do Supabase que alcança o projeto, normalmente quem criou a nuvem; para os demais, nada é tocado.
- **Prefiro fazer à mão**: copie o `schema.sql` desta versão, rode no editor de SQL do projeto, como no passo **Banco**, e clique em **Conferir de novo**. Rodar o `schema.sql` outra vez é seguro: ele acrescenta o que falta sem apagar projetos nem dados.

Um servidor **mais novo** que o app nunca aparece como desatualizado; nesse caso, recarregue a página para pegar a versão atual do QualiLab.

#### Manutenção e limites do plano gratuito

Com a nuvem própria, a manutenção passa a ser do grupo:

- **Pausa por inatividade.** O plano grátis pausa o projeto depois de uma semana sem uso. Nada se perde: quem tem a conta reativa com um clique (**Restore project**) no painel do Supabase. Enquanto o projeto está pausado, o app diz que o servidor não respondeu.
- **Tamanho.** 500 MB de banco e 1 GB de arquivos (os PDFs originais, que só sobem quando a equipe consente). O uso aparece na página da organização, no Supabase. Projeto muito grande pode pedir um plano pago, ou o modo arquivo, que não tem esse teto.
- **Dois projetos ativos por conta grátis.** Para criar um terceiro, pause ou apague um, ou use outra conta.
- **Cópias de segurança.** Exporte o projeto (`.qualilab`) de tempos em tempos e use os [espelhos](#espelhos-do-projeto-ponto-de-restauração) antes de operações grandes. O que o plano do Supabase inclui de backup está em [supabase.com/pricing](https://supabase.com/pricing).
- **Fechar o cadastro.** Depois que toda a equipe tiver conta, dá para desligar **Allow new users to sign up** em **Authentication → Sign In / Providers**, e religar quando chegar alguém novo. Com o cadastro fechado, a conferência do servidor avisa que só entra quem for convidado pelo painel do Supabase.
- **Duas pessoas no painel.** Em **Organization → Team**, convide outra pessoa do grupo para administrar o Supabase: se a única conta que administra sumir, o banco fica sem dono.
- **Guarde o arquivo da tela final** (endereço e senha de emergência) junto dos outros papéis do grupo.

#### Levar um projeto da nuvem pública para a do grupo

A nuvem pública do QualiLab será desativada em **31/12/2026**. Até lá ela continua disponível, em **Conectar à nuvem pública (deprecado)**. Para levar um projeto dela:

1. Na nuvem pública, baixe o projeto como `.qualilab` (**exportar ▾ → .qualilab**).
2. Crie a nuvem do grupo (acima) ou conecte-se a ela por **Com meu grupo → Entrar**.
3. Abra o `.qualilab` (**Abrir arquivo existente**) e use **Enviar para a nuvem**, no hub do projeto ([seção 13](#enviar-para-a-nuvem)): o projeto novo é criado na nuvem conectada.
4. Peça a cada pessoa da equipe que crie uma conta na nuvem nova e entre pelo link de convite.

A distribuição de documentos e a codificação cega não viajam no `.qualilab`: reconfigure as duas no projeto novo antes de a equipe voltar a codificar. As codificações trazidas do arquivo mantêm o nome de quem codificou, mas, como vieram de um arquivo, só a administração as remove.

#### Problemas comuns na nuvem do grupo

- **"O servidor não respondeu."** Confira o endereço; se ele estiver certo, o projeto pode estar pausado (reative no painel do Supabase).
- **"O servidor recusou a chave."** A chave colada não é a pública deste projeto, ou veio incompleta.
- **O e-mail de cadastro traz um link, mas o QualiLab pede um código.** O modelo **Confirm signup** ainda é o padrão do Supabase: desligue a confirmação, ou configure o SMTP e o modelo com o código (passo **Login**).
- **O e-mail não chega.** Sem SMTP próprio, o projeto manda uns dois e-mails por hora, somando cadastros e "esqueci minha senha". Olhe o spam e espere, ou configure o SMTP.
- **"Esqueci minha senha" abre `localhost:3000` ou uma página de erro.** Faltou a Site URL ou a Redirect URL (passo **Login**). A nuvem criada pelo assistente já vem com as duas.
- **Um colega não acha o projeto.** Ele entrou em outra nuvem (confira o nome da nuvem no painel **Entrar**) ou com outra conta.

---

## 3. A interface

![A tela de Codificação com um projeto aberto: à esquerda o leitor com os trechos grifados na cor de cada código; à direita, os painéis de Categorias e Códigos. No topo, o cabeçalho em duas linhas, com as abas e a pílula do projeto.](manual-img/02-codificacao.png)

Depois de abrir um projeto, o **cabeçalho** tem duas linhas:

**Primeira linha**
- A marca **QualiLab** e o botão de **tema** da *interface* — ele alterna **automático** (segue o
  claro/escuro do sistema; é o padrão) → **claro** → **escuro**. Não confundir com o tema do
  *leitor*, que fica na barra do documento.
- As abas principais (`.seg`), **agrupadas por assunto** com divisórias finas (codificar · ler e
  organizar · analisar · publicar); a aba ativa aparece sublinhada:

| Aba | Para quê |
|---|---|
| **Codificação** | Ler o documento e aplicar códigos/categorias |
| **Reconciliação** | *(só projeto coletivo; some sob codificação cega)* consolidar o gabarito |
| **Leitura** | Ler o documento inteiro, ou todos os trechos de um código |
| **Memos** | Notas analíticas |
| **Esquema** | Organizar códigos e categorias em lote *(some no modo foco)* |
| **Gráficos** | Frequências, nuvem, co-ocorrência etc. |
| **Auto-codificação** | Repetir codificação (sem IA) e, *(opcional, BYOK)*, IA propondo codificação/categorização/organização e induzindo a definição de uma categoria; você aprova |
| **Analisar com IA** | *(opcional, BYOK)* conversa analítica sobre o material que você seleciona |
| **Explorar com IA** | *(opcional, BYOK; **experimental**)* conversa em que a IA **busca** o material sozinha, em vez de receber um recorte pronto |
| **Relatório** | Exportar relatórios e pacotes de transparência |

> As três telas de **IA** são **opt-in**: com a IA desativada no projeto (o padrão), **Analisar com IA** e **Explorar com IA** não aparecem, e a **Auto-codificação** fica só com a Repetir Codificação, que não usa IA. Nenhuma das três aparece para quem tem papel de somente leitura. Detalhes na [seção 17](#17-codificar-e-analisar-com-ia).

**Segunda linha**
- A **pílula do projeto**, ex.: `rascunho · Meu Projeto · individual ▾`. O prefixo mostra o modo de armazenamento (`arquivo`/`nuvem`/`nuvem pessoal`/`rascunho`) e a **cor** reforça onde os dados estão: neutra = rascunho (neste navegador), verde = arquivo no seu disco, azul = nuvem (servidor padrão), violeta = nuvem no seu próprio Supabase, âmbar = nuvem sem conexão. Passe o mouse para a explicação (em modo rascunho, inclui o % usado do armazenamento do navegador); clicar abre o **hub de gestão do projeto**. Na nuvem, a pílula traz também o código de acesso.
- O **selo de IA** do projeto, logo depois da pílula: anel **verde** quando os recursos de IA estão ativados; **barrado em vermelho** quando estão desativados ou restritos aos administradores (passe o mouse para ver qual). Só administradores trocam, com confirmação; para os demais, o clique explica o estado (veja [17.7](#177-desligar-a-ia-neste-projeto)).
- Seu **nome**, **clicável em todos os modos** (nuvem, rascunho e arquivo) → Minha conta. Em modo offline, é também a porta de entrada para configurar a sua chave/modelo de IA, inclusive o Ollama local (veja a [seção 17](#17-codificar-e-analisar-com-ia)).
- *(Admin, projeto coletivo)* **admin / ● foco**: o modo foco esconde o Esquema e o filtro **Ver:**, para você codificar como qualquer membro (suas permissões não mudam, só a sua tela).
- *(Membro, com distribuição de documentos)* a pílula **N documento(s) seu(s)**.
- **trocar projeto** / **sair** (modo nuvem).
- **exportar ▾** (quando há documentos) e **importar ▾** (sempre, exceto para quem tem papel de somente leitura).

**Barra de status (rodapé)**
O estado do sistema fica num rodapé fino, sempre no mesmo lugar:
- **✓ salvo HH:MM** (arquivo/rascunho) ou o estado da nuvem: `✓ nuvem em dia`, `offline`, e —
  quando a nuvem falha — **`N alterações aguardando envio`**, clicável para tentar na hora
  (veja a [seção 16](#16-salvamento-backup-e-modos-de-armazenamento)). Se a gravação local
  falhar, aparece **✕ não salvo · baixar backup**, também clicável.
- Em rascunho, o **% do armazenamento** usado (fica âmbar perto do limite).
- **comandos** (a paleta do Ctrl+K), **atalhos** (o mapa da tecla ?) e **manual** (abre este manual em outra aba).
- No canto direito, a **versão** em uso (ex.: `v1.0.0`). **Cite esse número ao relatar um problema:** sem ele não há como saber qual versão o seu navegador carregou, já que o app se atualiza sozinho ao recarregar. O que mudou em cada versão está no [`CHANGELOG.md`](../CHANGELOG.md).
- Quando uma **versão nova** do app já foi baixada, aparece aqui o aviso `nova versão
  disponível · recarregar` — um clique aplica.

Logo abaixo do cabeçalho podem aparecer **faixas de aviso**: no rascunho, a âmbar lembrando que os dados ficam só neste navegador (com **Salvar como arquivo** e **Conectar à nuvem**); erro (vermelho); resumo de importação; importação em andamento (com barra de progresso); falha de salvamento; e alterações que a nuvem recusou (veja a [seção 16](#16-salvamento-backup-e-modos-de-armazenamento)).

**Paleta de comandos (Ctrl+K).** Em qualquer tela, **Ctrl+K** abre uma caixa de busca que leva
direto a um **documento** (digite parte do nome), a uma **tela** ou a uma **ação** (baixar
.qualilab, pesquisar em todos os documentos). Com muitos documentos, é o caminho mais rápido
que existe. A tecla **?** mostra o mapa de atalhos ([seção 19](#19-atalhos-de-teclado)).

> **A tela em que você está mora no endereço.** Trocar de aba muda o endereço do navegador, e o documento aberto e a sub-aba vão junto. Daí duas coisas úteis: o **"voltar" do navegador funciona** (leva à tela anterior, não sai do app), e dá para **copiar o endereço e mandar a alguém** — quem abrir o mesmo projeto cai na mesma tela, no mesmo documento. Em pesquisa coletiva é o jeito mais curto de dizer "olha este aqui".

### Redimensionar os painéis

Toda tela com um painel lateral tem uma **divisa** entre o painel e o conteúdo: **arraste** para
mudar a largura. **Duplo clique** volta ao padrão. Pelo teclado, a divisa recebe foco pelo **Tab** e
as **setas ← →** ajustam de 16 em 16 pixels.

A largura escolhida vale para **todas as telas do mesmo tipo** de painel (você ajusta uma vez, não
uma por tela) e **sobrevive ao recarregamento**, por navegador. São três grupos:

| Painel | Onde |
|---|---|
| Navegação e filtros (à esquerda) | Leitura, Gráficos, Memos, Reconciliação, Relatório |
| Painel de trabalho (à direita) | Codificação, Esquema |
| Configuração de IA (à esquerda) | as abas da Auto-codificação e a Analisar com IA |

### Teclado e acessibilidade

- **Árvores de códigos** (painel da Codificação, Esquema e Memos): **↑ ↓** percorrem, **← →** fecham
  e abrem um nó, **Home/End** vão às pontas e **Enter** ativa a linha (seleciona o código ou, se você
  tem um trecho selecionado, aplica o código nele). O item em foco ganha um anel azul.
- **Janelas de diálogo**: ao abrir, o foco entra na janela; **Tab** e **Shift+Tab** circulam **dentro
  dela**, sem vazar para a página atrás; **Esc** fecha; e ao fechar o foco volta para o botão que a
  abriu.
- **Telas estreitas** (celular, abaixo de ~720 px): aparece um aviso de tela pequena. Dá para **ler
  e consultar**, mas não trabalhar com conforto: o leitor e os painéis não cabem lado a lado. Em
  tablet, selecionar um trecho por toque abre a barra flutuante de códigos. Para trabalhar de verdade,
  use um computador.

---

## 4. Documentos

### Enviar arquivos
Na aba **Codificação**, no topo do leitor, clique em **＋ enviar ▾ → enviar arquivo(s)…** e escolha um ou mais arquivos `.txt`, `.md`, `.docx` ou `.pdf`. O texto é extraído e exibido para leitura.

- **PDF**: o texto passa por um *reflow* geométrico que **detecta colunas** (artigos em duas colunas deixam de sair embaralhados), **remove cabeçalhos, rodapés e números de página** repetidos, remonta parágrafos e corrige a hifenização de fim de linha. Tabelas **não** são reconstruídas, e PDF **digitalizado** (imagem, sem camada de texto) precisa de **OCR** (veja abaixo).
- **DOCX**: a estrutura vira texto limpo (títulos, parágrafos, listas com o aninhamento por indentação, e tabelas em linhas/colunas), sem sujar o conteúdo com marcadores artificiais. A formatação rica (negrito, cor) não vira estilo no leitor: o foco é o conteúdo a codificar.

### Colar texto
Em **＋ enviar ▾ → colar texto…** você cria um documento a partir de texto copiado, sem arquivo (num projeto vazio, o botão **colar texto…** aparece no meio do leitor).

### Trocar de documento, renomear e editar o texto
- O **botão com o nome do documento**, no topo do leitor, abre a lista de documentos do projeto:
  **filtre por nome** (ignora acento e maiúscula), **ordene** por nome ou pela ordem de importação e,
  quando você já preencheu categorias, **agrupe** por uma delas. As **setas ↑ ↓** percorrem a lista,
  **Enter** abre o documento em destaque e **Esc** fecha. A escolha de ordenar/agrupar fica guardada
  neste navegador e vale para os próximos projetos.
  > A **ordem de importação** costuma parecer aleatória: num `.qdpx` ela é a ordem das entradas dentro
  > do pacote, não a alfabética. Por isso a lista já vem **ordenada por nome**.
- As ações sobre o documento aberto ficam no menu **⋯** (à direita da busca): **OCR**, **editar título e texto** e **excluir documento**.
- **🗑 excluir documento** remove o documento aberto e todas as suas codificações. Não há Ctrl+Z; mas, com o espelho automático ligado, o QualiLab guarda o projeto antes da exclusão (veja [Espelhos do projeto](#espelhos-do-projeto-ponto-de-restauração)). Em projeto coletivo na nuvem, excluir documento é do administrador.
- **✏ editar título e texto** abre o modo de edição do documento aberto: nele você corrige o **título** e o **texto extraído**, útil quando um PDF vem com sujeira (um trecho grudado, um rodapé que sobrou, uma linha quebrada). **Salvar** grava as duas coisas; **Cancelar** descarta.
- Ao salvar uma edição do texto, **os grifos já feitos são reancorados automaticamente** às novas posições. Se alguma codificação cair exatamente sobre o trecho que você mexeu, o app avisa antes de salvar (esses grifos podem precisar de conferência).
- Editar serve para **limpeza local**; corrupção do documento inteiro (por exemplo, um PDF antigo que sai inteiro sem espaços) é caso de OCR, não de correção à mão.
- Em projeto **coletivo na nuvem**, editar o texto é restrito ao **administrador** (o texto é compartilhado, então a edição desloca os grifos de todos os codificadores).

### Ver o PDF original e OCR (documentos digitalizados)
Quando o documento veio de um **PDF**, o leitor ganha um botão **▤ original** (que alterna com **≡ texto**): ele mostra a **página do PDF de verdade**, com zoom e navegação de páginas. Sobre a página, os seus grifos aparecem desenhados na cor do código; selecionar um trecho na página do PDF codifica igual ao leitor de texto (botão direito → menu de códigos).


Para **PDF digitalizado** (escaneado, só imagem), use **◎ OCR: ler páginas escaneadas ou ilegíveis** (no menu **⋯**): o app reconstrói o texto página a página, aproveitando o texto nativo onde ele é legível e lendo por OCR (offline, no seu navegador) onde é imagem ou onde o texto nativo é ilegível, com barra de progresso e opção de cancelar. Também dá para fazer **OCR de uma área**: no modo original, o botão **▭ OCR de área** deixa você arrastar um retângulo sobre um pedaço da página; o texto lido abre num quadro **editável** para você corrigir antes de aplicar e codificar. A primeira vez baixa o modelo de OCR (~15 MB) e o processo é lento (alguns segundos por página).


> **Sinal de qualidade da extração.** Documentos com extração provavelmente ruim (vazios, PDF sem espaços entre palavras, glifos quebrados `�■□`, ligaduras trocadas por outra letra, como `Ɵ` no lugar de "ti" em PDF feito no Word com Calibri, ou OCR de baixa confiança) ganham um **⚠︎** antes do nome na lista de documentos (passe o mouse para ler o motivo) e uma pílula âmbar **⚠︎ extração** no leitor. É um aviso para **conferir e limpar** (pelo **✏ editar**) ou rodar **OCR**, que refaz pela imagem as páginas de texto ilegível, antes de codificar aquele documento. Rode o OCR **antes** de codificar: ele reconstrói o texto, e as codificações que já existirem podem ficar desalinhadas.

> **Números de página.** Como o QualiLab guarda a correspondência trecho ↔ página do PDF, o número da página (**p. N**) do original acompanha o trecho na **Leitura**, no **Relatório**, nos exports **CSV/JSON** e nas anotações **W3C**, e o **▤ original** abre já na página do trecho selecionado.

### Importar muitos documentos de uma vez
Uma planilha (`.csv`/`.xlsx`) vira **um documento por linha**, e uma **pasta do Zotero** vira um documento por referência com PDF anexado. O passo a passo dos dois está em [Importar e exportar](#15-importar-e-exportar).

---

## 5. Codificação de trechos

Esta é a tela **Codificação**: leitor à esquerda e, à direita, um painel com três abas: **⍞ Categorias**, **✎ Codificar** (a árvore de códigos) e **▤ Memos**.

### 5.1. Criar códigos
Na aba **✎ Codificar** (direita) você cria e organiza os rótulos. Um código novo nasce solto em **Hierarquia 0** e já recebe trechos. Você pode criar subcódigos, renomear e excluir. Também dá para criar um código **na hora de aplicar** (veja abaixo).

**Quando um código vira família.** No momento em que ele ganha o primeiro subcódigo. Se ele ainda não tinha trechos, a mudança é silenciosa — não há nada a decidir. Se **já tinha**, o QualiLab abre um aviso perguntando para onde vão esses trechos, porque família não os recebe (a regra está em [Conceitos](#código-e-família-uma-regra-só)). Você tem duas saídas:

- **marcar trecho a trecho** os que pertencem ao subcódigo novo;
- ou **não marcar nada**: todos vão para um subcódigo de pendência, chamado por padrão `«Nome» (geral)`.

A segunda existe para você não ser obrigado a triar 80 trechos no meio de uma leitura. O `(geral)` **registra a pendência** em vez de fingir que a classificação foi feita — e dá para distribuí-los depois, com calma, em [Esquema ▸ Dividir em subcódigos](#72-códigos-reorganização-em-lote).

**Botão direito num código** (no painel da Codificação) abre um menu com **✎ Editar código** (nome,
cor, saturação, censura) e **＋ Subcódigo aqui**. É o caminho para mexer num código **sem sair da
codificação**: com um trecho selecionado, o clique esquerdo *aplica* o código, então esse menu (ou
os botões ✎ e ＋ ao lado de cada código no menu de aplicar) é o caminho para o editor sem desfazer a
seleção.

**O verbete do código.** Ao selecionar um código na aba ✎ Codificar, o memo dele (a definição: o que
conta e o que não conta) aparece logo abaixo, só para leitura; para editar, use a aba ▤ Memos. Com um
trecho já selecionado, clicar no código o aplica, então consulte o verbete antes de selecionar.

> **Dica de pesquisa.** Deixe os códigos *emergirem* do material (a abordagem **indutiva**, em que os temas nascem da leitura) ou aplique um esquema teórico prévio (a abordagem **dedutiva**). As duas são válidas; o que importa é ter consciência de qual você está usando. Evite criar um código para cada frase: se um rótulo aparece uma única vez, pergunte se é mesmo um tema ou só um detalhe. E, ao criar um código, anote num **[memo](#11-memos)** o que ele *inclui e exclui*: esse é, na prática, o seu **livro de códigos** (*codebook*), o que mantém a codificação consistente ao longo do tempo e entre pessoas.

### 5.2. Aplicar um código a um trecho

![Com um trecho selecionado, o clique com o botão direito abre o menu de códigos: clique num código para aplicá-lo, ou em "+ Criar novo código". A faixa azul no topo confirma o trecho selecionado.](manual-img/03-codificacao-menu.png)

1. **Selecione** o trecho no texto com o mouse.
2. Ao soltar, aparece uma **barra flutuante** colada à seleção: os seus códigos **recentes** em
   um clique, e o botão **aplicar código ▾**, que abre o menu completo. Ou **clique com o botão
   direito** sobre a seleção — é o mesmo menu, pelos dois caminhos.
3. No menu, clique no código desejado; ele é aplicado na hora. O campo **buscar código...** filtra
   pelo caminho inteiro; **↑ ↓** movem e **Enter** aplica. Com o trecho selecionado, clicar no código
   na aba **✎ Codificar** também aplica.
   - Os códigos aparecem com o nome inteiro, sob o título da família a que pertencem. O título não se clica (família não recebe trechos, veja 5.1); o **＋** ao lado dele cria um código novo dentro da família e o aplica à seleção.
   - Ou clique em **+ Criar novo código**: digite o nome, escolha **(no topo)** ou **dentro de "…"** e clique em **Criar e aplicar**. Criar dentro de um código que já tem trechos o transforma em família (veja 5.1).
   - Com um trecho selecionado, as teclas **1 a 5** aplicam um dos até cinco códigos **recentes**
     da sessão (a lista numerada fica na aba ✎ Codificar, à direita).

> Ao aplicar, o grifo aparece no texto com a cor do código. **A linha embaixo do grifo só aparece quando há mais de um código sobrepondo o mesmo trecho**. É o sinal de sobreposição. Trecho com um código só fica apenas tintado, sem linha, para não poluir.

> **Minimapa.** Na borda direita do leitor, uma coluna fina mostra **onde estão os grifos** no
> documento inteiro (um traço na cor de cada código; as ocorrências da busca aparecem em âmbar).
> Clique em qualquer ponto dela para ir até lá. Num documento de dezenas de páginas, é o jeito
> mais rápido de ver o que já foi trabalhado e o que não foi.

> **Já tem os excertos numa planilha?** Se o seu material já está organizado como uma linha por documento e uma coluna por tema, com a citação na célula, dá para trazer tudo de uma vez em **importar ▾ → planilha (.csv / .xlsx → codificar trechos)**: cada excerto é localizado no texto do documento e vira um grifo como os daqui. Ver [Codificar trechos numa planilha](#codificar-trechos-numa-planilha-e-trazer-para-o-projeto-passo-a-passo).

### 5.3. Remover um código de um trecho
Você **não precisa selecionar de novo**:
1. Clique com o **botão direito sobre o grifo** existente.
2. No menu, em **Remover código** (admins em projeto coletivo veem "Rejeitar / remover código"), clique no código que quer tirar.

No mesmo menu, **⇄ Alterar código** troca o código do grifo sem refazer a seleção, e **Anotar trecho
(nota analítica)** abre a nota daquele trecho. Atalho: clique no grifo e aperte **Delete**; aparece um
aviso com **desfazer**.

> Em projeto coletivo na nuvem, você só remove codificações **suas** (o administrador pode rejeitar a de qualquer um). Não dá para apagar o grifo de outro pesquisador. (Em projeto individual, tudo é seu.)

### 5.4. Desfazer (Ctrl+Z)
**Ctrl+Z** desfaz a **última codificação aplicada**, ou a última removida com **Delete**, na sessão atual (até as últimas 50). Funciona só na aba Codificação e fora de campos de texto. Excluir documento, categoria ou código, mesclar e dividir não têm Ctrl+Z; com o espelho automático ligado, o QualiLab guarda o projeto antes delas e dá para restaurar (veja [Espelhos do projeto](#espelhos-do-projeto-ponto-de-restauração)).

### 5.5. Censura (mascarar trechos sensíveis)
Um código pode ser marcado como **censura** (no [Esquema](#7-esquema), por um admin). Trechos com esse código ganham no leitor uma **caixa fechada** (a cor da censura é o preto, e a borda é o que a distingue de um grifo comum) e saem mascarados como `[trecho censurado]` nas **saídas de transparência** ([Relatório](#12-relatório)) e no que vai para a **IA** ([seção 17](#17-codificar-e-analisar-com-ia)), útil para publicar mantendo nomes/dados sensíveis ocultos.

**Onde a censura NÃO se aplica, e por quê.** Os formatos de **trabalho e migração** (`.qualilab`, QDPX, QDC, CSV, JSON) saem **completos**, com os trechos censurados em claro. Não é esquecimento: é por esses arquivos que você leva o **seu próprio** material para o ATLAS.ti, o MAXQDA ou o NVivo e traz de volta, e mascarar ali destruiria o texto original de forma irreversível, além de fazer você **perder o próprio trabalho de censura** na migração. O menu **exportar ▾** avisa isso na hora, em âmbar, quando o projeto usa código de censura. Para material que sai da equipe, use a aba **Relatório**.

**E a censura não alcança a sua tela.** Enquanto você trabalha, o leitor mostra o texto inteiro, sem máscara: é tela de trabalho, e esconder ali impediria você de codificar. Vale lembrar disso quando o computador é compartilhado, quando você projeta a tela numa reunião e, hoje, quando um assistente de IA recebe permissão para **ver a sua tela** — basta autorizar, e por esse caminho o material aparece como está. Nenhum programa de análise consegue impedir isso, e o QualiLab não é exceção: a máscara vive nos **artefatos** ([Relatório](#12-relatório)) e no que é **enviado** às telas de IA, que é onde o material sai de perto de você.

**A censura protege o que você marcou, não o termo.** Marcar "Banca Exemplo Advogados" num parágrafo não protege as outras cinco menções ao mesmo escritório. Para isso existe a aba **Repetir Codificação** (em [Auto-codificação](#172-auto-codificação-cinco-assistentes-em-abas)): ela pega os trechos que o código já tem e mostra as demais ocorrências **idênticas** no corpus, para você aprovar uma a uma. Ela não acha **variantes**: "Banca Exemplo" sozinha, ou "a banca", continuam sendo caso de [pesquisar +](#57-buscar-no-documento-e-no-projeto-inteiro), onde o julgamento é seu. Antes de publicar, veja [12.4](#124-antes-de-publicar-trabalhe-no-laboratório-publique-de-uma-cópia).

### 5.6. Controles de leitura
A barra no topo do leitor ajusta **só a leitura** (preferência salva no navegador):
- **A-** / **A+**: diminui/aumenta a fonte.
- **⬌ / ⬍**: alterna entre a coluna estreita de leitura (~65 caracteres, o padrão) e a coluna cheia.
- **◔ / ◗ / ◕**: tema do leitor: claro / sépia / escuro (independente do tema da interface).

### 5.7. Buscar (no documento e no projeto inteiro)
Clique em **🔍︎ pesquisar** (a lupa). Digite o termo: as ocorrências são destacadas por cima dos grifos, com navegação **‹ anterior / próxima ›** (e **Enter** / **Shift+Enter**), com volta ao início ao chegar no fim.

O botão **+** colado na lupa abre o **pesquisar +**: a mesma busca, mas em **todos os documentos do projeto**. Os resultados vêm agrupados por documento, cada um com o trecho em volta para você reconhecer o contexto; **clicar numa ocorrência abre aquele documento exatamente nela**, já com a busca ativa no leitor.

Os mesmos dois botões estão na [Leitura](#9-leitura), na sub-aba Documentos. Lá, clicar numa ocorrência do **pesquisar +** abre o documento na própria Leitura, sem mudar o documento aberto na Codificação. A busca é uma só nas duas telas: o termo e as opções continuam valendo quando você passa de uma para a outra.

As duas buscas compartilham três opções (os botõezinhos ao lado do campo):
- **Aa**: diferencia maiúsculas de minúsculas. Desligado, `réu` e `RÉU` são a mesma coisa (acento, porém, conta: `reu` não encontra `réu`).
- **ab⃒**: só **palavras inteiras**: procurando `reu`, ignora `reunião` e `ocorreu`.
- **`.*`**: trata o que você digitou como **expressão regular**, para padrões em vez de texto fixo. Ex.: `\d+/\d{4}` acha números de processo como `123/2020`; `réu|ré` acha as duas formas. Com a opção desligada, caracteres como `.` e `(` são procurados literalmente. Padrão inválido é avisado na hora.

> As opções valem para as duas buscas ao mesmo tempo: se você liga **regex** no **pesquisar +** e clica num resultado, o leitor abre com o mesmo padrão e as mesmas opções.

#### Termos parecidos (≈ termos)

No **pesquisar +** há um quarto botão, **≈ termos**, que resolve o problema de *não saber com que palavra o material fala do assunto*. Você digita a ideia que procura (uma ou duas palavras bastam) e ele mostra **as palavras do seu próprio corpus** que estão no mesmo campo de sentido, com quantas vezes cada uma aparece.

Procurando *"medo de perder o emprego"*, ele sugere **receio**, **demissão**, **insegurança**, palavras que a busca normal jamais encontraria a partir do que você digitou, porque não têm letra em comum com a sua pergunta.

As sugestões incluem **expressões de até cinco palavras**, não só palavras soltas: *"crise do Estado"* traz **crise da democracia**, **crise fiscal**, **Estado Regulador**. São expressões tiradas do seu próprio material: só entram as que se repetem, porque uma sequência de palavras que aparece uma vez só costuma ser acaso da escrita, não um termo do campo.

**Clique nas sugestões que servirem.** Os termos aceitos entram na busca junto com o que você digitou, e cada ocorrência que veio de um deles aparece marcada com `≈ palavra`, para você nunca perder de vista por que aquele resultado está ali. Clicar leva ao documento, com a palavra grifada, como em qualquer busca.

> **Por que sugerir palavras em vez de mostrar trechos direto?** Porque o programa erra, e é melhor que ele erre à vista. Palavras raras ou muito abstratas às vezes produzem vizinhas sem sentido; vendo "perícia" na lista você simplesmente não clica, e perdeu um segundo. Se o erro viesse embutido numa lista de trechos, você perderia minutos lendo material que não tinha nada a ver, sem saber por quê.

**Na primeira vez é preciso ler o vocabulário** do projeto: o botão aparece assim que você liga a opção. Isso baixa um modelo de linguagem (de ~113 MB a ~220 MB, conforme o que o seu navegador suporta; uma vez só, depois fica guardado nele) e percorre as palavras do corpus, com barra de progresso e opção de interromper. Quando você acrescenta ou edita documentos, o programa avisa que o corpus mudou e oferece ler de novo.

> **Nada sai do seu computador.** Diferente das telas de IA, isto não conversa com nenhum servidor: o modelo roda dentro do navegador e o vocabulário fica na sua máquina. Funciona offline depois do primeiro download e não precisa de chave de API.

### 5.8. Filtro "Ver:" (de quem é o que aparece)
O seletor **Ver:** controla **de quem** são os grifos e as respostas de categoria exibidos. Aparece em projeto coletivo e também quando há mais de um codificador (ex.: dados importados com vários autores). Em projeto coletivo, as opções são:
- **Individuais (todos)**: sobrepõe os grifos de todos os pesquisadores e os do gabarito. Você continua trabalhando normalmente aqui: os grifos que você aplicar são seus, e o campo de cada categoria mostra e edita a **sua** resposta, com as respostas dos colegas e o gabarito logo abaixo, apenas para leitura.
- **Minhas**: só o seu trabalho (nas categorias, o valor do gabarito, se houver, aparece abaixo do campo, só para leitura).
- **(nome de cada pesquisador)**: o trabalho de um colega específico (só leitura).
- **Final / gabarito**: a camada consolidada (só leitura aqui; edita-se na Reconciliação).

Em projeto individual com mais de um autor importado, o seletor mostra **Todos os codificadores** e o nome de cada autor. Sob **codificação cega** o seletor não aparece (no lugar dele fica a pílula **codificação cega**).

> **Por que algumas visualizações são só leitura?** Quando a tela mostra a resposta de *outra* pessoa — em **(nome de um pesquisador)** ou em **Final / gabarito** —, editar ali gravaria sob a *sua* identidade: o campo mostraria um valor e mudaria outro. Por isso essas duas são só leitura, e o gabarito se edita na Reconciliação. Em **Individuais (todos)** e em **Minhas** o campo é sempre o seu, então os dois são editáveis.

### 5.9. Filtro de código (só os grifos de um código)
O **Ver:** escolhe *de quem* são os grifos; o filtro de código escolhe *de quais códigos*. Na barra do leitor, clique no **funil** (ao lado do **Ver:**), procure pelo nome e **marque um ou mais códigos**: o documento passa a mostrar **só os grifos deles** — com dois marcados, os de um *e* os do outro, para comparar onde cada um aparece. A lista fica aberta enquanto você marca; feche com **Concluir**, **Esc** ou um clique fora. Marcar uma **família** inclui todos os subcódigos dela. O número ao lado de cada código é quantas codificações ele tem **no documento aberto**.

- Com o filtro ligado, o funil vira um **chip** com a cor e o nome do código (ou "2 códigos", "3 códigos"… quando há vários). Clique nele para mudar a seleção; **limpar**, no rodapé da lista, volta a mostrar tudo. Na Leitura o chip tem também um **✕** para limpar direto; na Codificação, onde a barra é mais apertada, não.
- O filtro é **um só** para a Codificação e para a [Leitura ▸ Documentos](#9-leitura): escolhido numa, vale na outra.
- Ele recorta também o **minimapa** na borda do leitor (onde aquele código aparece no documento) e o que o **botão direito** oferece: grifo escondido pelo filtro não aparece para trocar nem remover.
- **Aplicar um código fora do filtro funciona normalmente**, mas o grifo novo nasce escondido; o app avisa ("oculto pelo filtro de código"), com a opção de desfazer.
- O filtro não mexe no painel de códigos, na visualização do PDF original nem na sub-aba **Trechos** da Leitura, que tem o seu próprio seletor de código.

---

## 6. Categorias (atributos do documento)

No painel **Categorias** (direita, na aba Codificação) você responde os atributos do **documento aberto**.

### Os sete tipos
| Tipo | Como preenche |
|---|---|
| **Texto Fechado** | Lista suspensa, escolhe **um** |
| **Texto Aberto** | Campo livre |
| **Número** | Campo numérico (pode escrever `12,5`; o app guarda `12.5`) |
| **Data** | DD / MM / AAAA, com partes opcionais (pode pôr só o ano) |
| **Sim/Não** | Dois botões |
| **Múltipla Escolha** | Botões, escolhe **um** |
| **Caixa de Seleção** | Botões, escolhe **vários** |

> **Por que Número e Sim/Não são tipos, e não texto.** O que você escreve num campo de texto o app não sabe ordenar nem somar, e ao exportar chega ao MAXQDA ou ao NVivo como texto — lá também sem ordenar. Como Número, o valor sai tipado no `.qdpx` (Integer ou Float, conforme os valores) e volta tipado; como Sim/Não, sai como Boolean. O que **não** for número não é aceito no campo (fica em vermelho): é isso que garante que a coluna inteira continue valendo como número.

Cada categoria pode ter uma **descrição/instrução** e habilitar opções especiais: **"Não informado"** (todos os tipos) e, nos tipos com lista de valores, **"Outros"** (com valor livre).

Clique no nome de uma categoria para **recolhê-la**: a linha continua mostrando o valor (ou "—"). Se você ainda não respondeu e existe gabarito, a linha recolhida mostra o valor do gabarito **em itálico**; o campo continua vazio de propósito, porque ele é a **sua** resposta.

> **A descrição é a instrução de codificação, e cabe um verbete inteiro.** O campo é multilinha e as quebras de linha são preservadas onde ele aparece, então vale escrever ali o que de fato governa o preenchimento: a definição numa frase, o que conta como cada valor, as fronteiras e desempates, o que ignorar. Vale a pena porque é **um texto só para os dois avaliadores**: é o que o codificador humano lê ao responder e é o que entra no prompt das telas de IA. Se você já respondeu alguns documentos e não sabe como escrever esse verbete, a aba [Definir Categoria](#1723-definir-categoria-escrever-a-instrução-a-partir-do-que-você-já-respondeu) propõe um a partir das suas próprias respostas.

> **Dica de pesquisa.** Crie uma categoria só se você for **comparar ou contar** por ela depois (ano, tribunal, perfil do entrevistado). É isso que alimenta os filtros e os [Gráficos](#10-gráficos). Categoria que nunca entra numa comparação vira peso morto. Pense nelas como as **colunas** que você quereria numa planilha para cruzar com os temas (que são os códigos).

### Quem define e quem preenche
- **Definir o esquema** (criar categorias, tipos, opções): admin, no item **"Gerenciar esquema de categorias"** (dentro do painel Categorias) ou na aba **Esquema → Categorias**.
- **Preencher**: quem pode codificar (pela [matriz de regras](#o-que-cada-papel-pode-fazer-decidido-na-criação) do projeto) responde a **sua** versão; o somente leitura não preenche; o admin define o **gabarito**.
- A resposta exibida segue o filtro **Ver:** (ver a de outro pesquisador é só leitura).

---

## 7. Esquema

![A aba Esquema (sub-aba Códigos): a árvore de códigos com a hierarquia (a família "Adoção e motivação" aparece expandida em subcódigos), reordenável arrastando pelo punho ⠿. Marcar duas ou mais caixas libera as ações "Agrupar" e "Mesclar".](manual-img/04-esquema.png)

A aba **Esquema** é uma tela cheia (sem documento aberto) para organizar tudo de uma vez. Tem duas sub-abas.

### 7.1. Categorias

![A aba Esquema (sub-aba Categorias): um cartão por categoria, com nome, tipo, a descrição/instrução em várias linhas, os valores e as opções especiais. No primeiro cartão a descrição foi alterada e ainda não foi salva, então aparecem "descartar" e o botão **Salvar** em destaque; no segundo, sem nada pendente, o botão mostra "Salvo ✓".](manual-img/04b-esquema-categorias.png)

Mesma edição do painel de Categorias, mas focada em montar o esquema: criar, editar tipos e opções, e **reordenar arrastando** pelo punho **⠿** (o item arrastado fica translúcido; uma linha azul mostra onde vai cair).

**O nome e a descrição só valem quando você clica em "Salvar".** Enquanto houver algo por salvar, o botão fica em destaque e aparece um **descartar** ao lado, que devolve os dois campos ao que está gravado; sem nada pendente, ele mostra **"Salvo ✓"**. É assim de propósito: a descrição é a instrução que a equipe e a IA seguem, e um esbarrão no campo não deve mudar o esquema do projeto. O que você escreveu não se perde se trocar de tela e voltar — e, quando o painel "Gerenciar esquema de categorias" está recolhido, um aviso no título dele avisa que há alteração não salva. O resto do cartão (o tipo, os valores, as caixas "Não informado" e "Outros") vale na hora, porque são cliques que você desfaz clicando de novo.

O campo da descrição é **redimensionável**: arraste o canto inferior direito dele para escrever o verbete inteiro com folga.

### 7.2. Códigos (reorganização em lote)
Pensado para quem terminou uma codificação aberta com **centenas de códigos soltos** e quer organizá-los. É uma árvore com **caixas de seleção**; o painel da direita muda conforme a seleção:

- **Clique simples em um código** (na linha, não na caixa) → editar o nome (e, se for admin, a cor e a censura da família de topo) + **Promover a Hierarquia 0** (se for subcódigo) + a seção **Conexões** + **⑃ Dividir em subcódigos** (se ele tiver trechos).
- **Marque 2 ou mais** (caixas) → aparecem duas ações:
  - **Agrupar**: os marcados viram **filhos** de um código (existente, escolhido na lista, ou novo). Continuam separados, só ganham um pai. Adotam a cor do pai. Se o pai escolhido já tiver trechos próprios, ele vira família e o QualiLab pergunta antes para onde vão esses trechos.
  - **Mesclar**: escolhe um **sobrevivente** (sugestão = o mais frequente); as codificações dos demais são **reatribuídas** a ele e os outros são excluídos. **Só administradores** (reatribui codificações de todos). Não há Ctrl+Z; o app confirma antes e, com o espelho automático ligado, espelha o projeto antes. Os filhos dos mesclados são preservados (passam para o sobrevivente).
- **Reordenar entre irmãos**: arraste pelo punho **⠿** (só reordena dentro do mesmo pai; para mudar de pai, use **Agrupar**).

#### Dividir um código em subcódigos

O inverso do Mesclar, e a ferramenta para quando um código ficou **largo demais**: você o abre e distribui os trechos dele entre vários subcódigos novos, de uma vez.

Selecione o código e clique em **⑃ Dividir em subcódigos**. A tela tem:

1. **os subcódigos novos** — quantos quiser, um por linha;
2. **uma tabela** com um trecho por linha e uma coluna por subcódigo. Marque as células. Um trecho pode ir para **mais de um** subcódigo: o primeiro recebe o trecho original (com a nota, se houver) e os demais recebem uma cópia;
3. **teclas 1 a 9** marcam a coluna correspondente na linha em foco, e as setas ↑↓ percorrem as linhas. É o que torna viável distribuir dezenas de trechos;
4. **Mutuamente exclusivo**: cada trecho só pode ir para um subcódigo. Marque se você calcula **concordância entre codificadores** — o coeficiente pressupõe isso dentro de um mesmo domínio;
5. o que você **não marcar** vai para o `(geral)`, cujo nome dá para trocar.

Ao final, o código dividido vira família (0 trechos próprios) e passa a mostrar a soma dos filhos. **É ação de administrador**, porque move codificações de todos os pesquisadores.

> **Nota de método.** A divisão é o momento de fazer as distinções ficarem explícitas: ao separar "Ganhos de produtividade" em "Aceleração de pesquisa" e "Automação de tarefas", você está registrando um argumento sobre o material, não só arrumando a árvore. Vale escrever no **memo** de cada subcódigo o que ele inclui e exclui, enquanto o critério está fresco.

### 7.3. Ver os códigos como Mapa (quadro branco espacial)

![O Mapa dos códigos (Esquema → Códigos → ⊞ Mapa): cada código é uma bolha (o tamanho reflete quantas vezes foi usado; a cor é a da família), ligada aos filhos por linhas. Arraste para organizar; o layout fica salvo com o projeto.](manual-img/13-mapa.png)

No alto do painel de códigos, o seletor **⛼ Árvore / ⊞ Mapa** troca a lista hierárquica por um **quadro branco espacial**: cada código vira uma **bolha** (o tamanho reflete o número de trechos; a cor é a da família) e linhas ligam pai e filho. É outra forma de enxergar e reorganizar o mesmo esquema, útil quando há muitos códigos.

- **Arraste** as bolhas para posicioná-las como quiser; o layout **fica salvo** com o projeto. **⤢ ajustar** enquadra tudo na tela; **↻ reembaralhar** recalcula as posições (sobrescreve o layout); **☑ linhas** mostra/esconde as ligações de hierarquia.
- **Selecionar**: clique numa bolha; **Ctrl+clique** ou o **laço** (ferramenta **▚**, arrastando no vazio) marcam várias. A ferramenta **✜** move a tela; a **roda do mouse** dá zoom.
- **Botão direito** sobre uma bolha abre um menu cujo alvo é o **destino**: criar subcódigo, **mover** a seleção para dentro dele, **mesclar** a seleção ali (o alvo sobrevive), **promover** ao topo, **agrupar** sob um novo pai, ou **excluir**. São as mesmas operações da Árvore, com as mesmas proteções.

### 7.4. Cores e censura (admin)
Ao editar um código, o admin pode:
- Escolher a **cor da família** por um controle de **matiz** (0–359) e um de **saturação**, ou **preto**, propagada aos subcódigos.
- Marcar o código como **censura** (força a cor preta). Veja [5.5](#55-censura-mascarar-trechos-sensíveis).

**A censura acompanha a posição na árvore.** Subcódigo criado dentro de uma família de censura já nasce censurado, e **mover ou agrupar** um código para dentro dela também o marca, junto com os subcódigos dele. O QualiLab avisa antes, dizendo quantos códigos e quantos trechos passam a ser mascarados; em pesquisa coletiva isso conta como alteração de censura, então é ação de admin. O caminho inverso é diferente de propósito: tirar um código de dentro da família **não** desmarca a censura dele, porque desmarcar deve ser uma decisão explícita, tomada na caixa **censura** do próprio código. Se você **mesclar** um código de censura em um código normal, os trechos dele deixam de ser mascarados: o QualiLab avisa e pede confirmação, mas quem decide é você.

> **Importante:** o painel de Códigos da aba **Codificação** continua existindo e é independente. A reorganização em lote é só aqui no Esquema, de propósito (menos mudança de hábito na tela de codificar).

### 7.5. Conexões: dizer o que um código tem a ver com outro
Codificar cria **conjuntos**: "estes trechos falam de X". A conexão registra o que o código sozinho não diz — a estrutura **entre** os conjuntos: *Ativismo judicial* **contradiz** *Deferência ao legislador*, *Dano moral coletivo* **é parte de** *Responsabilidade civil*, *Fundamentação econômica* **está associada à** categoria *Resultado do julgamento*.

**Onde fica.** Com um código selecionado, a seção **Conexões** aparece no painel da direita, abaixo do editor do código. Para uma categoria, ela está dentro do card dela, em **Esquema ▸ Categorias**, recolhida num "Conexões" que você abre (só o administrador, que é quem edita o esquema de categorias, vê as conexões de categoria ali).

**Como criar.** Clique em **+ conectar** e responda: a **relação** (o tipo da seta), o **outro lado** (um código ou uma categoria, na mesma busca) e, se quiser, um **comentário** dizendo por que você ligou os dois. O seu nome fica junto.

**Evidência (opcional).** Quando a origem é um código que já tem trechos, o modal oferece escolher **um deles como evidência** da afirmação — é a passagem que sustenta o que você está dizendo. A lista mostra os primeiros trechos daquele código; para apontar outro, cite-o no comentário. A âncora viaja no `.qualilab`, e o aviso da exportação avisa que ela **não** cabe no `.qdpx`.

**Como ler a lista.** A seta se lê a partir do código ou da categoria que você está vendo:

| seta | significa |
|---|---|
| `→` | daqui para lá |
| `←` | de lá para cá |
| `↔` | vale nos dois sentidos |
| `·` | sem sentido definido (associação) |

**As relações são o vocabulário do seu estudo.** O projeto já vem com seis prontas — *está associado a*, *é parte de*, *é causa de*, *contradiz*, *é um(a)*, *é propriedade de* —, as mesmas de outras ferramentas de análise qualitativa. Você cria as suas escolhendo **nova relação…** no seletor: dê o nome (*depende de*, *precede*, *justifica*) e diga se ela tem sentido (daqui para lá), vale nos dois ou não tem sentido nenhum. O administrador renomeia ou exclui as relações guardadas no projeto em **gerenciar relações…**, logo abaixo de **+ conectar**: renomear vale para todas as conexões que usam a relação (e recusa um nome que já existe), e excluir só é possível quando nenhuma conexão a usa. As seis prontas aparecem sempre no seletor, mesmo quando não estão nessa lista, porque só entram nela no primeiro uso.

> ⚠️ **Uma conexão é uma anotação, não uma medida.** Ela registra o que **você** observa ou supõe, com o seu nome. Ela não conta nada no corpus e não prova associação nenhuma. Quem mede associação nos seus dados é a **Co-ocorrência** e o **Código × Categoria**, em [Gráficos](#10-gráficos). As duas leituras convivem, e é bom que convivam: a conexão diz o que você sustenta, o gráfico diz o que o material mostra — e a divergência entre as duas costuma ser o achado.

**O que o QualiLab não deixa fazer, e por quê.** Um código não se conecta a si mesmo. A mesma conexão não entra duas vezes (numa relação sem sentido, A→B e B→A são a mesma afirmação). **Código de censura não entra numa conexão**: ele marca o que fica oculto, não é categoria de análise.

**Ao mexer no esquema.** Excluir um código ou uma categoria leva as conexões em que ele era ponta — o aviso diz quantas antes de você confirmar. Ao **mesclar** códigos, as conexões passam para o código que fica; as que virariam repetidas (ou uma ligação do código com ele mesmo) são descartadas, e o QualiLab avisa quantas.

**Quem pode.** Ler as conexões de código é de qualquer integrante. Criar e apagar segue a mesma permissão de **criar e editar códigos** na matriz de regras do projeto ([13](#13-colaboração)). Renomear ou excluir uma **relação** é do administrador, porque muda o vocabulário do projeto inteiro.

**Nos arquivos.** No `.qualilab` as conexões vão e voltam inteiras. No `.qdpx` (REFI-QDA) elas saem como `<Link>`, que é a forma do padrão, e o QualiLab também **lê** os `<Link>` de projetos vindos de outras ferramentas. Duas coisas ficam de fora do `.qdpx` e são ditas no aviso da exportação: o trecho marcado como evidência de uma conexão (o padrão não tem onde apontá-lo) e, na importação, conexões **entre trechos**, que o QualiLab ainda não faz.

**Onde mais elas aparecem.** Por enquanto, em nenhum outro lugar do app: as conexões se criam e se leem no Esquema, e as outras telas (Leitura, Gráficos, Relatório), as telas de IA e o assistente externo ainda não as mostram. Para analisá-las, use o `.qualilab` ou o `.qdpx` exportado.

---

## 8. Reconciliação

![Reconciliação, aba Códigos, documento ENT-01: cada grupo reúne as codificações que se sobrepõem num mesmo código (o caminho do código, quem codificou e o trecho). Aqui já estão todas "na camada final", com a opção de removê-las; quando ainda não estão, aparece "Consolidar no final".](manual-img/14-reconciliacao.png)

*Só em projeto coletivo, e não aparece para quem está sob codificação cega. Se o seu projeto é individual, pule para a [seção 9](#9-leitura).* É onde a equipe consolida o **gabarito** a partir do trabalho individual de cada pesquisador. A coluna da esquerda tem sempre as duas seções, **Categorias** e **Códigos**, cada uma com duas listas que abrem e fecham: **Documentos** (reconciliar tudo de um documento, ou **(Todos os documentos)** para o projeto inteiro de uma vez) e **Categorias** ou **Códigos** (reconciliar uma categoria, ou um código, em todos os documentos). As listas começam recolhidas, e a recolhida mostra ao lado do título o que está escolhido nela. Clicar num item já leva à seção dele.

**Filtros.** No alto da coluna da esquerda, o grupo **Filtros** recorta a tela de dois jeitos, que valem juntos:

- **Codificador**: mostra só os trechos em que aquela pessoa codificou e só as categorias que ela respondeu (resposta em branco não conta). Cada card continua com a equipe inteira: os outros codificadores do trecho, o placar "N de M" e as respostas dos colegas seguem lá. A pergunta é "onde a Ana está", e não "o que a Ana fez". Por isso não é o filtro [Ver:](#58-filtro-ver-de-quem-é-o-que-aparece), que esconderia os outros e faria todo placar virar "1 de 1".
- **Categorias do documento**: as categorias de lista fechada e as de Sim/Não, como no filtro da Leitura. Só entram os documentos com o valor escolhido (vale o gabarito; sem gabarito, a resposta de qualquer codificador).

Com um filtro ligado, as listas da coluna mostram só o que está nele, e cada tela diz quanto ficou de fora ("Filtro ativo: 2 de 4 trecho(s)"), com **limpar filtros**. Os botões de consolidar em massa agem sobre o que está na tela. Um documento aberto antes de um filtro que o deixa de fora continua aberto, com um aviso. O filtro é do projeto aberto: trocar de projeto não o leva junto.

**Categorias.** Para cada documento e categoria, você vê o **Gabarito** (que o admin define) e, abaixo, a resposta de cada pesquisador com **✓** (igual ao gabarito), **✗** (diferente) ou **·** (ainda não há gabarito). Sem gabarito, cada categoria diz se os codificadores **concordam** ou **divergem** entre si (resposta em branco não conta). Em **Sua resposta**, qualquer codificador registra ou muda a sua, sem mexer no gabarito. No modo (Todos os documentos), escolhe-se uma categoria e ela é consolidada documento a documento.

**Códigos.** Cada **grupo** reúne as codificações que se **sobrepõem** no mesmo código, com o trecho e quem codificou. O selo **"N de M · consenso"** mostra quantos codificadores marcaram aquele trecho; quando todos concordam, o card ganha destaque. Você **consolida** cada grupo na camada final (**Consolidar no final →**) ou, se já estiver lá, pode **remover do final**.

- **Concordo**: registra que **você** também aplicaria aquele código àquele trecho. Cria uma codificação sua na **camada individual** e não encosta no gabarito, então é o gesto de quem **codifica** (qualquer membro), enquanto consolidar é o gesto de quem **consolida** (o admin). O placar sobe na hora ("2 de 3" vira "3 de 3 · consenso"), e o botão **desfazer** ao lado remove a concordância. Se o trecho já tiver uma codificação sua, o card diz **codificação sua** e não oferece o botão: você já está no grupo.
  - A codificação criada assim fica **marcada como concordância**, e não se confunde com a que você fez sozinho lendo o documento. A distinção importa porque concordar aqui é decidir **vendo a resposta dos outros** — o que serve para fechar a reconciliação, mas não é a mesma evidência que duas pessoas chegando ao mesmo trecho de forma independente. É também o que faz o **desfazer** apagar só a concordância, nunca o seu trabalho original.
  - O mesmo gesto está no **botão direito** sobre um grifo, na [Leitura ▸ Documentos](#9-leitura): concordar lendo o documento inteiro, sem sair do texto. Grava exatamente o mesmo (o trecho do grupo), e esta tela reconhece a concordância como sua.
- **Discordo**: registra que o código **não** se aplica ao trecho, sem apagar a codificação de ninguém. Está aqui ao lado do **Concordo** e no botão direito da Leitura, e as duas telas gravam o mesmo veredito. Dado o veredito, o card diz **você discorda**, com **desfazer**. Cada grupo mostra também **quem discorda** ("2 discordam:" e os nomes), e o selo de **consenso** não acende enquanto houver alguém discordando: "2 de 3" deixa de esconder se o terceiro recusou o código ou só não olhou.
- **Justificar**: depois de dar o veredito, o botão **justificar** ao lado do **desfazer** abre a mesma janela da nota analítica para você escrever **por que** concorda ou discorda; uma bolinha **●** no botão diz que já há texto. Cada justificativa fica guardada num lugar diferente, e isso muda onde ela aparece:
  - a do **Concordo** é a **nota analítica** da codificação que a sua concordância criou. Vai aonde toda nota de trecho vai: o leitor de transparência, o Relatório, a dica do grifo e o assistente de IA;
  - a do **Discordo** fica **na própria discordância**, e não vira nota do trecho de outra pessoa (a nota de trecho é uma só por codificação, e a sua justificativa se misturaria com a análise de quem você contrariou). Ela aparece aqui, viaja no `.qualilab` e chega ao assistente de IA, mas não sai no leitor de transparência nem no Relatório, como as discordâncias.

  Cada card mostra, numa seção **Justificativas**, o que cada pessoa escreveu sobre aquele trecho: as notas analíticas de quem codificou (com a marca **concordou** quando a codificação veio de um Concordo) e a justificativa de quem discordou (com a marca **discordou**). Texto longo aparece cortado, com **ver mais**. **Desfazer** um veredito que tem justificativa pergunta antes, porque o texto é apagado junto. Quem só tem permissão de leitura vê as justificativas e não vê o botão.
- **Consolidar em massa** (admin): havendo grupos pendentes, aparecem **Consolidar tudo feito por mim (N)** e **Consolidar tudo (N)**, do documento aberto ou, em (Todos os documentos), do projeto inteiro (só o código escolhido na lista **Códigos**, se houver um). É irreversível; o app confirma antes.
- **Atalho pelo leitor**: na aba Codificação, o admin pode aceitar um grifo direto no gabarito pelo **botão direito → "Aceitar no gabarito"**, sem passar por esta tela.

O resultado vira a camada **Final**, usada nos relatórios e gráficos quando você escolhe "gabarito".

---

## 9. Leitura

É a tela de **reler o que já foi codificado** — no material ou no esquema —, em dois modos, nas
sub-abas **▤ Documentos** e **✎ Trechos**. Na Codificação você marca; aqui você lê o resultado. A
tela abre em **Documentos**; vindo de um clique nos [Gráficos](#10-gráficos), abre direto nos
**Trechos** do código clicado. O filtro [**Ver:**](#58-filtro-ver-de-quem-é-o-que-aparece) fica na
barra das sub-abas e vale para os dois modos: recorta os grifos do documento e os trechos do código.

> Esta aba se chamava **Visualização** até a versão 1.4.6. O nome mudou porque "visualização" é o
> que a aba [Gráficos](#10-gráficos) faz, e porque, com o modo Documentos, esta virou de fato uma
> tela de leitura.

### ▤ Documentos — a leitura do material

![Leitura, sub-aba Documentos: à esquerda a lista do corpus agrupada por categoria, com o número de trechos de cada documento; à direita o documento inteiro com os grifos no texto.](manual-img/05b-visualizacao-documentos.png)

Escolha um documento à esquerda e leia **o documento inteiro**, com os grifos no contexto em que
foram feitos. É a mesma leitura que o [Relatório Interativo](#12-relatório) entrega a quem avalia a
pesquisa, disponível enquanto você trabalha — e onde você responde "o que eu já fiz aqui?".

- **Passar o mouse** num grifo mostra o código, quem o aplicou e o começo da nota analítica, quando
  houver; **clicar** abre uma faixa embaixo
  com o caminho do código, a camada (individual ou gabarito) e a **nota analítica** do trecho, mais
  um atalho para abrir aquele trecho na Codificação.
- A caixa **grifos** desliga todos de uma vez, para ler o texto limpo.
- **pesquisar** e **+** são a [busca](#57-buscar-no-documento-e-no-projeto-inteiro) da Codificação:
  a lupa procura no documento que você está lendo, e o **+** em todos os documentos. Clicar num
  resultado do **+** abre o documento aqui mesmo, na ocorrência. A busca continua funcionando com os
  **grifos** desligados.
- O botão **código** (o funil) mostra **só os grifos de um ou mais códigos** — o mesmo [filtro de
  código](#59-filtro-de-código-só-os-grifos-de-um-código) da Codificação, e é um só para as duas
  telas. Com ele ligado, o número de cada documento na lista à esquerda passa a contar só os
  códigos marcados, o que responde "em que documentos estes códigos aparecem?".
- A lista à esquerda tem o mesmo filtrar/ordenar/agrupar do leitor, mais o **número de trechos** de
  cada documento — o que a torna também um mapa do que ainda **não** foi codificado. Agrupada por
  uma categoria, ela funciona como um primeiro esboço de **pastas**.
- Ao abrir, a Leitura mostra o documento que está aberto na Codificação; escolher outro na lista não
  muda a Codificação. O botão **codificar →** abre na Codificação o documento que você está lendo.

Aqui não se codifica: selecionar texto não aplica código. A exceção, em **projeto coletivo**, é
**dar um veredito** sobre o que outra pessoa codificou. Clique com o **botão direito** num grifo de
um colega e o menu oferece, para cada código daquele ponto:

- **Concordo**: o mesmo gesto da [Reconciliação](#8-reconciliação). Grava uma
  codificação sua, na camada individual, no trecho do grupo.
- **Discordo**: registra que aquele código **não** se aplica ao trecho. Não apaga a codificação de
  ninguém e não entra nas contagens, nos gráficos nem nas exportações de codificação: é um registro à
  parte, que viaja no `.qualilab`.

Dado um veredito, o menu passa a mostrar **você concorda** ou **você discorda**, com **desfazer**;
para trocar de ideia, desfaça primeiro. O botão **justificar**, ao lado, abre a janela para você escrever por que deu aquele veredito (o
mesmo da [Reconciliação](#8-reconciliação), onde as justificativas de todos aparecem no card). Se o trecho já tem uma codificação sua, o menu diz
**codificação sua** e não oferece nada. Os gestos não aparecem em projeto individual, na codificação
cega, nem para quem não pode codificar neste projeto (o papel de somente leitura, ou um membro sem
"codificar" na [matriz de papéis](#o-que-cada-papel-pode-fazer-decidido-na-criação)).

**Para revisar um documento inteiro**, a barra no topo do leitor conta os grifos de outras pessoas
que ainda não têm veredito seu ("97 de 113 grifos com veredito seu · faltam 16"), e o botão
**próximo pendente ↓** leva ao próximo deles, já com a nota do grifo aberta embaixo. O grifo em que
você já concordou ou discordou fica esmaecido; os pendentes continuam com a cor viva. A contagem
respeita o **Ver:** e o [filtro de código](#59-filtro-de-código-só-os-grifos-de-um-código): com o
filtro ligado, ela conta só os códigos marcados. Para qualquer outra coisa, use a Codificação.

### ✎ Trechos — a leitura do esquema

![Leitura, sub-aba Trechos: à esquerda, a seção de filtros por categoria recolhida e a árvore de códigos com a contagem de cada um; à direita, todos os trechos do código selecionado, agrupados por documento e com a autoria e a camada de cada codificação.](manual-img/05-visualizacao.png)

Escolha um código à esquerda e leia **todos os trechos dele em todo o projeto**, em tipografia de
leitura, agrupados por documento. É onde você responde "o que eu chamei de X?".

> **Duas contagens, duas perguntas.** Em pesquisa coletiva, o mesmo trecho costuma ter mais de uma
> marca: a de cada codificador e a do gabarito. A pílula do cabeçalho conta **trechos** (pedaços de
> texto, o que você vê na tela, e a soma dos números ao lado de cada documento); quando há mais de
> uma marca sobre o mesmo pedaço, aparece ao lado a contagem de **codificações** — *"2 trechos · 6
> codificações"*. A segunda é a que a **árvore de códigos** à esquerda e os **Gráficos** usam, então
> não estranhe se os números diferirem: eles respondem a perguntas diferentes. Trechos com bordas
> diferentes (um codificador marcou uma frase, outro marcou a frase e mais um pedaço) contam
> separado, porque não são o mesmo pedaço.

Recursos:
- **Trechos idênticos, um card só**: quando **mais de um pesquisador** marca o **mesmo trecho com o mesmo código**, ele aparece **uma vez**, com um **balão de nome por pesquisador** embaixo, em vez de cards repetidos. Cada balão traz um **×** para remover aquela marcação específica.
- **Nota analítica (●)**: um balão com **●** avisa que aquele trecho tem uma nota analítica; clique no **●** para **ler a nota ali mesmo**. (A nota se escreve pelo botão direito no leitor da **Codificação**, em "Anotar trecho (nota analítica)", ou na aba Memos.)
- **Abrir no documento**: clique no **texto do trecho** (ou no nome do documento) para abri-lo na sub-aba **Documentos**, aqui mesmo, rolando até o grifo, que pisca para você achar — e o trecho inteiro recebe um **sublinhado ondulado**, que mostra onde ele começa e termina, mesmo quando outros códigos o partem por dentro. O sublinhado some junto com o piscar. Para ir à Codificação, clique no grifo e use **abrir na Codificação →**. Com a caixa **grifos** desmarcada, o documento abre no topo.
- **Filtro por categoria**: restringe aos documentos que atendem certos atributos.
- **Co-ocorrência com:** mostra só os trechos em que o código selecionado se sobrepõe a outro (ou a mais dois, com **e também…**).
- **Aceitar no gabarito** *(admin, projeto coletivo)*: consolida um trecho individual direto na camada final, sem ir à Reconciliação.

---

## 10. Gráficos

![A aba Gráficos, no gráfico de Frequência: quantas vezes cada código foi usado. À esquerda, os filtros por categoria e "Ignorar censura"; no topo, as demais abas (Nuvem, Co-ocorrência, Cobertura, etc.) e a exportação em SVG/PNG.](manual-img/06-graficos.png)

A aba **Gráficos** é um explorador: filtros à esquerda, um gráfico por vez à direita (escolhido nas abas). Todos os gráficos são desenhados em SVG (sem bibliotecas) e podem ser **exportados em SVG ou PNG**.

### Abas disponíveis
| Aba | O que mostra |
|---|---|
| **Frequência** | Quantas vezes cada código foi usado |
| **Nuvem** | Nuvem de palavras dos trechos codificados (cor do código predominante) |
| **Co-ocorrência** | Matriz de pares de códigos que se sobrepõem |
| **Código × Categoria** | Cruzamento de um código com uma categoria (heatmap) |
| **Cobertura** | % do corpus coberto por cada código |
| **Tempo** | *(se houver categoria de data)* distribuição ao longo do tempo |
| **Codificadores** | *(só coletivo)* produção e concordância entre pesquisadores |

### Filtros (coluna esquerda)
- **Por categoria**: restringe **todos** os gráficos aos documentos que passam ("X de Y documentos no filtro").
- **Ignorar censura**: **ligado por padrão**; remove dos gráficos os trechos de códigos de censura.
- **Texturas nas barras**: sobrepõe hachuras às barras, para distinguir cores parecidas (útil
  para quem tem daltonismo). Vale para as abas de barras e **sai junto no SVG/PNG exportado**.
- **Nuvem**: uma árvore com caixas seleciona de quais códigos vem o vocabulário (marcar um código marca a subárvore); abaixo dela, a lista de **palavras ignoradas** (veja adiante).
- **Co-ocorrência**: dois seletores escolhem os eixos **X** (colunas) e **Y** (linhas); vazio = os 12 mais frequentes.

No alto, ao lado das abas, ficam **Ver:** e **Top:** (10/25/50/Todos; na Nuvem, **Palavras:**), que refinam o recorte.

> **Do gráfico para os trechos.** Clique numa **barra** (Frequência, Cobertura, Concordância) ou numa **célula** (Co-ocorrência, Código × Categoria) para abrir a **Leitura** já naquele código: o filtro de categorias e o recorte "Ver:" viajam junto, então os trechos exibidos batem com o número do gráfico.

### Palavras ignoradas na nuvem

![A aba Nuvem: à direita, a nuvem de palavras dos trechos codificados, com o tamanho proporcional à frequência e a cor do código predominante; à esquerda, no fim do painel, a seção "Palavras ignoradas" com duas palavras na lista (entrevistad\* e escritório), o campo para acrescentar outras, "limpar lista" e a opção "Usar a lista padrão (português)".](manual-img/06b-graficos-nuvem.png)

A nuvem já descarta as palavras funcionais do português (*que*, *para*, *com*...), mas numa entrevista o que domina costuma ser outra coisa: "entrevistado", "pesquisador", "moderador", o nome de quem fala. A lista de **palavras ignoradas**, no painel esquerdo da aba **Nuvem**, resolve isso:

- **Clique numa palavra da própria nuvem** para tirá-la dali; ela vira um item da lista, e o **✕** ao lado devolve a palavra à contagem.
- **Termine com `*` para pegar as variações**: `entrevistad*` cobre *entrevistado*, *entrevistada* e *entrevistados*. (A nuvem não faz lematização — conta formas, não lemas.)
- A lista **pertence ao projeto**: viaja no `.qualilab` e, em pesquisa coletiva, vale para a equipe, como as demais decisões de método.
- **Usar a lista padrão (português)** pode ser desmarcado: corpus em outro idioma, ou análise em que as palavras funcionais são justamente o objeto.

A lista muda **só o que a nuvem conta e desenha** — nada de codificação é alterado.

---

## 11. Memos

![A aba Memos: à esquerda, os alvos das notas (memo do projeto, documentos, códigos, trechos anotados e as seções de IA); à direita, o memo do projeto em edição, com salvamento automático.](manual-img/07-memos.png)

A aba **Memos** guarda **notas analíticas**, texto livre que você anexa a um alvo do projeto, compartilhado entre os membros e com salvamento automático. Se a codificação **organiza** o material, o memo é onde a **interpretação acontece**: é aqui que você registra o que um código quer dizer, uma hipótese que surgiu, uma dúvida a resolver. Memoar cedo e com frequência é um dos hábitos que mais distinguem uma boa análise qualitativa. A coluna da esquerda navega por alvo:

- **Memo do projeto**: uma nota geral do projeto (rascunho livre; veja o aviso sobre a IA abaixo).
- **Documentos**: uma nota por documento.
- **Códigos**: uma nota por código (sua definição, regra de aplicação etc.).
- **Trechos anotados**: a nota ancorada num **grifo** específico (a seção aparece quando há alguma). Escreve-se pelo **botão direito sobre o grifo → "Anotar trecho (nota analítica)"**, ou aqui nos Memos. Em pesquisa coletiva ela é **compartilhada**: você pode anotar o grifo de qualquer colega que consiga ver (o menu mostra de quem é o grifo), e a equipe lê e edita a mesma nota. Sob **codificação cega** isso não se aplica, porque você não vê os grifos alheios, nem as notas deles. *(O grifo anotado não ganha marca própria no leitor, mas a nota aparece ao passar o mouse sobre ele e, na Leitura ▸ Documentos, ao clicar nele; você também a reencontra nesta seção ou no [Relatório Interativo](#121-relatório-interativo-ati).)*

No [Relatório Interativo (ATI)](#121-relatório-interativo-ati), a **nota de trecho** é o que aparece ao clicar num grifo, e a **nota de código** aparece na legenda (em árvore): é assim que as duas alimentam a transparência ativa.

**Seções de IA** (abaixo das anteriores). **Memo para a IA** e **Prompts salvos** somem quando a IA está desativada no projeto; **Conversas salvas** e **Memória do projeto** ficam sempre, porque são registro do que houve.

- **Memo para a IA**: o contexto do projeto escrito **para a IA**, injetado nos prompts por padrão. É **diferente** do *Memo do projeto* comum, que **deixou de ser enviado automaticamente** à IA (virou rascunho livre): se você quer que a IA leve o objetivo da pesquisa em conta, escreva-o aqui.
- **Prompts salvos**: a sua **biblioteca de prompts** (os que você salva na tela [Analisar com IA](#173-analisar-com-ia-leitura-assistida-do-material)): abra, renomeie ou apague cada um.
- **Conversas salvas**: cada conversa do [Analisar com IA](#173-analisar-com-ia-leitura-assistida-do-material) que você guardou, aberta por inteiro ao clicar.
- **Memória do projeto**, o **diário de insights da IA**: memórias curtas (fatos/decisões) que entram no contexto entre sessões; você adiciona à mão ou aprova as que a IA sugere, e liga/desliga quais usar.

> **Com codificação cega ou distribuição de documentos** ligada (ver [Colaboração](#13-colaboração)), as **Conversas salvas** e a **Memória do projeto** ficam **isoladas**: cada pessoa vê só as próprias e as do **gabarito**, e nas análises dela entram só essas memórias. O administrador vê todas, para revisar, e em cada conversa ou memória tem **Consolidar no gabarito**: a partir daí ela vale para a equipe (aparece como *da equipe (gabarito)*) e entra também nas análises dos outros; **Devolver ao individual** desfaz. O que está no gabarito só o administrador apaga ou liga/desliga. Mesmo para o administrador, a memória individual de um membro só entra nas análises depois de consolidada. Tudo isso é imposto pelo servidor.

### 11.1. Histórico do projeto (a trilha de auditoria)

A última entrada da coluna, fora das seções de IA, é o **Histórico do projeto**: a **trilha de auditoria do processo**. É uma lista de frases, da mais recente para a mais antiga, com o que **alterou** o projeto, cada uma com data e autor: importações e mesclagens de arquivo, mesclagens e divisões de código, exclusões (documento, código, categoria, limpar conteúdo), edições de texto com reancoragem dos grifos, aplicações em lote (Repetir Codificação e as telas de IA), consolidações da Reconciliação, mudanças de tipo e configuração, criação e restauração de espelhos, renomeação do projeto, entradas, saídas e mudanças de papel de membros (na nuvem) e exportações. Há um **filtro por operação** e uma **busca por texto**: digite o nome de um código para ver o que já aconteceu com ele. **Exportar CSV** baixa a lista inteira (frase legível + detalhe em JSON).

O que o histórico **não** faz, e está escrito no alto da tela: **não desfaz** nada (é registro, não máquina do tempo; o Ctrl+Z segue desfazendo só a última codificação), **não guarda o conteúdo** do que foi apagado (só nomes e contagens: nenhum trecho do corpus viaja nele) e **não registra** leitura nem navegação. A codificação aplicada uma a uma não entra: ela já fica registrada na própria codificação, com autor e data.

Ele **viaja no `.qualilab`** e **sobrevive ao "Limpar conteúdo"**; reimportar o mesmo arquivo não o duplica. Na nuvem é **só-acréscimo** (ninguém edita nem apaga uma linha pela API, nem o administrador) e segue a visibilidade das codificações: sob [codificação cega](#13-colaboração), cada pesquisador vê os próprios eventos e os de equipe, e o administrador vê tudo. O histórico começa no primeiro evento registrado depois da versão 1.4.51; a primeira linha diz que o que veio antes não foi gravado. O resumo dele entra no [Relatório](#126-histórico-do-processo).

---

## 12. Relatório

![A aba Relatório: na coluna esquerda, as três saídas (Relatório Interativo/ATI, Relatório Padrão e Web Annotation/W3C) e a opção de ocultar autoria; à direita, a prévia ao vivo do relatório interativo.](manual-img/08-relatorio.png)

A aba **Relatório** é o **hub de publicação**. Na coluna esquerda você escolhe entre três saídas. Em projeto coletivo, o Relatório Padrão segue o recorte **Ver** escolhido no painel; o Interativo (ATI) e o W3C usam o gabarito quando ele existe e, sem gabarito, as camadas individuais. Em todas, trechos de **censura** saem mascarados. As saídas de transparência (ATI e W3C) ainda oferecem **Ocultar autoria (revisão cega)**, que omite os nomes de quem codificou, útil para publicar sem expor a equipe. *Atenção: isso não anonimiza o conteúdo dos documentos. Veja [Dados sensíveis e responsabilidade](#dados-sensíveis-e-responsabilidade).*

### 12.1. Relatório Interativo (ATI)
Uma **página HTML auto-contida** (sem servidor): cada documento aparece com os trechos grifados clicáveis. Clicar num **grifo** abre, num painel lateral, a **nota daquele trecho** (a *nota analítica por trecho* da [seção 11](#11-memos)); um trecho sem nota própria mostra "sem nota", e a definição do código fica na legenda. Os **títulos de documento** e os **códigos da legenda** abrem, no mesmo painel, o memo do documento e o memo do código. A **legenda de códigos vem em árvore** (mesma hierarquia do [Esquema](#7-esquema)), recolhível e com filtro, para escalar a projetos grandes; documentos vêm colapsados. É o equivalente ao *overlay* da **Annotation for Transparent Inquiry (ATI)** do QDR, mas hospedável por você (ex.: GitHub Pages, Dataverse como anexo).

### 12.2. Relatório Padrão
Um **montador**: marque as seções na coluna esquerda e o texto se monta ao vivo. Seções: resumo, lista de documentos, contagens e listas do esquema, frequência de códigos, distribuição por categoria, trechos por código, códigos não utilizados. Depois:
- **Copiar texto**: texto simples pronto para colar em Word/Google Docs.
- **Imprimir / PDF**: abre a impressão do navegador (força tinta escura sobre branco, mesmo se o app estiver em tema escuro).
- Opção de **creditar o QualiLab** no resumo.

### 12.3. Web Annotation (W3C)
Exporta as anotações no padrão aberto **[W3C Web Annotation Data Model](https://www.w3.org/TR/annotation-model/)** (JSON-LD): cada trecho vira uma anotação com seletor de posição/citação + nota analítica. É a "língua de dados" comum ao ATI, ao [hypothes.is](https://web.hypothes.is/), ao Anno-REP e ao Dataverse, interoperável sem casar com nenhuma ferramenta.

### 12.4. Antes de publicar: trabalhe no laboratório, publique de uma cópia

Este é o fluxo recomendado, e ele resolve um problema que nenhuma ferramenta resolve sozinha.

**O problema.** A censura protege **o que você marcou dentro do texto**. Ela não toca em três coisas que viajam em toda saída, inclusive no Relatório Interativo e no W3C:

- o **título do documento** (é ele que aparece como cabeçalho de cada documento no relatório interativo);
- os **valores de categoria** (cargo, cidade, escritório, órgão);
- os **memos** (é comum anotar "o entrevistado da Tal & Qual disse que...").

Num caso real de teste, o corpo do documento saía com o nome do escritório mascarado e o título dizia, em letras garrafais, *"ENT-01 — Dra. Fulana de Tal, sócia fundadora (Tal, Qual & Associados, São Paulo)"*. A máscara estava perfeita e inútil.

**O fluxo.** Mantenha **dois projetos**:

1. o **laboratório**, onde você trabalha com o material como ele é (nomes reais nos títulos, tudo à mão para você se orientar);
2. a **cópia de publicação**, que é o que sai para fora.

Para criar a cópia: **exportar ▾ → .qualilab**, depois crie um projeto novo (na nuvem: **trocar projeto → Criar projeto**; no modo arquivo: pílula do projeto → **Sair deste arquivo** → **Novo arquivo**) e **importar ▾ → .qualilab** nele. Agora limpe a cópia:

- **renomeie os documentos** para rótulos sem identificação (`ENT-01`, `GF-02`): a chave que liga rótulo a pessoa fica **fora** do QualiLab, com você;
- revise os **valores de categoria**: troque "Tal, Qual & Associados" por "escritório de grande porte", ou o que o seu desenho de pesquisa exigir;
- releia os **memos**, que é onde nome próprio aparece sem ninguém perceber;
- confira a **censura** no corpo (veja abaixo por que ela costuma estar incompleta).

Depois exporte pela aba **Relatório**. As prévias de ATI e W3C são **ao vivo**: o que você vê ali é exatamente o que sai, então use-as como conferência final.

**Por que uma cópia e não um "modo publicação" dentro do app.** Foi uma decisão deliberada. Um modo desses guardaria, para cada título, valor e memo, uma versão real e uma versão publicável, e você exportaria uma **transformação que não consegue ver**. Pior: o próprio mapeamento entre as duas versões se tornaria o dado mais sensível do projeto. Com a cópia, **o que está na tela é o que sai**. É mais confiável justamente porque é mais manual.

> **O jeito mais barato é prevenir.** Nomear os documentos como `ENT-01` **desde o início** economiza toda essa limpeza, porque não há renomeação em lote: na cópia, os títulos se corrigem um por um. Nove documentos são dois minutos; trezentos, não.

**Uma frase para levar:** o QualiLab **não anonimiza**. Ele mascara o que você marcou, nas saídas de transparência e no que vai para a IA. O resto é decisão metodológica sua, tomada na cópia de publicação.

### 12.5. Declaração sobre uso de IA

No painel esquerdo há a caixa **"Incluir informações sobre uso de IA"**, **ligada por padrão** (vale nas três saídas). Com ela marcada, as três saídas — Relatório Padrão, Relatório Interativo e Web Annotation — levam um bloco curto com **o que o seu projeto registra**.

Ele **relata, não promete**, e isso não é preciosismo de redação: uma frase do tipo "este projeto declara não usar IA desde tal data" pressupõe que houve uso antes, o que é falso no caso mais comum — o projeto que nasceu sem IA. O bloco diz duas coisas, e as mantém separadas:

- se os recursos de IA **estiveram disponíveis** neste projeto (e, quando estão restritos agora, para quem);
- **quantas conversas e memórias de IA** estão registradas.

São fatos diferentes. Um projeto que ativou a IA e nunca a usou aparece como tendo tido os recursos disponíveis, **sem** conversas registradas — não como tendo usado. E um projeto que nunca ativou diz exatamente isso, sem data e sem promessa.

O bloco também carrega o seu próprio limite: ele descreve **o que passou pelo QualiLab**, e não é garantia técnica de que nada foi levado a outra ferramenta por fora.

Desmarcando a caixa, o bloco simplesmente não sai, e o app não insiste. Vale saber que, se você usou IA e não declara, isso é uma escolha sua sobre como reportar a sua pesquisa — a ferramenta oferece o caminho honesto como padrão e não fiscaliza ninguém.

Para desligar a IA do projeto (e não só declará-la), veja [17.7](#177-desligar-a-ia-neste-projeto).

### 12.6. Histórico do processo

Ao lado da caixa de IA há **"Incluir o histórico do processo"**, também **ligada por padrão**. Com ela marcada, as três saídas levam um resumo do que o [histórico do projeto](#111-histórico-do-projeto-a-trilha-de-auditoria) registra: quantas operações, desde quando e de que tipo (importações, mesclagens e divisões de código, exclusões, edições de texto, aplicações em lote e quantas delas por IA, consolidações, mudanças de configuração, exportações). É o bloco que um parecerista ou um comitê lê para saber **como** o projeto chegou ao estado publicado.

Como o bloco de IA, ele **relata e leva o próprio limite junto**: diz que registra operações feitas pelo QualiLab, não a leitura nem a navegação, e que não guarda o conteúdo do que foi apagado. Desmarcando a caixa, o bloco não sai.

### 12.7. Desenho do estudo

Quando o projeto declara que **as categorias são metadado do desenho** (ver [codificação cega](#13-colaboração)), as três saídas ganham um bloco **"Desenho do estudo"** dizendo isso: que o gabarito das categorias ficou visível aos membros mesmo sob cego, que o gabarito das codificações de trecho continuou oculto, e se a codificação cega está ligada ou desligada no momento do relatório. Esse bloco **não tem caixa para desligar**, de propósito: um estudo que rodou cego com o gabarito de categoria à vista precisa dizê-lo, senão a seção de métodos afirma um desenho mais limpo do que o executado. Com o interruptor desligado, o bloco simplesmente não existe.

---

## 13. Colaboração

*(Projeto coletivo, modo nuvem.)* O grupo ainda não tem nuvem? Comece por [2.4](#24-criar-a-nuvem-do-seu-grupo-supabase).

### Convidar pessoas
Abra a **pílula do projeto** (cabeçalho) → ali está o **código de acesso**. Compartilhe-o; quem recebe entra por **"Meus projetos" → Entrar com código**. No modo nuvem, o código também aparece na própria pílula (`nuvem · Projeto · CÓDIGO · coletivo ▾`). Quem entra pelo código de acesso entra sempre como **membro**.

#### Convite com papel fixo
*(Só admin, modo nuvem.)* Quando a pessoa já deve entrar com outro papel — um coorientador como **administrador**, um parecerista como **somente leitura** —, use o card **Convite com papel fixo**, logo abaixo do código de acesso. Escolha o papel, clique em **Gerar convite** e compartilhe o código que aparece: quem entrar com ele já recebe aquele papel, sem você precisar ajustar depois.

- **E-mail (opcional)**: preenchendo, o convite fica **travado** naquela pessoa — só quem entrar com aquele e-mail consegue usar o código. Quem tentar com outro recebe a mesma mensagem de "código inválido" de sempre, que é deliberado: o app não revela a quem o convite se destina.
- Ao escolher o papel, o card mostra o que quem entrar com ele vai poder fazer neste projeto: a mesma lista que vai no e-mail, gerada da [matriz de papéis](#o-que-cada-papel-pode-fazer-decidido-na-criação).
- **O QualiLab não envia e-mail nenhum.** A entrega é sua: copie o código e mande pelo canal que quiser, ou, se o convite tiver e-mail, clique em **abrir e-mail** — isso só monta a mensagem (com o código e o papel já escritos) e abre **a sua própria** caixa de saída, no seu programa de e-mail. Nada passa pelo servidor. O botão **copiar link** dá um link que já leva o código; numa nuvem privada ele leva também o servidor, e quem abre só confere e confirma. Na nuvem pública, quem abre o link vê na tela de entrada o cartão **Você recebeu um convite para um projeto**, com o botão **Continuar para a nuvem pública**: ali cria a conta (ou entra) e cai em **Entrar no projeto** com o código preenchido.
- Por padrão o convite é de **uso único**; marque **reutilizável** para o mesmo código servir a várias pessoas (útil para uma turma inteira que entra com o mesmo papel).
- Os convites ficam listados no card, com o papel, o destinatário e quantas vezes foram usados. **Revogar** (🗑) invalida o código para quem ainda não entrou.

### Gerenciar membros e o projeto
Ainda na pílula do projeto, o admin pode: ver a **lista de membros** e mudar papéis (**administrador**, **membro** ou **somente leitura**; o projeto nunca fica sem administrador), **renomear**, **limpar conteúdo**, **excluir** o projeto, mudar o **tipo** e ajustar a **conexão** (credenciais Supabase).

### O que cada papel pode fazer (decidido na criação)
*(Projeto coletivo na nuvem.)* Ao criar um projeto coletivo, o formulário pergunta o **tipo de estudo** e mostra uma **matriz** em duas partes. **Papéis**: o que quem entra como **somente leitura** e como **membro** pode fazer (comentar, codificar e responder categorias, adicionar documentos, criar e editar códigos, editar o verbete, usar os painéis de IA), marcado = pode; administradores fazem tudo. **Desenho do estudo**: as decisões com nome próprio, codificação cega, distribuição restritiva e categorias como metadado do desenho, marcado = ligado. Os quatro tipos de estudo (**equipe aberta**, **confiabilidade entre codificadores**, **dividir o corpus**, **painel de juízes**) só preenchem a matriz de uma vez; ela continua editável e mostra o que o tipo fez. O que é da administração por construção (esquema, gabarito, exclusões, importação, equipe, espelhos) fica recolhido embaixo, para você ver o que **não** está em jogo.

Por que na criação: o que alguém já viu não se desvê. Um projeto que nasce aberto e só depois liga a codificação cega já contaminou quem entrou antes. Com a matriz decidida no início, o **convite** já vai com as regras em vigor — e o e-mail do convite lista o que aquele papel vai poder fazer, gerado da própria matriz. É o **servidor** que aplica cada linha (não a tela): um membro sem "codificar" recebe recusa do banco, não só um botão escondido. Dá para mudar depois, no hub do projeto (**Distribuição e sigilo → Distribuir documentos… → Como este projeto controla o acesso**); a mudança entra no histórico do projeto. Sem mexer em nada, o comportamento é o de sempre: membro faz tudo, somente leitura lê e comenta.

Desmarcar **Edita o verbete dos códigos** para os dois papéis **trava o verbete**: só a administração edita a definição dos códigos (ler continua livre), o hub mostra a pílula **verbete travado** e ligar ou desligar fica no histórico. A linha **Usa os painéis de IA** fica desabilitada quando a IA do projeto está desativada ou restrita à administração.

### Distribuir documentos e codificação cega
*(Só admin, projeto coletivo na nuvem.)* No hub do projeto, o card **Distribuição e sigilo → Distribuir documentos…** abre uma **matriz de documentos × pesquisadores**, onde você marca quem codifica o quê. Um selo **C** mostra quem **já codificou** cada documento; o botão de **rodízio automático** distribui tudo de uma vez (1 ou mais pessoas por documento). Sozinha, a matriz é só um **plano de trabalho**: ela vira regra quando você marca, na parte **Desenho do estudo** da matriz de acesso no alto do mesmo modal, uma das duas decisões (**independentes**):

- **Distribuição restritiva**: cada pesquisador só **enxerga** os documentos atribuídos a ele. Serve para **dividir o corpus** (cada um cuida da sua parte, ninguém codifica em duplicidade). Documento sem ninguém atribuído fica só com os administradores; desligada, todos veem o corpus inteiro.
- **Codificação cega (*true blind*)**: cada pesquisador só **enxerga as próprias** codificações e respostas. Para **confiabilidade entre codificadores**, atribua o **mesmo** documento a duas pessoas (fica duplo-cego). Enquanto está ligada, o gabarito também fica oculto para os membros (revelá-lo no meio contamina); desligue para reconciliar em conjunto. Administradores continuam vendo tudo.
  - **As marcas de censura são a exceção**: sob codificação cega, todo membro recebe as marcas de censura dos documentos que vê, mesmo as feitas por outra pessoa, para que o texto sensível saia mascarado da IA e dos artefatos de transparência. Elas mostram **onde** há censura e **quem** marcou, e não revelam as codificações nem as notas de ninguém.
  - **Categorias como metadado do desenho** (terceira linha do Desenho do estudo; só fica disponível com a codificação cega ligada): ligue quando as categorias do seu estudo descrevem o material (plataforma, perfil sorteado, tema, linha de atendimento) e não são resposta de codificador. Com ele ligado, o **gabarito das categorias** fica visível aos membros mesmo sob cego; sem ele, um codificador cego abre o documento com todas as categorias em branco e sem saber de que material se trata. **Só as categorias mudam**: o gabarito das codificações de trecho, e a nota analítica de quem codificou, continuam ocultos sob cego, sempre. Pense antes de ligar (saber de que plataforma veio um trecho pode enviesar a leitura) e saiba que o [Relatório](#127-desenho-do-estudo) passa a declarar essa escolha.

> As duas regras são impostas pelo **servidor**, não só escondidas na tela: o membro não alcança pela API o que está oculto (nem o texto do trecho, nem o PDF, nem a **nota analítica** escrita sobre um trecho que ele não pode ver). Para o membro em projeto cego somem o filtro **"Ver:"** e a aba **Reconciliação**. Mudanças na distribuição aparecem ao **recarregar** (não em tempo real). É recurso **só da nuvem coletiva** (depende de contas de vários pesquisadores) e **não** viaja no `.qualilab`.

> As **conversas e memórias de IA** seguem a mesma lógica: sob qualquer das duas regras, cada membro vê só as suas e as do gabarito (ver [Memos](#11-memos)).

### Enviar para a nuvem
Se o projeto ativo for **rascunho** ou **arquivo**, a pílula mostra **"Enviar para a nuvem"**: cria um projeto novo na nuvem e copia tudo (documentos, categorias, códigos, codificações, memos) de uma vez, sem exportar/importar `.qualilab` na mão. O formulário pergunta o tipo do projeto e, se for coletivo, mostra a mesma matriz de papéis. Os **PDFs originais** só sobem se você marcar **Enviar também os PDFs originais**.

### Tempo real (e seus limites)
**Codificações** e **respostas de categoria** sincronizam ao vivo entre colaboradores. Já mudanças no **esquema de categorias** ou na **árvore de códigos** só aparecem para os outros ao **recarregar a página**.

---

## 14. Minha conta

![Minha conta: o nome de exibição, o idioma da interface e o card "IA: sua chave e modelo" (BYOK), com a escolha de provedor (o OpenRouter entre eles), o campo da chave de API e o modelo.](manual-img/11-conta.png)

Clique no **seu nome** no cabeçalho para abrir **Minha conta** (funciona **em todos os modos**: nuvem, rascunho e arquivo):
- Trocar o **nome de exibição** (usado nas codificações).
- Alterar a **senha** (só contas com e-mail; some nos modos rascunho/arquivo).
- Ver **todos os seus projetos** num lugar só, com ações diretas: abrir, renomear (admin), sair ou excluir (admin).
- Configurar a sua **chave/modelo de IA** (BYOK), incluindo o **Ollama local** (ver [seção 17](#17-codificar-e-analisar-com-ia)).
- Escolher o **idioma da interface**: automático (do navegador), português, inglês ou espanhol (ver abaixo).
- **Sair da conta** (só no modo nuvem). Se houver uma **chave de IA guardada neste navegador**, o app pergunta se você quer **apagá-la também**: a chave fica no navegador, não na conta, e num computador compartilhado quem usar depois poderia usá-la, com o gasto na sua conta do provedor. Apagar tira só a chave; provedor e modelo ficam, e na próxima vez basta colar a chave de novo.

### Idioma da interface

O QualiLab existe em **português, inglês e espanhol**, e o padrão vem do **seu navegador**:
usa o primeiro idioma suportado da sua lista de preferências, ou inglês quando nenhum é suportado. Você não precisa configurar
nada: o seletor em **Minha conta** serve para escolher o contrário, ou voltar ao automático. Trocar **recarrega a**
**página**.

Quatro coisas que vale saber:

- **As versões em inglês e espanhol foram traduzidas com IA.** A interface diz isso em **Minha
  conta**, sob o seletor, e no rodapé da tela de entrada; na dúvida, a versão em português é a referência.
- A escolha é **sua e fica neste navegador**. Ela **não viaja no projeto**: dois pesquisadores da
  mesma equipe podem ler o **mesmo** projeto em idiomas diferentes.
- **Números e datas acompanham o idioma** (em inglês, `1.234` aparece como `1,234`).
- **O que você escreveu não muda de idioma**, e isso é de propósito: nomes de documentos, de
  códigos e de categorias, os valores que você preencheu e os seus memos são material de
  pesquisa e saem como você os escreveu. As respostas **Sim/Não**, **Não informado** e **Outros**
  ganham rótulo traduzido na tela **sem mudar o que está gravado** — assim uma resposta
  preenchida em português e outra em inglês continuam sendo a **mesma** resposta na comparação
  entre codificadores.

Duas exceções, e as duas são deliberadas: os **pedidos que o QualiLab faz à IA** continuam em
português (e as respostas dela também), e a marca de **trecho censurado** continua em português
dentro dos **arquivos exportados**, para que o mesmo arquivo não mude de conteúdo conforme o
navegador de quem o gerou. Já o **apêndice de transparência** acompanha a interface: quem
trabalha em inglês entrega um apêndice em inglês.

> É por Minha conta que você chega à configuração de IA em **qualquer modo**, inclusive offline, para apontar o **Ollama local**.

> Esqueceu a senha? Não precisa estar logado: use **Esqueci minha senha** na tela de acesso (ver [seção 18](#18-solução-de-problemas)). Já o **e-mail** da conta não pode ser trocado no app.

---

## 15. Importar e exportar

Os menus ficam no cabeçalho. **exportar ▾** aparece quando há documentos; **importar ▾** aparece sempre (menos para o papel somente leitura), e os dois itens de planilha que trabalham sobre documentos existentes só aparecem quando já há documentos.

### Exportar (menu "exportar ▾")
| Item | O que é |
|---|---|
| **.qualilab (projeto completo, nativo)** | Tudo (documentos e PDFs originais, categorias, valores, códigos, codificações, memos, conexões, discordâncias, conversas e memórias de IA e o histórico do projeto) para reabrir no QualiLab. É o backup completo do projeto |
| **JSON (projeto)** | Documentos, categorias e valores, códigos e codificações (com camada, autor e página), num JSON legível por script. Não leva memos, IA, histórico nem conexões: para backup, use o `.qualilab` |
| **CSV (trechos codificados)** | Um trecho por linha (documento, código, camada, autor) |
| **CSV (atributos por documento)** | Um documento por linha, com os valores de categoria. **Tem caminho de volta**: preencha na planilha e reimporte, ver [abaixo](#preencher-categorias-numa-planilha-e-trazer-de-volta-passo-a-passo) |
| **QDPX (ATLAS.ti / MAXQDA / NVivo)** | Padrão REFI-QDA; na hora de exportar você escolhe quais codificações levar (ver abaixo) |
| **QDC (codebook REFI-QDA)** | Só o livro de códigos |

> **O que acontece com as categorias no QDPX.** O padrão REFI-QDA guarda **um valor por documento por atributo**, sem autor e sem tipo rico. Na prática: viaja o **gabarito** (as respostas individuais de cada pesquisador ficam só no `.qualilab`); **Número**, **Sim/Não** e **Data** saem tipados (Integer/Float, Boolean, Date) e chegam ordenáveis do outro lado — mas só quando **todos** os valores daquela categoria cabem no tipo: basta um "Não informado", ou uma data sem o dia, para a categoria inteira sair como texto, porque um pacote com valor fora do tipo é recusado inteiro por importadores estritos. Os demais tipos saem como **texto**, com o tipo real numa descrição que só o próprio QualiLab lê de volta; e uma **Caixa de Seleção** com vários valores viaja como um texto único ("a | b"), porque nem o MAXQDA nem o NVivo têm atributo de múltiplos valores. Nada disso se perde no `.qualilab`, que é o único formato sem perda.

> **Trechos com mais de um código no QDPX.** Quando **você** aplica dois códigos ao mesmo trecho, o QDPX leva **uma citação com os dois códigos** — que é como as outras ferramentas representam isso — e não duas citações idênticas sobrepostas. A **nota analítica** do trecho viaja junto e volta inteira na importação. O agrupamento é conservador de propósito em dois casos, e nos dois a citação continua repetida: quando o trecho foi codificado por **pessoas diferentes** (a outra ferramenta lê o codificador da citação, e juntar trocaria a autoria) e quando **dois códigos do mesmo trecho têm nota própria** (só cabe uma nota por citação). Na opção **Tudo junto, sem autor** (abaixo) não há autoria a preservar, e as repetições se juntam.

> **Quais codificações vão para o QDPX.** O padrão não tem camada: dentro do arquivo não há como marcar o que é gabarito e o que é de cada pessoa. Por isso, quando o projeto tem as duas camadas, ou codificações de mais de uma pessoa, o QualiLab pergunta na hora de exportar. **Só o gabarito** leva o consenso da equipe, e cada trecho chega à outra ferramenta com o nome de **quem o consolidou**, como se fosse uma codificação dessa pessoa. **As codificações de cada pessoa** vão com o nome de quem codificou, que é o que o QualCoder, o NVivo e o MAXQDA usam para **comparar codificadores**; o gabarito fica de fora. **Tudo junto, sem autor** põe gabarito e individuais numa camada só, uma codificação por trecho e código: serve ao ATLAS.ti, que atribui tudo a quem importa e, sem isso, mostraria uma citação repetida para cada pessoa que aplicou o mesmo código. Nenhuma nota de trecho se perde: um trecho com notas diferentes sai uma vez para cada nota.

> **Antes de gerar o QDPX**, a mesma janela diz quantas codificações cada opção leva e quantos documentos codificados chegariam **vazios**, que é o que acontece com "só o gabarito" num projeto em que a Reconciliação ainda não passou por todos os documentos. Ela lista também o que não cabe no formato, cada item só quando o projeto o tem (respostas de mais de uma pessoa, caixas de seleção, o histórico, os trechos de evidência das conexões e as discordâncias). As **conexões** entre códigos e categorias viajam como `<Link>`.

> **Todos os itens acima saem completos, sem mascarar nada**, inclusive os trechos marcados como **censura**. São formatos de trabalho e migração: quem exporta está levando o próprio material para outra ferramenta, e mascarar ali seria perda irreversível. As saídas de **transparência** (Relatório Interativo / W3C) ficam na aba **Relatório**, não neste menu, e essas sim mascaram. Antes de mandar qualquer coisa para fora da equipe, veja [12.4](#124-antes-de-publicar-trabalhe-no-laboratório-publique-de-uma-cópia).

### Importar (menu "importar ▾")
| Item | O que traz |
|---|---|
| **.qualilab** | Mescla um projeto exportado. Em destino **coletivo**, preserva a resposta de cada pesquisador de origem; o gabarito vira gabarito. O histórico do projeto que vier no arquivo entra sem duplicar (reimportar não o repete) |
| **QDPX** | Projeto REFI-QDA de outras ferramentas. O tipo de categoria que a origem **declara** (número, Sim/Não, data) é respeitado; o que ela declara só como texto é **inferido** (revise no esquema). Os valores de atributo entram **das duas formas** que o padrão admite (gravados no próprio documento ou num "caso" que aponta para ele), e se alguma categoria chegar **sem nenhum valor** o resumo diz quais. Inclui importação reforçada de `.qdpx` do **ATLAS.ti** com PDFs, e lê as conexões (`<Link>`) de projetos do ATLAS.ti |
| **.sqlite3 (Taguette)** | Projeto nativo do Taguette: documentos, tags (hierarquia por `/` ou `.`) e trechos. Sem atributos nem autor por trecho |
| **.qdc (codebook REFI-QDA)** | Só o livro de códigos |
| **planilha (.csv / .xlsx → documentos + categorias)** | **Cada linha vira um documento**, veja abaixo |
| **planilha (.csv / .xlsx → atualizar categorias)** | **Preenche categorias de documentos que já existem**, casando pelo nome. Não cria documento nenhum, veja abaixo |
| **planilha (.csv / .xlsx → codificar trechos)** | **Codifica trechos em documentos que já existem**: cada coluna vira um código e cada célula é o excerto a localizar no texto. Não cria documento nenhum, veja abaixo |
| **pasta do Zotero (Zotero RDF)** | **Cada referência com PDF vira um documento**; os metadados viram categorias e a referência vira memo, veja abaixo |

> Em projeto **coletivo na nuvem**, **importar é uma ação de administrador** (o import cria dados compartilhados e pode escrever o gabarito). Em rascunho, arquivo ou projeto individual, qualquer usuário importa.

> Ao importar um `.qualilab` de projeto **coletivo** num **rascunho** ou projeto **individual**, as duas camadas se fundem numa só, e a regra é por trecho: **cada codificador da camada individual continua sendo uma codificação própria** (três pessoas marcando o mesmo trecho seguem sendo três, cada uma com a sua nota), e o gabarito só entra nos trechos que não têm nenhuma codificação individual. O resumo da importação conta o que **foi gravado** e diz quantas codificações do arquivo se fundiram por essa regra.

> Se o `.qualilab` traz **memórias de IA**, o app mostra quais são e pergunta se você quer importá-las antes de gravar qualquer coisa, porque elas entram nas análises da IA como se tivessem sido registradas por você. **Importar sem as memórias** traz todo o resto, e o resumo diz quantas ficaram de fora; **Cancelar a importação** não grava nada. A pergunta não aparece para o corpus de exemplo, ao restaurar um espelho nem ao enviar o próprio projeto para a nuvem.

#### Importar uma coleção do Zotero (passo a passo)
1. **No Zotero**: botão direito na coleção → **Exportar coleção…** → formato **Zotero RDF**, com **Exportar arquivos** marcado. Ele cria uma **pasta** (um `.rdf` mais uma subpasta `files/`).
2. **No QualiLab**: **importar ▾ → pasta do Zotero** e escolha **a pasta inteira** (não o `.rdf` sozinho: sem os arquivos não há texto para codificar).
3. A tela de mapeamento mostra quantas referências têm PDF e deixa você decidir três coisas:
   - **quais metadados viram categorias.** Tipo de item, ano, autores, publicação e palavras-chave vêm marcados; idioma, DOI, URL e páginas vêm desmarcados. Você muda o tipo de cada um ou deixa de fora, e só aparecem os campos que alguma referência preencheu;
   - **o nome do documento**: "Autor (ano) · título" ou só o título. Como a lista de documentos é ordenada por nome, a primeira forma deixa o corpus na ordem de uma bibliografia;
   - **se o PDF original fica guardado** (é o que habilita "ver original", o número da página nos trechos e o OCR).
4. Antes de confirmar, abra **"O que não vai entrar"**: ali estão, pelo nome, as referências sem PDF, as com anexo que é página salva em vez de PDF, e as cujo arquivo não está na pasta.

- O texto sai do PDF do mesmo jeito que no `＋ enviar`, então tudo o que depende do PDF funciona igual. **PDF sem camada de texto (escaneado) entra vazio de propósito**: abra o documento e use **⋯ → OCR: ler páginas escaneadas ou ilegíveis** (disponível se você guardou o PDF original).
- A **referência completa, o resumo e as notas que você escreveu no Zotero** vão para o **memo do documento** (aba [Memos](#11-memos)), não para uma categoria: são texto seu *sobre* a fonte, e resumo em campo de categoria fica ilegível.
- O **ano** vira uma categoria de **Data**, então a aba **Tempo** dos [Gráficos](#10-gráficos) passa a funcionar. Quando a data da referência é ambígua (`11/13/2014` pode ser 13 de novembro ou 11 de dezembro), o QualiLab guarda **só o ano** em vez de chutar o dia.
- **Não vêm códigos nem trechos codificados**: uma biblioteca de referências não tem isso, e as marcações feitas no leitor de PDF do Zotero não saem na exportação dele.

#### Importar uma planilha (passo a passo)
1. **importar ▾ → planilha (.csv / .xlsx → documentos + categorias)** e escolha o arquivo.
2. No **modal de mapeamento**, para cada coluna escolha o papel: *(ignorar)*, **Texto (conteúdo do documento)**, **Nome do documento**, **Memo do documento**, ou **Categoria · <tipo>**.
3. É obrigatório marcar **exatamente uma** coluna como **Texto**.
4. Para categorias fechadas, as opções são deduzidas dos valores observados. Confirme em **Importar**.
- Linhas sem texto na coluna de conteúdo são ignoradas (o resumo informa quantas). O `.csv` detecta o separador (`,`/`;`/tab); o Excel importa a **primeira aba**.

> **Colunas que viram memo.** A coluna "Observações", "Parecer" ou "Resumo do caso" não é dado nem atributo: é o que **você** anotou sobre aquela linha, e texto longo em campo de categoria fica ilegível. Marque-a como **Memo do documento** e ela vai para a aba [Memos](#11-memos). Dá para marcar **várias**: o memo é então **costurado**, um bloco por coluna, na ordem em que elas aparecem na planilha. Cada bloco é identificado pelo **título da coluna** (numa planilha, o cabeçalho é a única coisa que diz o que aquele texto é) — dá para desligar numa caixa de seleção, e o modal mostra uma **prévia** do resultado antes de importar. Célula vazia não vira bloco vazio, e linha sem nenhuma dessas colunas preenchida não ganha memo.

#### Preencher categorias numa planilha e trazer de volta (passo a passo)

Responder o mesmo atributo em 200 documentos é onde a tela trabalha contra você: numa planilha, é
arrastar uma coluna. Este caminho é o **de volta** do CSV de atributos — o arquivo da ida é o mesmo
da volta, não há formato novo.

1. **exportar ▾ → CSV (atributos por documento)**. Você recebe uma linha por documento, uma coluna
   por categoria.
2. Abra no Excel (ou no LibreOffice) e **preencha as células**. Não mexa na coluna `documento`: é
   por ela que cada linha reencontra o seu documento.
3. **importar ▾ → planilha (.csv / .xlsx → atualizar categorias)** e escolha o arquivo.
4. A tela mostra **o que vai mudar antes de gravar**: quantas respostas serão preenchidas, quantas
   alteradas (com o valor atual ao lado do novo), quantas já estão iguais, e quais linhas não
   corresponderam a nenhum documento. Confirme em **Aplicar**.

O que ele faz e o que não faz:

- **Nenhum documento é criado, renomeado ou excluído.** Para criar documentos a partir de uma
  planilha, use o outro item do menu.
- **Cada linha casa com o documento de mesmo nome** (acento, caixa e espaço a mais não atrapalham).
  Nome que não existe no projeto, ou que aparece em **dois** documentos, é ignorado e listado: o
  QualiLab não escolhe por você. Se você renomeou documentos depois de exportar, exporte de novo.
- **Célula em branco não apaga nada**, porque o arquivo exportado já vem em branco no que nunca foi
  preenchido. Para esvaziar respostas de propósito, marque **"Célula em branco apaga a resposta"**.
- **Valor que ainda não existe numa categoria fechada é acrescentado às opções**, e a tela diz
  quais são antes de aplicar — é ali que se percebe um erro de digitação virando opção nova.
- **Coluna que não corresponde a nenhuma categoria nasce ignorada** (é o caso do `n_trechos`, que é
  calculado). Qualquer coluna pode virar uma **categoria nova**, escolhendo o tipo.
- **Datas**: valem `04/07/2013`, `2013-07-04`, `07/2013` e `2013` (só o ano). O que não dá para
  entender é recusado e informado, nunca chutado.
- Em projeto **coletivo**, você escolhe se está preenchendo o **gabarito da equipe** (administrador)
  ou a **sua resposta**.

#### Codificar trechos numa planilha e trazer para o projeto (passo a passo)

Muita pesquisa começa numa planilha larga: **uma linha por documento** (uma lei, um acórdão, uma
entrevista) e **uma coluna por tema**, com o excerto copiado na célula. Essa planilha já é uma
codificação — só que fora do QualiLab. Este caminho a traz para dentro **sem que você tenha de
desmontá-la** numa lista de "uma linha por trecho".

1. **importar ▾ → planilha (.csv / .xlsx → codificar trechos)** e escolha o arquivo.
2. A tela **Importar trechos por planilha** mostra uma linha por coluna, com exemplos de conteúdo.
   Para cada uma, escolha o papel:
   - **Nome do documento (casar)** — a coluna que diz de que documento é a linha. O QualiLab já
     chuta a que mais casa nomes existentes;
   - **Código · *nome*** — a coluna é um tema, e cada célula dela é um excerto daquele documento;
   - **Criar código novo (usa o título da coluna)** — para um tema que ainda não existe no projeto;
   - **(ignorar)** — como todas as colunas nascem, menos a do nome do documento.
3. A prévia responde **o que vai acontecer antes de gravar**: quantas linhas casaram um documento,
   quantos **trechos a codificar**, quais códigos serão criados, quais trechos **não foram
   encontrados** e quais linhas **não têm documento correspondente**. A lista mostra, trecho a
   trecho, o documento, o código e a citação que será marcada.
4. Confirme em **Importar**.

O que ele faz e o que não faz:

- **Nenhum documento é criado.** Cada linha tem de apontar um documento que **já existe**, casado
  pelo nome (acento, caixa e espaço a mais não atrapalham). Nome que não existe, ou que aparece em
  **dois** documentos, é ignorado e listado com o motivo. Para criar documentos a partir de uma
  planilha, use o primeiro item do menu.
- **O trecho é procurado dentro do texto do documento**, e a codificação fica ancorada no lugar
  certo — ela não é uma citação solta guardada à parte. É o mesmo mecanismo que traz os trechos de
  um `.qdpx` e o que a IA sugere.
- **O que não bate com o texto fica de fora, e é dito.** Um resumo escrito por você em vez da
  citação literal, ou um erro de OCR no documento, não é encaixado num lugar aproximado: aparece na
  lista de não encontrados, com a linha e a coluna, e o resto da planilha entra normalmente. Quando
  a localização foi **aproximada** (comum em PDF com OCR), o trecho vem marcado com **≈** na prévia
  — vale conferir esses antes de confiar.
- **Célula vazia não faz nada**, e trecho com menos de três caracteres é recusado.
- **Reimportar a mesma planilha não duplica.** O que se compara é o **par** documento + código +
  lugar no texto: se aquele trecho já está codificado com aquele código ali, ele é pulado. Então dá
  para acrescentar linhas à planilha e importar de novo. Isso vale também **dentro da mesma
  importação**, se duas colunas apontarem o mesmo excerto e o mesmo código.
- **Um trecho pode receber mais de um código** (duas colunas com o mesmo excerto e códigos
  diferentes), e um documento recebe quantos trechos a planilha tiver: diferente de categoria, que
  é uma resposta por documento, codificação **se acumula**.
- **Códigos de censura não entram na lista** de colunas: censura se marca no leitor, olhando o
  texto.
- Em projeto **coletivo**, você escolhe se está gravando no **gabarito da equipe** (administrador)
  ou na **sua camada**.

> **Por que a planilha não precisa mudar de forma.** Uma planilha "uma lei por linha, uma coluna
> por tema" já contém a mesma informação que o QualiLab guarda como documento e trechos; o que
> falta é só dizer qual coluna é qual. Fazer isso no mapeamento evita o trabalho manual de
> transformar a planilha antes de importar, que é onde os excertos costumam se perder ou se
> desalinhar do documento a que pertencem.

> Depois de importar de outra ferramenta, vale revisar o esquema de categorias (os tipos podem ter sido inferidos).

---

## 16. Salvamento, backup e modos de armazenamento

![O hub do projeto, aberto pela pílula do cabeçalho e rolado até a parte de baixo: a gestão (renomear, limpar conteúdo, excluir projeto) e as opções de armazenamento: backup automático em pasta, salvar como arquivo .qualilab, enviar para a nuvem e a conexão (Supabase). Mais acima ficam o tipo do projeto, os recursos de IA e os espelhos.](manual-img/12-projeto.png)

O QualiLab **salva sozinho** a cada ação. *Onde* ele salva depende do modo:

| Modo | Onde fica | Indicador | Quando usar |
|---|---|---|---|
| **Arquivo local** | Um `.qualilab` no disco | `arquivo ·` | Dados sensíveis, offline, sem rede |
| **Rascunho** | `localStorage` do navegador | `rascunho ·` | Só testar rápido (efêmero) |
| **Nuvem** | Supabase | `nuvem ·` | Equipes, vários dispositivos |

### Instalar como aplicativo (e abrir sem internet)

> **No Windows, o caminho mais simples é a [Microsoft Store](https://apps.microsoft.com/detail/9pd7qqgp75g2)**,
> onde o app aparece como **QualiLab QDA** (há na loja outro app chamado só "QualiLab", sem
> relação com este). É o mesmo QualiLab deste manual, e o arquivo `.qualilab` ganha nome de tipo
> e ícone próprios. Em outros sistemas, ou sem a loja, instale pelo navegador, como explicado
> logo abaixo.

**O que é isso.** O QualiLab pode ser **instalado como um aplicativo**. Pelo navegador, isso não
pede loja, instalador nem download além do que o navegador já baixou: é o próprio navegador que
guarda o site como um programa (a tecnologia se chama **PWA**, *Progressive Web App* — "aplicativo
web progressivo"). A versão da Microsoft Store é esse mesmo aplicativo, empacotado para o Windows.
É exatamente o mesmo QualiLab do endereço, com os mesmos dados; o que muda é como o **computador**
o trata: ele ganha janela própria (sem barra de endereço nem abas), ícone no menu iniciar/dock, e
aparece na barra de tarefas como qualquer outro programa — em vez de viver como uma aba perdida
entre trinta.

**Por que vale a pena instalar:**

- **Abre sem internet.** Instalado, o QualiLab abre mesmo offline — inclusive se você nunca mais
  visitou o endereço (a cópia é guardada na instalação). Com internet, ele sempre busca a versão
  atual. As bibliotecas de PDF, Word, planilha e OCR também ficam guardadas depois do primeiro uso
  de cada uma.
- **Duplo clique num `.qualilab` abre no QualiLab**: o gerenciador de arquivos passa a
  oferecê-lo como programa para o formato, como um `.docx` abre no Word.
- **Os dados locais ficam mais protegidos.** Para projetos locais com conteúdo, o app pede ao
  navegador **armazenamento persistente** — sem isso, o navegador pode limpar o rascunho e os
  PDFs guardados sob pressão de disco, sem perguntar.
- **Você não congela numa versão velha.** O app instalado continua se atualizando sozinho; quando
  há versão nova, a barra de status avisa (`nova versão disponível · recarregar`) e um clique
  atualiza, sem perder nada salvo.
- **Desinstalar é um clique** (no menu ⋯ da janela do app), e não apaga os seus arquivos
  `.qualilab`.

**Como instalar.** No Windows, abra a página do app na
[Microsoft Store](https://apps.microsoft.com/detail/9pd7qqgp75g2) (ou procure **QualiLab QDA**
no app da loja) e clique em **Obter**. Para desinstalar, faça como com qualquer programa do
Windows.

**Pelo navegador — e, no Windows, prefira o Edge.** O caminho mais curto é a faixa
**"Instalar o QualiLab"** na tela de entrada, que abre a janela de instalação do navegador. No
Windows, se você estiver no Chrome, o botão em destaque é **"Instalar pelo Edge"**: ele abre o
Edge no mesmo endereço, e é de lá que você instala (o porquê está logo abaixo). Instalar no
próprio Chrome continua a um clique, em "Instalar aqui". (A faixa só aparece quando instalar é
possível de verdade — some no Firefox e no Safari, que não instalam, e some depois que você
instala.) O caminho de sempre continua valendo: procure
**"Instalar QualiLab"** na barra de endereço (o ícone de instalar, à direita da URL; no Edge,
também em ⋯ → **Aplicativos** → **Instalar este site como um aplicativo**). O motivo do Edge
é concreto: ele registra o QualiLab no sistema como um aplicativo completo, e o arquivo
`.qualilab` ganha **nome de tipo e ícone próprios** no Explorer. Instalando pelo Chrome tudo
funciona, mas o `.qualilab` fica com o **ícone genérico de folha em branco** (uma limitação do
Chrome no Windows, não do QualiLab). No macOS esse problema do ícone não deve ocorrer.
Se você usa o Chrome no dia a dia: basta abrir o mesmo endereço no Edge uma vez, instalar por
lá, e seguir usando o Chrome para o resto — o aplicativo instalado é independente do navegador
que você navega.

Instalar **não muda onde os dados ficam**: os modos da tabela acima continuam valendo, e o modo
arquivo continua 100% no seu disco. Também **não é obrigatório** — tudo neste manual funciona
igual na aba do navegador.

### Sensibilidade dos dados: o que é seguro habilitar
Antes de escolher o modo, decida **o quanto da ferramenta você pode usar** conforme a **sensibilidade do material**. Não é uma escolha neutra. Primeiro, para onde o material vai em cada caminho:

- **Arquivo / Rascunho:** ficam **no seu dispositivo** e **não saem dele**.
- **Nuvem:** vão a um **servidor de terceiros** (Supabase) para sincronizar entre pessoas e aparelhos. Saem do seu controle direto e ficam sujeitos aos termos do provedor.
- **IA de nuvem:** os trechos que você analisar vão ao **provedor de IA** que você usar, exceto o que estiver marcado como **censura**, mascarado antes do envio ([seção 17](#17-codificar-e-analisar-com-ia)).
- **Publicação:** o que você divulgar (relatório ATI / anotações W3C) fica **público**. A censura é mascarada por padrão, mas confira antes.

Use a matriz para decidir (regra **safe-by-default**: na dúvida, trate como mais sensível):

| Nível | Exemplo | Nuvem (Supabase) | IA remota (provedor) | IA local | Publicar (ATI/W3C) |
|---|---|---|---|---|---|
| **Público / sintético** | Decisões públicas, dados já abertos, exemplo sintético | OK | OK (qualquer provedor) | OK | OK |
| **Sensível trafegável** | Entrevistas sem vedação formal; dado que você prefere proteger | OK, com ciência | Preferir a **sua própria** chave (paga/institucional) e conferir o que sai e a censura | Preferível | Caso a caso, com a censura conferida |
| **Vedado** | Comitê de ética que proíbe saída, saúde identificável, segredo de justiça | **Não** | **Não**, desligue a IA para essa análise | Só se for **local de verdade** (offline + modelo na máquina) | **Não** |

> Há um limite honesto: **privacidade total e o conjunto completo de recursos não coexistem** numa ferramenta que roda no navegador. Dado vedado empurra você para o canto **offline/arquivo**, e é nesse mesmo canto que mora a **IA local** (Ollama na sua máquina). É uma restrição real, não um detalhe.

**O que a censura e a anonimização _não_ fazem.** O QualiLab **não identifica nem mascara dados pessoais no conteúdo** dos documentos (nomes, CPF, dados de saúde). Duas coisas parecem "anonimização" mas **não são**: a **censura** mascara só os trechos que **você** marcou (não varre o texto atrás do que é sensível); a opção **anonimizar** das exportações de transparência apenas **omite a autoria**. Ou seja, confiar na censura é confiar que **você** marcou, à mão, cada detalhe identificável **antes de cada envio**, e disciplina perfeita não é um controle de segurança. Anonimizar, obter consentimento e escolher o modo adequado é **responsabilidade sua**. Duas ajudas concretas: a aba **Repetir Codificação** ([5.5](#55-censura-mascarar-trechos-sensíveis)) acha as outras ocorrências idênticas de um termo que você já censurou, e o fluxo de **projeto de publicação** ([12.4](#124-antes-de-publicar-trabalhe-no-laboratório-publique-de-uma-cópia)) cuida de título, valores de categoria e memos, que a censura não alcança.

### Modo arquivo (Chrome/Edge)
O projeto é um arquivo `.qualilab` **visível no sistema de arquivos** (qualquer pasta, HD externo, volume criptografado). Zero rede, zero `localStorage`, 100% offline. Comece na tela de entrada, em **Novo arquivo** ou **Abrir arquivo existente** (ou, logado na nuvem, em **Meus projetos → Novo arquivo… / Abrir arquivo…**). O app reabre o último arquivo na sessão seguinte (com permissão do navegador).

### Modo nuvem (Supabase): o que é, e como os dados ficam protegidos (ou não)
A **nuvem** guarda o seu projeto num banco de dados online para que ele **sincronize** entre pessoas e aparelhos. Esse banco roda no **Supabase**, um serviço de infraestrutura de terceiros (banco de dados + login) muito usado por aplicativos. O QualiLab não tem servidor próprio; ele apenas conversa com um projeto Supabase.

A pergunta que mais importa é **de quem é esse Supabase**:

- **Nuvem pública do QualiLab**, o *servidor padrão* (o que você usa ao clicar em **Conectar à nuvem pública (deprecado)**), que **será desativada em 31/12/2026** ([como levar um projeto dela](#levar-um-projeto-da-nuvem-pública-para-a-do-grupo)): os dados vão para o **Supabase do autor**. Ele mantém o serviço no ar e, por ser dono do banco, **tecnicamente consegue** acessar o conteúdo. É prático, mas significa confiar os dados a um projeto pessoal, sem garantia institucional (releia o *Aviso legal* na [seção 0](#0-a-ideia-do-qualilab)). O autor **não quer** estar nessa posição com dado sensível, daí a recomendação no fim desta seção.
- **Nuvem privada, o seu próprio Supabase** (a pílula do projeto fica **violeta**, "nuvem pessoal"): você aponta o app para um projeto Supabase **seu** (criar um é gratuito). O banco passa a ser seu; só você e quem você autorizar têm as chaves. Continua hospedado pela empresa Supabase, mas o dono dos dados é você. Crie uma na tela de entrada, em **Criar minha nuvem** (passo a passo em [2.4](#24-criar-a-nuvem-do-seu-grupo-supabase)), ou conecte a uma que já existe em **Com meu grupo → Entrar → Conectar pelo endereço e chave** (no login da nuvem pública, **Conectar a uma nuvem privada**); fora do modo nuvem, também no hub do projeto, em **Conexão (Supabase)**.

**O que protege os seus dados na nuvem:**
- **Login** (e-mail e senha, ou conta Google, via Supabase Auth): só quem tem conta entra.
- **Isolamento entre usuários** (a chamada *Row Level Security*): as regras do banco garantem que cada pessoa só enxerga os **projetos de que é membro**. Um colega não vê os seus outros projetos, e quem não foi convidado não vê nada.
- **Trânsito criptografado** (HTTPS) e **criptografia em repouso** no disco do Supabase, o padrão de qualquer serviço de nuvem sério.

**O que a nuvem NÃO faz:**
- **Não é criptografia ponta a ponta.** Os dados ficam **legíveis** para quem administra o banco: no servidor padrão, isso inclui o **autor**; no seu Supabase, inclui **você**; e, nos dois casos, a empresa **Supabase** como hospedeira. O isolamento acima protege você dos *outros usuários*, não do *dono do banco*.
- **Excluir o projeto é definitivo** (baixe um `.qualilab` antes). Antes de excluir documento, código ou categoria, ou de limpar o conteúdo, o QualiLab guarda um [espelho](#espelhos-do-projeto-ponto-de-restauração) automático, se o interruptor estiver ligado.
- **Não substitui o modo offline.** Desde a v1.4.7 o que você **escreve** sem conexão fica guardado e sobe sozinho (veja o quadro abaixo), mas **ler** continua exigindo rede: sem conexão, abrir um documento que ainda não foi carregado ou trocar de projeto não funciona. Para trabalhar de verdade sem internet, use o **modo arquivo**.

> **Se a nuvem falhar, você não perde o que estava fazendo.** Quando o servidor não responde por um motivo passageiro (conexão caiu, servidor fora do ar), a alteração **fica guardada neste navegador e continua na tela**; ela sobe sozinha assim que a nuvem responder. A **barra de status, no rodapé**, mostra **quantas estão aguardando**: clique ali para tentar na hora. Pode continuar trabalhando, e **fechar a aba não perde a fila**: ela volta quando você reabrir o projeto **com a mesma conta** (num computador compartilhado, cada conta tem a sua). Isso vale para o trabalho do dia a dia (codificações, respostas de categoria, discordâncias, notas, conversas salvas da IA, memórias e o histórico). Mudanças **estruturais** — criar/excluir documento, mexer no esquema de códigos, gestão do projeto e importações — avisam na hora se falharem, de propósito: numa pesquisa coletiva, reaplicá-las minutos depois produziria um estado que ninguém pediu. E se a nuvem **recusar** de vez uma alteração (o seu papel no projeto mudou, ou outra pessoa excluiu o alvo), aparece um aviso do que foi recusado, com atalho para baixar um `.qualilab` antes de refazer.

Vale, então, a mesma lógica de confiança da [seção 17.5](#175-para-onde-vão-os-seus-dados-provedores-e-configuração): a nuvem é ótima para colaborar e sincronizar, mas usá-la é **confiar o conteúdo a quem administra o banco**. Para dado **sensível**, prefira o **seu próprio Supabase**, o **modo arquivo** ou o **rascunho local**, onde o conteúdo não passa pelo servidor de outra pessoa — e isso vale **também quando você usa a IA**, porque com a **sua** chave o navegador fala direto com o provedor, sem intermediário — com uma exceção que é você quem escolhe, o **OpenRouter**, que é ele mesmo um intermediário ([17.1](#171-como-a-ia-funciona-aqui)). O que a IA muda é a outra ponta: o **provedor que você escolher** vê o material enviado ([17.5](#175-para-onde-vão-os-seus-dados-provedores-e-configuração)).

> **PDF original na nuvem.** Guardar os *bytes* do PDF original na nuvem (para "ver original"/OCR em outro aparelho) é **opcional** e pede um **consentimento explícito** no envio, porque aí quem administra o banco passa a poder abrir o **PDF inteiro**, não só o texto que você codificou. Sem marcar, sobe só o texto e a codificação. Para dado sensível, mantenha o PDF no **modo arquivo**.

### Espelhos do projeto (ponto de restauração)
Um **espelho** é o projeto inteiro num instante (documentos, categorias, códigos, codificações, memos, conexões, discordâncias, conversas e memórias de IA), guardado ao lado do projeto para **restaurar** depois. Fica em **pílula do projeto → Espelhos do projeto**.

- **Espelhar agora** (com um rótulo opcional) cria um espelho manual; manuais ficam até você excluir.
- **Automáticos**: antes de limpar o conteúdo, excluir documento, código ou categoria, mesclar ou dividir código (no Esquema ou pela IA) e editar o texto de um documento, o QualiLab espelha sozinho, no máximo um a cada 10 minutos. Antes de **restaurar**, espelha sempre, mesmo com o automático desligado. Ficam os 5 automáticos mais recentes.
- **O automático tem interruptor** no mesmo cartão, ligado por padrão: cada espelho é uma cópia do texto e da análise (sem os PDFs) e, com os 5 automáticos, o projeto pode ocupar cerca de 1,5× o tamanho; no modo arquivo é o próprio `.qualilab` que cresce. Desligar é decisão do projeto (administrador) e fica no histórico; os manuais continuam disponíveis.
- **Restaurar** troca o projeto inteiro pelo retrato. O estado atual é espelhado antes (dá para desfazer a própria restauração), e o [histórico do projeto](#111-histórico-do-projeto-a-trilha-de-auditoria) registra a restauração: **ele nunca é restaurado**, é o registro de que a restauração aconteceu. Restaurar é ato de administrador.
- **O que o espelho não guarda**: os PDFs originais (o PDF de um documento excluído não volta; o texto e a análise voltam) e o histórico. A [declaração sobre uso de IA](#175-para-onde-vão-os-seus-dados-provedores-e-configuração), a equipe e a distribuição de documentos não mudam ao restaurar.
- **Onde mora**: no rascunho, no armazenamento do navegador (fora do limite do `localStorage`); no modo arquivo, **dentro do próprio `.qualilab`**, então o arquivo cresce com cada espelho; na nuvem, numa tabela e num bucket próprios, e só administradores criam, restauram e excluem.
- **Não é backup externo**: perdido o lugar do projeto, perdem-se os dois. Para uma cópia fora, continue exportando o `.qualilab` (abaixo).

### Backup automático em pasta (modo rascunho, Chrome/Edge)
Mantém um `backup-automatico.qualilab` sempre atualizado numa pasta sua, como espelho do `localStorage`. Ative em **pílula do projeto → Backup automático em pasta → Escolher pasta…**.

### Salvar/baixar manualmente
**exportar ▾ → .qualilab (projeto completo, nativo)** baixa o projeto inteiro a qualquer momento, em qualquer modo. Bom para versões e backups manuais. (O mesmo arquivo é oferecido pelo atalho da faixa de erro, quando o salvamento automático falha.)

### Quando o salvamento falha
Se o navegador não conseguir gravar (`localStorage` cheio, permissão de pasta revogada, disco removido), aparece uma **faixa vermelha persistente** avisando que as últimas alterações **não** foram salvas, com um atalho para **baixar .qualilab** na hora. Ela só some quando um salvamento volta a funcionar. **Não ignore esse aviso**: baixe o backup antes de continuar.

### Modo nuvem offline
A pílula do projeto fica âmbar quando a conexão cai, e a **barra de status, no rodapé**, mostra `offline` ou, havendo pendências, **quantas alterações estão aguardando envio** (clique para tentar na hora). **Você pode continuar codificando**: o que você escreve fica guardado neste navegador e sobe sozinho quando a nuvem voltar a responder (é a fila descrita no quadro acima, e ela sobrevive a fechar a aba).

O que **não** funciona sem rede é **ler** o que ainda não foi carregado: abrir um documento que você não abriu nesta sessão, ou trocar de projeto. Por isso o modo nuvem **não substitui o modo arquivo** para trabalhar de fato offline — e, se você vai passar um tempo longo sem conexão, baixe um `.qualilab` antes, como segurança.

---

## 17. Codificar e Analisar com IA

> As telas de IA são **opt-in** e ficam no cabeçalho. Os princípios da [seção 0](#0-a-ideia-do-qualilab) valem aqui como **regras**: opt-in, transparência, e a IA nunca decide por você. Nada é enviado a um provedor de IA sem que você configure uma chave e peça a análise.

A IA do QualiLab não "codifica sozinha" nem escreve no seu projeto sem permissão. Ela aparece em três telas: *Auto-codificação* (assistentes que **propõem** mudanças ao seu projeto, você revisa item a item), *Analisar com IA* (leitura e interpretação de um material que você recorta) e *Explorar com IA* (a IA busca o material sozinha; veja [17.6](#176-explorar-com-ia-a-ia-pede-o-material-em-vez-de-receber)). Em todas, o resultado é uma **proposta** ou um **texto** que você revisa. Aplicar qualquer mudança é sempre um ato seu.

É o capítulo mais longo do manual, então vale o mapa:

| | |
|---|---|
| [17.1](#171-como-a-ia-funciona-aqui) | **como funciona aqui** — por onde a chamada vai, de quem é a chave, o prompt visível, os limites de tamanho e o custo |
| [17.2](#172-auto-codificação-cinco-assistentes-em-abas) | **Auto-codificação** — os cinco assistentes, um por sub-seção (17.2.1 a 17.2.5) |
| [17.3](#173-analisar-com-ia-leitura-assistida-do-material) | **Analisar com IA** — a conversa sobre o material que você recorta |
| [17.4](#174-configurar-a-sua-chave-opcional) | **configurar a sua chave** |
| [17.5](#175-para-onde-vão-os-seus-dados-provedores-e-configuração) | **para onde vão os seus dados** — os provedores, e o que confiar em cada um |
| [17.6](#176-explorar-com-ia-a-ia-pede-o-material-em-vez-de-receber) | **Explorar com IA** — a IA pede o material em vez de receber |
| [17.7](#177-desligar-a-ia-neste-projeto) | **desligar a IA** neste projeto |

> **Se você não vai usar IA**, o único trecho que interessa é o [17.7](#177-desligar-a-ia-neste-projeto), que desliga os painéis e faz o Relatório declarar isso. O resto do manual não depende deste capítulo.

### 17.1 Como a IA funciona aqui

- **Onde a chamada vai.** Com a **sua** chave (o caso normal, veja o item seguinte), o **navegador fala direto com o provedor** que você escolheu: o material **não passa por nenhum servidor do QualiLab**. Três exceções: o **Ollama local** vai direto para a **sua máquina** (nada sai dela); um endpoint **Personalizado**/**Azure** que não libere chamadas de navegador (a regra de CORS é de quem serve a API) faz a chamada ser **refeita** por uma função no servidor deste projeto (Supabase Edge Function `ai-ask`) — que então enxerga o material daquele envio, e esse caminho exige estar com a conta aberta (sem conta, o erro diz para liberar este site no endpoint); e o **OpenRouter**, que também não passa por servidor do QualiLab, mas é ele mesmo um **intermediário**, de modo que o material atravessa o servidor dele antes de chegar a quem roda o modelo. O card de IA em **Minha conta** diz, para a **sua** configuração, por qual caminho ela vai. Para onde **cada provedor** manda o dado, e o que isso implica para material sensível, veja [17.5](#175-para-onde-vão-os-seus-dados-provedores-e-configuração).
- **De quem é a chave (BYOK).** O padrão é **você trazer a sua própria chave** e modelo, configurados em **Minha conta** (veja 17.4). Eles ficam **só neste navegador**: a chave acompanha apenas a requisição ao provedor, e não é gravada em servidor nenhum. (Uma instância que hospede a própria pode, opcionalmente, configurar uma **chave de servidor**; aí as chamadas dela passam pela função `ai-ask`, que é quem guarda essa chave. A versão pública não tem.)
- **Ver e configurar o prompt (⚙).** As abas da *Auto-codificação* (menos a Repetir Codificação, que não usa IA) e o *Analisar com IA* têm, no topo, o botão **⚙ Configurar Prompt**. Ele abre a **prévia exata** do que será enviado, seção por seção (papel, memo, memória, material, regras, tarefa), com o modelo ativo, as contagens, a **estimativa de tokens e de custo (≈ R$)** e um botão **copiar prompt**. No mesmo painel você ajusta o que a IA recebe: nas telas de *Auto-codificação*, as **instruções próprias à IA**, os **memos injetados** e a **memória do projeto**; em *Analisar*, isso **e** a **postura** metodológica (veja [17.3](#173-analisar-com-ia-leitura-assistida-do-material)). **Nada sai dessas telas sem passar por aqui**. É a face concreta da regra de transparência. Na *Explorar com IA* não há prévia: o que sai são as chamadas de leitura, que a tela lista uma a uma (veja [17.6](#176-explorar-com-ia-a-ia-pede-o-material-em-vez-de-receber)).
- **Provedores suportados** (com chave própria): **Gemini**, **OpenAI**, **Anthropic**, **Azure OpenAI**, **Personalizado** (qualquer API compatível com o formato OpenAI `/chat/completions`: DeepSeek, Mistral, Qwen hospedado, ou um servidor próprio Ollama/vLLM exposto numa URL pública), **OpenRouter** (um **intermediário**: uma só chave alcança centenas de modelos de várias empresas, e o material passa pelo servidor dele no caminho, veja [17.5](#175-para-onde-vão-os-seus-dados-provedores-e-configuração)) e **Ollama local** (modelo na sua própria máquina, chamado **direto pelo navegador**, sem passar pelo servidor, veja [17.5](#175-para-onde-vão-os-seus-dados-provedores-e-configuração)).
- **Censura sempre antes do envio.** Trechos de códigos marcados como **censura** ([5.5](#55-censura-mascarar-trechos-sensíveis)) são substituídos por `[trecho censurado]` (na *Explorar com IA*, por blocos `█` do mesmo comprimento, para as posições continuarem válidas) **antes** de o material sair do navegador. Em *Analisar com IA*, você pode optar por incluir um código de censura específico naquela análise (opt-in explícito, por código).
- **Ajuste das respostas.** A IA vem calibrada para respostas focadas e consistentes (não "criativas"), adequadas à análise. Você não precisa configurar nada.
- **Limites de tamanho (e o aviso quando o material é cortado).** Há um teto por envio: cerca de **400.000 caracteres (~133 páginas) por documento** e **600.000 no total (~200 páginas)**. Cabe uma seleção generosa (várias entrevistas, um acórdão inteiro, os trechos de um código inteiro), mas não o corpus todo de uma vez. O que passa disso é **cortado para caber**, e o corte é de dois tipos, com efeitos bem diferentes:
  - **a seleção inteira passou do total**: os **últimos itens da lista ficam de fora por completo** (num assistente de codificação, os documentos que ficaram de fora não recebem sugestão nenhuma). Em *Organizar Códigos* o corte é outro: a **lista de códigos vai sempre inteira** e quem encolhe é a amostra de trechos;
  - **um documento passou do teto por documento**: ele entra, mas **só pelas primeiras ~133 páginas**. O resto do texto não vai à IA. Aqui a saída não é selecionar menos: é **dividir o documento** em documentos menores.

  **Sempre que algo é cortado, uma faixa amarela aparece na tela**, na coluna de configuração, dizendo quantos documentos ficaram de fora e quantos entraram só pelo começo. A prévia do **⚙ Configurar Prompt** mostra o tamanho em páginas e marca no texto o ponto exato do corte. Vale confiar no aviso e não no silêncio: sem ele, um resultado montado sobre metade do material se parece com um resultado completo.
- **Estimativa de custo.** Com a **sua própria** chave paga, o **⚙ Configurar Prompt** mostra, **antes de enviar**, o custo aproximado do envio (**≈ R$**, ao lado da estimativa de tokens), e assim você sabe o preço estimado *antes* de rodar. E, no *Analisar com IA*, **cada resposta** traz o **custo estimado** (em R$, com o total acumulado da conversa). As duas são **estimativas de teto** (não descontam cache); a de antes do envio ainda **presume um tamanho de resposta** (a saída real varia). **Quando uma tela dispara várias chamadas** — a avaliação às cegas do *Sugerir Categorização* e o *Definir Categoria*, que lê um documento por vez —, a estimativa soma **todas** elas, e uma nota ao lado do número diz quantas são; a barra de material continua medindo a **maior** chamada, que é a que pode ser cortada. No *Definir Categoria*, o **teste nos documentos guardados** é outro clique e tem estimativa própria, ao lado do botão. O câmbio e, para provedores sem tabela de preços, a sua tarifa se ajustam em **Minha conta**. Com o **Ollama local** o custo é zero.

> ⚠️ **A IA pode errar e inventar.** Trate toda saída como hipótese a conferir contra o trecho citado. É exatamente por isso que a regra é "a IA propõe, você decide".

### 17.2 Auto-codificação: cinco assistentes em abas

![Auto-codificação, na aba Sugerir Codificação: os assistentes em abas, no topo. À esquerda, a seleção de documentos e códigos; no topo, o botão "Configurar Prompt" com a estimativa de tokens e de custo (≈ R$) do envio.](manual-img/09-ia-codificar.png)

A tela **Auto-codificação** reúne **cinco assistentes** em abas, no topo: **Repetir Codificação** (que abre por padrão), **Sugerir Codificação**, **Sugerir Categorização**, **Definir Categoria** e **Organizar Códigos**. Todos seguem o mesmo padrão: o assistente **propõe**, você **aprova ou recusa item a item**, e **nada é gravado sem a sua confirmação**.

> **Uma das cinco não usa IA.** A **Repetir Codificação** ([17.2.5](#1725-repetir-codificação-sem-ia)) é mecânica: não precisa de chave, não manda nada para fora, funciona offline e continua disponível com a IA desligada no projeto (a tela fica só com ela). É por isso que a tela se chama "Auto-codificação" e não "Codificar com IA". (Até a v1.4.37 ela se chamava "Codificar Automaticamente".) As outras quatro são as que conversam com o provedor, e o que segue abaixo (prompt, custo, censura) vale para elas. O **Memo para a IA** e a memória do projeto entram como contexto ([seção 11](#11-memos)), a censura é mascarada, e o botão **⚙ Configurar Prompt** mostra o prompt inteiro e deixa ajustar as *instruções próprias à IA*, os *memos injetados* e a *memória do projeto* (veja [17.1](#171-como-a-ia-funciona-aqui)). Se a resposta for muito longa e vier cortada, o QualiLab aproveita os itens completos e descarta só o último (incompleto).

O botão **⚙ Configurar Prompt** (no topo de cada assistente) abre a janela abaixo. Em cima ficam os **controles**: **Instruções próprias à IA** (guias que entram em todo prompt, compartilhadas com o Analisar com IA), **Memos injetados** (por padrão o *Memo para a IA*; dá para incluir outros) e a **Memória do projeto** (liga/desliga quais insights entram no contexto). Embaixo, a **prévia exata do que será enviado**: o modelo ativo, a contagem de material (em **páginas**), **quantos códigos de censura foram mascarados**, a **estimativa de tokens e de custo (≈ R$)** e o prompt **seção por seção** (papel e princípios, memos, memória do projeto, material), com o ponto do corte marcado no texto quando o material não coube. Um botão **copiar prompt** leva tudo para a área de transferência. **Nada sai do navegador sem passar por aqui**: é a face concreta da regra de transparência.

![Configurar Prompt, aberto na Auto-codificação: em cima, os controles (instruções próprias à IA, memos injetados e a memória do projeto, agora dentro do modal); embaixo, a prévia do que será enviado (modelo, material em páginas, censura mascarada e estimativa de tokens e de custo (≈ R$)) e o prompt seção por seção, com "Papel e princípios" mostrando as regras invioláveis da IA (a IA propõe, não inventa, cita a fonte).](manual-img/15-ia-configurar-prompt.png)

#### 17.2.1 Sugerir Codificação: a segunda codificadora

*(A aba que abre por padrão.)* A IA atua como uma **segunda codificadora**: lê os documentos e aponta **trechos que se encaixam em códigos existentes mas escaparam** da sua primeira leitura. Ela **não cria códigos novos**. Selecione os **documentos** e os **códigos** que ela pode usar.

Para cada trecho proposto, a IA **copia o trecho do texto**, e o QualiLab o **localiza no documento** (vira um grifo de verdade). Cada item mostra o trecho, o código e um selo **"novo"** (ou **"≈ localização aproximada"** quando o casamento não é exato). Trechos que já estão codificados com aquele código **não** são repropostos (a IA vê a codificação existente); trechos que não puderam ser localizados no texto são descartados e contados. Censura nunca é codificada. Ao aprovar e aplicar, cada trecho vira uma **codificação** na sua camada. Confira no leitor da aba Codificação.

#### 17.2.2 Sugerir Categorização: preencher categorias já existentes

A IA **não cria categorias**: ela ajuda a **preencher o valor** das categorias que você já definiu (no Esquema), documento por documento. Selecione à esquerda quais **categorias** e quais **documentos** entram; a IA lê o texto e, para tipos de opção fechada, sugere **exatamente uma das opções** válidas.

As categorias vêm **antes** dos documentos porque a escolha delas alimenta o filtro **"sem valor (N)"**, ao lado de "todos" e "limpar": um clique seleciona só os documentos em que ao menos uma das categorias marcadas ainda está vazia — que costuma ser o trabalho que resta. Cada documento da lista mostra quantas categorias faltam ali, ou **"completo"** quando não falta nenhuma.

O detalhe importante: a IA recebe o que **já está preenchido** e só devolve **diferenças** ou **campos vazios**: se concorda com o valor atual, não propõe nada. Cada sugestão mostra um selo: **"já aplicada"** (com o valor atual → o sugerido) ou **"vazia"** (preenchimento novo). Aprove as que quiser e aplique: os valores entram na sua camada de respostas (ou no gabarito, em projeto individual), como se você os tivesse digitado na aba Codificação.

**A caixa "Avaliação às cegas" muda o que esta aba é.** No uso descrito acima a IA **vê** o que você já preencheu: é ótimo como conferente barato e não serve como medida, porque quem enxerga o gabarito antes de responder não está sendo avaliado. Marcando a caixa, a IA responde **todas** as categorias selecionadas **sem ver nenhuma resposta sua**, e a comparação com o seu gabarito é feita **aqui, depois** — não por ela. É **uma chamada por documento** (para que o documento que caísse no fim de uma lista longa não respondesse num contexto diferente do que caísse no começo), e por isso a barra de progresso conta documentos.

O resultado é um **placar de concordância**, categoria por categoria, com quatro colunas separadas de propósito: **concorda**, **diverge**, **a IA não respondeu** e **sem gabarito**. Só as duas primeiras entram na conta. "A IA não respondeu" é falha de rede, resposta sem formato ou valor que não cabia no tipo/nas opções — contar isso como erro rebaixaria o número pelo motivo errado; **"sem gabarito"** é documento que você ainda não respondeu, onde não há com o que comparar (essas respostas aparecem logo abaixo como sugestão de preenchimento, como no modo normal).

Como ler o número, e isto também está dito na tela: ele mede **concordância com aquele gabarito**, não acerto — onde os dois divergem, quem pode estar incompleto é a **definição da categoria**, mas a sua resposta também pode ser; e, com poucos casos, ele não distingue 27 de 28. Leia como ordem de grandeza, não como nota. No modo cego **não há conversa de acompanhamento**, de propósito: não se refina uma medida conversando com quem está sendo medido. O que se refina é a **definição** da categoria — e é para isso que serve a aba seguinte. Trocar de modo **limpa a conversa**, porque as duas respondem perguntas diferentes.

Uma última diferença, visível no **⚙ Configurar Prompt**: no modo cego o prompt **não** leva o *Memo para a IA* nem a *memória do projeto*. São campos de texto livre onde uma resposta sua pode estar escrita, e uma entrada de memória pode até ter sido proposta pela IA numa rodada em que ela via os valores preenchidos — bastaria isso para o placar medir a lembrança do vazamento em vez da definição. As duas seções aparecem na prévia **declaradas como omitidas**, em vez de sumirem sem explicação.

#### 17.2.3 Definir Categoria: escrever a instrução a partir do que você já respondeu

*As respostas que você já deu **contêm** a regra que você aplicou; o que falta é escrevê-la.* Esta aba lê uma amostra dos documentos que você já respondeu numa categoria e propõe a **definição** dela — o mesmo campo **descrição/instrução** do [Esquema](#7-esquema) que o codificador humano lê e que entra no prompt das telas de IA. Serve principalmente para o **começo do zero**: sem nenhuma definição escrita não há o que refinar, e é aí que um laço de "conferir e ajustar" não ajuda.

Como funciona, na ordem:

1. **Escolha a categoria.** Ao lado dela a aba diz quantos documentos já foram respondidos. Com menos de **seis** ela se recusa a rodar, e explica por quê: com tão poucos casos qualquer texto sairia conjectura com aparência de critério.
2. **Defina a amostra:** quantos casos de **treino** e quantos **guardados**. Os guardados são separados **antes de qualquer chamada** e **não entram no prompt** — é neles que a regra pode ser testada depois, porque decorar um caso que a IA já viu aparece como acerto. A amostra é **equilibrada por valor** (com 90 "Não" e 10 "Sim", uma amostra ao acaso ensinaria "quase sempre Não"), e um cartão mostra a repartição que de fato saiu, valor por valor.
3. **Propor definição.** Roda em dois tempos: primeiro uma **passada de localização** — uma chamada curta por caso de treino, que **não decide nada**, só copia do documento o trecho literal que sustenta a resposta que **você** já deu (é o que faz um corpus longo caber numa indução) — e depois a chamada que escreve o verbete.
4. **Edite e aplique.** O texto vem num campo editável; **Aplicar à categoria** grava. Como a definição faz parte do esquema, gravá-la exige permissão de **administrador**.

Junto da definição vêm três listas, e a primeira é a que paga a feature:

- **Casos que a regra não explica.** A IA é obrigada a aplicar a própria regra a cada caso recebido e a listar aqueles em que ela daria uma resposta **diferente da sua** — sem ajustar a regra para explicar todos. Ou a sua codificação está inconsistente nesses pontos, ou existe um critério que você aplica sem ter percebido: nos dois casos, é aí que está o trabalho. **Lista vazia é motivo de desconfiança, não elogio**: uma regra que explica 100 de 100 quase sempre decorou os exemplos.
- **Pontos que os exemplos não decidem.** Onde os casos não bastam, a IA é proibida de completar com o que soa razoável; o ponto fica declarado em aberto, e escrever a escolha é seu.
- **Casos sem nada no texto que sustente a resposta.** Sai de graça da passada de localização, que não julga nada. Pode ser resposta vinda de fora do documento, engano de preenchimento ou extração ruim do texto.

**O teste nos guardados, e o laço.** Com a definição no campo, o botão **Testar a definição** responde os documentos guardados **às cegas** e compara com o que você respondeu. É o **mesmo motor e o mesmo placar** da avaliação cega da aba anterior, de propósito: os dois números medem a mesma coisa e podem ser comparados. Ele testa o **texto do campo** (o rascunho), não o que está gravado — a graça é saber antes de aplicar —, e avisa se você editar o texto depois do teste. Onde a definição errou, cada caso aparece com a sua resposta ao lado da resposta da IA, e um botão **refaz a indução incluindo esses casos**: eles entram no treino da volta seguinte, e os novos guardados saem só de documentos que **nunca entraram em prompt nenhum**.

Três limites que convém saber antes de confiar no número:

- **Esta aba precisa da sua própria chave** (Minha conta). A saída é estruturada por ferramenta e conversa direto com o provedor, sem passar pela função do servidor.
- **Depois de várias voltas o número tende a ficar otimista**: o conjunto guardado é novo a cada volta, mas as suas escolhas passaram a depender do que você viu. Para uma medida limpa, separe documentos que você não vai usar em volta nenhuma — isso é método, não botão.
- **O controle de "quem já entrou em prompt" vale para a sessão**: trocar de categoria ou sair da tela recomeça a contagem.

As **cinco regras da indução** (escrever instrução e não descrição; a regra vale para o caso 101; só escrever critério que os casos sustentam; declarar o que não conseguiu explicar; a anatomia do verbete) são fixas e vão em todo prompt. Elas aparecem inteiras no **⚙ Configurar Prompt** e podem ser editadas ali: são o piso, não algema — regra que não sirva ao seu estudo se edita. A edição vale **para a sessão** e não fica guardada no projeto.

#### 17.2.4 Organizar Códigos: arrumar o livro de códigos

Ajuda quem terminou uma codificação aberta com **dezenas ou centenas de códigos soltos** a arrumar o esquema, no espírito da *grounded theory* (a teoria que se constrói a partir dos próprios dados). A IA lê a **lista completa de códigos** (com hierarquia e contagem de trechos) e, opcionalmente, uma **amostra de até 3 trechos por código**, e propõe **operações**, cada uma com sua justificativa:

| Operação | O que faz |
|---|---|
| **Mesclar** | Funde códigos redundantes num só |
| **Agrupar** | Reúne códigos sob uma família (existente ou nova) |
| **Mover** (reparent) | Muda um código de pai |
| **Renomear** | Sugere um nome melhor |
| **Promover** | Eleva um subcódigo a Hierarquia 0 |

As operações aparecem **dentro da resposta da IA** (no chat), cada uma com aprovar/recusar; aplique as aprovadas para mudar o esquema. Refine pedindo ajustes num follow-up. Códigos de **censura** ficam de fora desta reorganização (não são categoria analítica).

#### 17.2.5 Repetir Codificação (sem IA)

![A aba Repetir Codificação: à esquerda, os códigos do projeto com quantos termos cada um tem, os botões de comparação (com "palavra inteira" ligada) e o botão Procurar ocorrências; à direita, três ocorrências idênticas do termo censurado, cada uma com o documento, o texto em volta e os botões aprovar/recusar, e no rodapé "Aplicar 3 codificação(ões)" com o aviso de que nada é gravado sem esse clique.](manual-img/17-ia-repetir.png)

Esta aba **não usa IA**: não precisa de chave, não manda nada para fora, funciona offline e o resultado é sempre o mesmo. Ela pega os trechos que um código **já tem** e mostra as outras ocorrências **idênticas** deles no projeto inteiro, para você aprovar uma a uma.

Como usar: selecione um ou mais **códigos** à esquerda e clique em **Procurar ocorrências**. Cada resultado mostra o documento e o trecho **com o texto em volta**, que é o que permite decidir se aquela ocorrência merece o código. Aprove ou recuse item a item e clique em **Aplicar**. Ocorrências que você já aplicou ficam marcadas e saem da conta, então clicar de novo não duplica nada.

Detalhes que importam:

- **"Palavra inteira" já vem ligada.** Sem ela, um termo curto casa dentro de outra palavra ("Tal" dentro de "Total"). Os três botões (`Aa` diferencia maiúsculas, `ab⃒` palavra inteira, `.*` interpreta como expressão regular) são os mesmos da busca.
- **Ocorrências que já têm aquele código são ignoradas** e aparecem só na contagem ("N já codificada(s) com este código"). Se outro código diferente já cobre o trecho, a proposta continua valendo: dois códigos no mesmo trecho é legítimo.
- **Acha texto idêntico, não variante.** Se você marcou "Banca Exemplo Advogados", esta aba **não** encontra "Banca Exemplo" nem "a banca". Para essas, use [pesquisar +](#57-buscar-no-documento-e-no-projeto-inteiro) e decida caso a caso: só você sabe se "a banca" é o mesmo escritório.
- Serve a **qualquer código**, não só censura. É especialmente útil com termos recorrentes (nome de parte, órgão, expressão padrão). Com códigos cujos trechos são frases longas, o normal é não achar nada, porque frase longa raramente se repete igual.

**Por que ela existe.** A censura protege **o que você marcou**, e é fácil marcar um nome numa página e deixar passar as outras cinco menções. A alternativa seria o QualiLab avisar "há N ocorrências não protegidas", e isso foi **descartado de propósito**: um aviso desses, quando não encontra nada, é lido como "está tudo limpo", o que a ferramenta não tem como garantir (identificação também acontece por combinação de pistas, não só por nome). Uma lista de propostas para você aprovar não promete nada disso, porque quem decide é você.

### 17.3 Analisar com IA: leitura assistida do material

![Analisar com IA: no topo, o seletor de Material e o botão "Configurar Prompt"; à esquerda, a seleção do material; à direita, a Tarefa (texto livre, com a biblioteca de prompts) e a conversa.](manual-img/10-ia-analisar.png)

Ajuda a **interpretar** o material, sempre **citando as fontes**, numa **conversa** iterativa. Você escolhe o **escopo** (que material entra) e descreve uma **tarefa** (a pergunta ou o pedido de análise). As conversas úteis podem ser **salvas**: passam a aparecer na aba **Memos**, em "Conversas salvas".

A tela é um **chat**. Na **barra do topo** ficam o botão **⚙ Configurar Prompt** (à esquerda, veja abaixo) e o seletor de **Material** (o escopo). À **esquerda** você seleciona o material (documentos em lista, ou uma **árvore de códigos** com cores e contagem) e marca/desmarca a censura. À **direita** ficam a **Tarefa** (no cabeçalho, recolhível), a **conversa** e a **caixa de mensagem fixa embaixo**. As respostas saem formatadas (títulos, listas) e, enquanto a IA pensa, aparece um indicador animado. *(Na primeira vez, um aviso convida a abrir o "Configurar Prompt" antes de analisar.)*

**A Tarefa (o que você quer que a IA faça).** O campo da tarefa é **texto livre**, e é aqui que mora o essencial: **os melhores resultados vêm da tarefa que _você_ escreve**, com as suas palavras e a sua pergunta de pesquisa. Não há uma tarefa "certa" pré-pronta: a análise é sua, e a IA responde ao que você pedir.

Para não partir do zero (ou para se inspirar), o botão **biblioteca de prompts ▾** oferece duas coisas: **prompts de exemplo** do QualiLab e os **prompts que você mesmo salvou**. Qualquer item se **insere** no campo como um **ponto de partida editável**: ajuste-o antes de enviar. Quando montar um pedido que funcione bem, clique em **✦ salvar** para guardá-lo (ele passa a aparecer aqui e na aba **Memos → "Prompts salvos"**, onde dá para renomear ou apagar): assim você vai construindo a **sua própria biblioteca**, que é o objetivo. Os **prompts de exemplo** (só um ponto de partida, não um menu fechado) variam conforme o escopo:

- **Documentos** (texto integral dos documentos escolhidos): *Temas candidatos* · *Camada latente* · *Síntese analítica* · *O inesperado* · *Diferenças entre casos* · *Variação por categoria*.
- **Trechos + Código** (os trechos de cada código, tratado como categoria analítica): *O que há no código* · *Coerência e saturação* · *Código vs. definição* · *Diferenças entre casos* · *Memo analítico*.
- **Documentos + Trechos + Código** (a codificação lida em contexto, uma "segunda leitura"): *Quais códigos complementariam a análise* · *Quais códigos desafiam a análise* · *Validação em contexto* · *Trecho em contexto* · *Síntese contextualizada* · *Variação por categoria*.

**Configurar o prompt (⚙).** O botão **⚙ Configurar Prompt** (no topo) abre o painel onde você ajusta a **voz** da IA e confere **exatamente** o que será enviado:

![Configurar Prompt na tela Analisar com IA: no alto, a Postura (Papel e princípios) com os botões Padrão, Indutivo, Dedutivo, Abdutivo e Personalizado; abaixo, as instruções próprias à IA, os memos injetados, a memória do projeto e o toggle de categorias, e a prévia seção por seção do que será enviado.](manual-img/16-ia-analisar-prompt.png)

- **Postura** (Papel e princípios): a **lente metodológica** da análise, num único clique. *Padrão* (sem privilegiar uma abordagem), *Indutivo* (constrói categorias a partir do próprio material), *Dedutivo* (avalia o material à luz do esquema de códigos já existente), *Abdutivo* (busca a explicação que melhor dê conta dos dados, inclusive do inesperado) ou *Personalizado* (abre um campo para você descrever a postura com as suas palavras). O texto de cada postura aparece logo abaixo dos botões, e entra no prompt como parte do papel da IA.
- **Instruções próprias à IA**: guias que entram em **todo** prompt (ex.: "priorize a linguagem dos entrevistados"). *(Compartilhadas com a Auto-codificação.)*
- **Memos injetados**: quais memos a IA recebe. Por padrão, o **Memo para a IA** ([seção 11](#11-memos)); você pode incluir outros (de projeto, documento, código ou trecho).
- **Memória do projeto**: liga/desliga quais entradas do **diário de insights** ([seção 11](#11-memos)) entram no contexto desta análise.
- **Categorias como metadados**: opcionalmente, anexa a cada documento as suas categorias preenchidas (atributos do caso), para a IA situar cada fala. Desligado por padrão.
- **Prévia e proveniência**: abaixo dos controles, o prompt aparece **seção por seção**, com o **modelo** ativo, as contagens (material em **páginas**) e a **estimativa de tokens e de custo (≈ R$)**, e um botão **copiar prompt**. Se o material não couber, o corte é avisado na tela e marcado no texto da prévia (veja [17.1](#171-como-a-ia-funciona-aqui)).

**Passo a passo:**
1. Abra a aba **Analisar com IA**.
2. No topo, escolha o **escopo** e, à esquerda, **selecione o material** (há um filtro por categoria, colapsável, para marcar vários documentos de uma vez; os códigos aparecem em árvore).
3. Escreva a **Tarefa** (à direita), do zero, ou partindo de uma sugestão da **biblioteca de prompts**. Se quiser, abra o **⚙ Configurar Prompt** para definir a postura e conferir a prévia.
4. Clique em **Iniciar Análise**; depois **refine por follow-up** quantas vezes quiser, pela caixa de mensagem embaixo. "Analisar de novo" recomeça com a seleção atual; "Limpar conversa" zera.
5. **Salve** as conversas que valerem (botão *Salvar Conversa (Memos)*). Elas passam a aparecer na aba **Memos → Conversas salvas**, onde abrem por inteiro.

A IA recebe, junto, o **memo de cada código** e (se você ligar o toggle *Categorias como metadados* no Configurar Prompt) as **categorias preenchidas** de cada documento, para ancorar cada observação na sua **fonte** (documento, autor, camada), coerente com a ideia, lá da [seção 0](#0-a-ideia-do-qualilab), de manter a evidência ao lado da interpretação.

> **Botão "Sugerir memórias".** Ao fim de uma conversa, ele pede à IA que proponha entradas curtas para a **Memória do projeto** ([seção 11](#11-memos)): fatos ou decisões que valem lembrar entre sessões. Você aprova, edita ou recusa cada uma antes de gravar.

### 17.4 Configurar a sua chave (opcional)

Em **Minha conta → IA: sua chave e modelo**:
1. Escolha o **provedor**.
2. Para *Azure*, *Personalizado* ou *Ollama local*, informe a **URL base** (no Ollama ela já vem preenchida com `http://localhost:11434/v1`).
3. Cole a **sua chave de API** (obrigatória nos provedores de catálogo e no Azure; no *Personalizado*, só se o servidor exigir; o Ollama local dispensa). Ao **trocar de provedor**, os campos vêm limpos: chave, modelo e URL base pertencem a um provedor. Voltar ao provedor que está salvo **repõe** a configuração dele, e o card avisa se a chave colada tiver cara de outro provedor.
4. Escolha o **modelo** (ou o nome do *deployment*, no Azure; no Ollama, digite o nome do modelo baixado, ex.: `qwen2.5:14b`). Em geral, modelos maiores são mais capazes, porém mais lentos e caros.
5. **salvar**, ou **limpar** para remover a sua chave.

O mesmo card traz ainda, recolhidos em **Custo estimado (calculadora)**, o **câmbio US$→R$** e, para provedores sem tabela de preços (*Personalizado*/*Azure*), a **sua tarifa** por milhão de tokens, usados na estimativa de custo ([17.1](#171-como-a-ia-funciona-aqui)).

> A sua chave fica **só neste navegador** (não é gravada em servidor nenhum); ela só acompanha a requisição que o próprio navegador faz ao provedor.

### 17.5 Para onde vão os seus dados: provedores e configuração

Com a sua própria chave, o navegador manda o material **direto** ao **provedor que você escolheu** (Gemini, OpenAI, Anthropic, Azure, OpenRouter ou Personalizado), sem passar por servidor do QualiLab. Todos seguem a **mesma lógica**: o QualiLab envia o material, o provedor processa e devolve — e é **no provedor** que mora a decisão de confiança. Duas exceções: o **Ollama local**, em que o navegador fala com o modelo na sua própria máquina e **nada** vai à internet; e um endpoint **Personalizado**/**Azure** que recuse chamadas de navegador, caso em que a chamada é refeita por uma função no servidor deste projeto (Supabase `ai-ask`), que passa a ver o material daquele envio (a chave continua não sendo guardada lá).

**OpenRouter é um intermediário, e isso muda a conta de confiança.** Os outros provedores da lista são quem roda o modelo: você manda para a OpenAI e é a OpenAI que responde. O OpenRouter é uma corretora — com uma chave só você alcança centenas de modelos de dezenas de empresas, escolhidos pelo nome na forma `empresa/modelo` (digite parte do nome no campo de modelo, como `claude`, e ele sugere os que casam). Duas consequências, uma boa e uma a pesar. A boa: o preço de cada modelo vem da API deles, então a estimativa de custo **não envelhece** nesse provedor (nos outros ela é uma tabela que alguém mantém à mão). A que pesa: é uma empresa a mais no caminho, o material atravessa o servidor do OpenRouter antes de chegar a quem responde, e passam a ser **duas** políticas de retenção para confiar em vez de uma. Para dado sensível isso conta contra; para comparar modelos sem abrir conta em cinco empresas, conta a favor. Fica registrado: o que foi usado aparece como `OpenRouter: modelo` nas conversas salvas e na declaração de IA do Relatório, então quem lê o seu trabalho sabe que houve uma corretora no caminho.

> **Um detalhe prático do OpenRouter:** nem todo modelo da lista aceita **ferramentas** (*tools*). Os que não aceitam servem para **Analisar com IA** e para a **Auto-codificação**, mas falham no **Definir Categoria** e no **Explorar com IA**, que dependem delas. O card de IA em Minha conta avisa quando o modelo que você escolheu é um desses.

**Retenção e treino: confie no provedor, não na cláusula.** Você não tem como auditar o que um provedor faz com o seu material; depende de acreditar na política dele, que muda com o tempo e vive de tecnicalidades ("não treinamos, mas retemos por segurança"). Por isso a regra mais honesta não é decorar quem treina:

> **Regra de bolso:** *se você não submeteria este dado num chat com o ChatGPT / Gemini / Claude, mesmo com o "usar meus dados" desligado, não o submeta pela API.* Mandar pela API muda os detalhes da política, não o fato de que o dado sai para um terceiro em quem você precisa **confiar**.

Quando a resposta for "não confio", não troque por outra promessa. Troque por algo que **não dependa de confiança**: **retenção zero contratual** (institucional, com recurso legal de verdade) ou **local** (Ollama, em que o dado não sai da máquina).

Para constar, o que as políticas *dizem* hoje (e pode mudar): camadas **gratuitas e de consumidor** (inclusive a **chave grátis do Google AI Studio**) costumam **treinar** com o seu conteúdo, e o próprio Google avisa "não envie informações sensíveis"; as **APIs da OpenAI e da Anthropic** dizem **não** treinar por padrão, mas **retêm** por dias. Serve para escolher entre opções de baixo risco, não para confiar dado sensível a uma promessa.

**Ollama local, na prática.** Como o navegador chama o `localhost` direto (sem passar pelo servidor), duas regras de segurança do navegador entram em jogo: é preciso **autorizar a origem do app** ao iniciar o Ollama (com `OLLAMA_ORIGINS`) e, se o app estiver em **HTTPS**, alguns navegadores bloqueiam a chamada a `http://localhost`. O caminho mais confiável é **rodar o app localmente** (o `index.html` baixado, ou `python -m http.server 8000`). Aí não há conflito. Os detalhes técnicos estão no [README](../README.md).

> **Para dado vedado**, a única combinação que mantém tudo na sua máquina é o **Ollama local com o app rodando localmente**, offline. Modelos locais pequenos são menos precisos, mas nas tarefas que exigem um formato estrito o QualiLab já ativa um modo que força a saída correta.

### 17.6 Explorar com IA: a IA pede o material, em vez de receber

> Até a v1.4.37 esta tela se chamava **MCP/RAG** (o nome técnico do mecanismo). O que ela faz não mudou.

![A tela Explorar com IA respondendo "o que aparece no lugar dos nomes?": no topo, a pílula âmbar "experimental" e a contagem de documentos e de ferramentas. Entre os turnos aparece cada chamada que a IA fez (get_project, list_documents, get_document_content) com os argumentos e o que cada uma devolveu; na resposta, o trecho lido vem com os nomes em blocos pretos, porque a censura é aplicada antes de o texto sair para o modelo.](manual-img/19-mcp-rag.png)

> **Esta tela é experimental**, e o app diz isso nela. Ela funciona e não altera nada, mas é a superfície mais nova do QualiLab: o formato das respostas e o conjunto de ferramentas ainda podem mudar entre versões. Não a use como o único registro de uma análise — o que você quiser guardar, guarde em memo ou no relatório.

Nas outras telas de IA **você monta o recorte** antes de perguntar: escolhe documentos, códigos, escopo, e a IA recebe aquilo pronto. Aqui é o contrário: você pergunta, e **a IA busca o material sozinha**, pedindo o que precisa por meio de um conjunto de ferramentas de leitura — ler um documento, buscar um termo, listar os trechos de um código, ver os memos. **Cada pedido aparece na tela**, com a ferramenta, os argumentos e um resumo do que voltou.

Isso muda o tipo de pergunta que cabe. Nas outras telas você pergunta sobre um material que já delimitou; aqui dá para perguntar sobre o corpus **inteiro** sem saber de antemão onde está a resposta:

- *"Que documentos falam de prazo, e como o tema aparece em cada um?"*
- *"Compare como os codificadores usaram a família Riscos."*
- *"Onde os codificadores discordaram, e quem concordou ou discordou de cada trecho?"* (a IA vê o **Concordo**, o **Discordo** e as notas analíticas dos trechos)
- *"Ache trechos que contradigam a nota que escrevi no projeto."*

**O que ela pode e o que não pode.** Todas as ferramentas são de **leitura**: nenhuma cria, altera ou apaga nada no seu projeto. A censura vale aqui como vale em todo lugar — trechos marcados chegam mascarados, e a máscara preserva o tamanho do texto, então as posições continuam corretas. E a tela mostra **o que de fato foi pedido**, não o que a IA diz que pediu: se a resposta afirmar algo que nenhuma leitura sustenta, a lista de chamadas denuncia.

**Precisa da sua chave** (veja [17.4](#174-configurar-a-sua-chave-opcional)), e consome mais que as outras telas: cada pergunta vira várias idas ao provedor, porque a IA lê, pensa e lê de novo. Há tetos automáticos — de passos de leitura e de quantidade de material — e, quando algum é atingido, a tela avisa em vez de parar sem explicação.

**Quando preferir as outras telas.** Se você já sabe qual material quer analisar, *Analisar com IA* é mais direto e mais barato. Esta tela ganha quando a pergunta é de **busca**: quando achar o material é parte do problema.

#### Sem pagar por token: as mesmas ferramentas dentro do assistente que você já assina

Esta tela cobra da **sua chave de API**, por token. Se você já paga uma assinatura do **Claude** (Pro/Max) ou do **ChatGPT**, existe um caminho que **não custa nada além dela**: em vez de o QualiLab falar com o modelo, o **assistente que você já usa** lê o seu corpus.

A razão de isso existir é uma limitação que não é nossa: **assinatura não é credencial de API**. Pagar o Claude ou o ChatGPT não lhe dá uma chave que um outro programa possa usar — são cobranças separadas. Então, para quem já assina, o caminho barato é o inverso: não trazer o modelo até o QualiLab, e sim **levar o corpus até o assistente**.

Quem faz isso é um complemento que você instala no seu assistente, distribuído em **[LuizPF42/QualiLab-plugin](https://github.com/LuizPF42/QualiLab-plugin)** — repositório próprio, com as instruções de instalação de cada cliente. Ele **não faz parte do QualiLab**: é um programa separado que lê os arquivos `.qualilab` que você exporta ([seção 15](#15-importar-e-exportar)). Você aponta uma **pasta**, e o assistente lista os projetos que estão nela.

Ele oferece **as mesmas ferramentas desta tela** — literalmente o mesmo código —, com o mesmo vocabulário e as mesmas regras: **só leitura**, nada é alterado no seu arquivo, e a censura chega mascarada igual.

> **Uma ressalva honesta, e ela é diferente conforme o cliente.** No **chat** do Claude, a máscara é fronteira real: o complemento é o único caminho até o seu corpus. Num cliente **agêntico** (que executa tarefas e mexe em arquivos), o assistente tem ferramentas de arquivo próprias, e o `.qualilab` guarda o texto **cru** — se ele abrir o arquivo por fora, a censura não o alcança. Ali ela é convenção respeitada, não tranca.

### 17.7 Desligar a IA neste projeto

Nem toda pesquisa quer IA por perto, e há dois motivos bem diferentes para isso: a pesquisa que precisa **declarar** que não usou (para o comitê de ética, para o parecerista, para o leitor do artigo), e a coordenação que teme **codificação de modelo entrando como julgamento humano** — o que contamina concordância entre codificadores, saturação, tudo. O QualiLab atende os dois com uma chave só, mudando o **alcance**.

![A pergunta que todo projeto novo faz: a janela "Novo rascunho", com o bloco "Recursos de IA", os dois botões (Sem IA, que já vem marcado, e Ativar IA) e, no rodapé, "Continuar sem IA" ao lado de "Continuar".](manual-img/18-ativar-ia.png)

**A pergunta vem na criação.** Todo projeto novo — na nuvem, em arquivo ou rascunho — pergunta se os recursos de IA ficam disponíveis. A opção que **já vem marcada é "Sem IA"**: ativar exige trocar a escolha, e sair da janela sem responder **mantém desligado**. No cabeçalho, **entre a pílula do projeto e o seu nome**, um selo **IA** mostra sempre o estado da IA neste projeto: anel verde quando ativada; anel vermelho com barra quando desativada ou restrita aos administradores. Administradores clicam nele para trocar, com confirmação. Você também muda em **Projeto → Recursos de IA** (clique na pílula do projeto):

| escolha | quem fica com as telas de IA |
|---|---|
| **Ativados** | todos |
| **Só para administradores** | a coordenação; os demais pesquisadores não |
| **Desativados** | ninguém, você inclusive |

*Desativados* inclui você de propósito: é o que permite dizer à equipe "ninguém aqui usa, eu inclusive", e é o que impede reabrir a porta na pressa de um prazo.

Além desta chave, a [matriz de papéis](#o-que-cada-papel-pode-fazer-decidido-na-criação) (*Usa os painéis de IA*) pode tirar as telas de IA de membros mesmo com a IA ativada, com o mesmo recorte (a Auto-codificação fica, só com a Repetir Codificação). Para quem tem papel **somente leitura** as três nunca aparecem, a Repetir inclusive, porque esse papel não codifica.

**O que some, e o que fica.** Somem do cabeçalho **Analisar com IA** e **Explorar com IA**, e some a configuração que só serve às telas de IA (o **Memo para a IA** e os **Prompts salvos**, na tela Memos). A **Auto-codificação** fica, só com a aba [Repetir Codificação](#1725-repetir-codificação-sem-ia), que não usa IA nenhuma e é a ferramenta que a [seção 5.5](#55-censura-mascarar-trechos-sensíveis) recomenda para fechar a censura (achar as outras ocorrências idênticas de um termo já censurado); uma linha no topo da aba explica por que as outras não aparecem. (Até a v1.4.64 a tela saía inteira, e a Repetir junto.) **Fica** também o registro do que já aconteceu: as **conversas salvas** e a **memória do projeto** continuam onde estavam. Esconder o registro seria o oposto da transparência que a declaração promete — e é ele que o relatório conta.

**A decisão acompanha o projeto.** Ela viaja dentro do `.qualilab`: salvar como arquivo, reabrir depois ou enviar para a nuvem preserva o que você escolheu. Importar material de um projeto sem IA para dentro de um projeto com IA ativa **não** muda a sua configuração (a decisão é do projeto que recebe, não do arquivo que chega), mas o resumo da importação avisa que aquele material vinha de um projeto assim. E conversas de IA guardadas num arquivo **não entram** num projeto que desativou a IA — o resumo diz quantas ficaram de fora, e por quê.

**O relatório passa a dizer isso.** Veja [12.5](#125-declaração-sobre-uso-de-ia).

> **Isto não é um bloqueio técnico, e é importante que você leia assim.** Qualquer pessoa pode copiar um trecho e colar noutra ferramenta, e nenhum software impede isso. O que a chave faz é tirar do aplicativo o trabalho **em massa** — e é o volume que desloca a análise, não uma consulta avulsa: três trechos copiados à mão não movem a concordância entre codificadores; duzentas sugestões aceitas numa varredura substituem o julgamento de um codificador inteiro. **Quem desativa a IA não deve ler "100% manual" como prova de coisa alguma.** É também a troca a fazer de olhos abertos: com as telas abertas você **vê** quanto de IA entrou; com elas fechadas entra muito menos, e o que entrar por fora chega indistinguível de trabalho manual.

---

## 18. Solução de problemas

**O app não carrega / tela em branco ao abrir o arquivo baixado.**
O app abre sem internet; só os recursos pesados (ler PDF, DOCX ou planilha, OCR, busca semântica) e a nuvem precisam de rede no primeiro uso. Tela em branco costuma ser o navegador bloqueando o `file://`: sirva por um servidor local, com `python -m http.server 8000` na pasta do `index.html`.

**Com o app instalado, trocar de tela abre uma janela do navegador.**
Desinstale e reinstale o aplicativo, ou, no Edge, em `edge://apps` → QualiLab → Detalhes, desligue o *tratamento de links*.

**A importação de planilha `.xlsx` diz que não conseguiu carregar.**
A biblioteca de planilhas é baixada do site do fabricante no primeiro uso (depois, no app instalado, fica guardada); sem internet nesse primeiro uso, tente de novo depois, ou salve a planilha como `.csv`, que não depende dela.

**Uma tela de conjunto (Leitura, Gráficos, Relatório) demora ou dá tempo esgotado num projeto grande.**
Tente de novo; se persistir, o limite é o tamanho do projeto para aquela tela, não algo que você fez.

**Não vejo "Novo arquivo…" nem o backup em pasta.**
Esses recursos usam a File System Access API, que só existe em **Chrome/Edge**. No Firefox/Safari, use o modo nuvem ou rascunho.

**Faixa vermelha "as últimas alterações NÃO foram salvas".**
O armazenamento encheu ou ficou indisponível. Clique em **baixar .qualilab** imediatamente; depois libere espaço (o rascunho tem limite de ~5 MB) ou migre para o modo **arquivo**/**nuvem**.

**Um colega não vê meus códigos / categorias novas.**
Esquema de categorias e árvore de códigos não sincronizam ao vivo, peça para **recarregar a página**. (Codificações e respostas de categoria, sim, sincronizam.)

**Importei um `.qdpx` e as categorias vieram com o tipo errado.**
Os tipos são inferidos quando o arquivo vem de outra ferramenta. Ajuste em **Esquema → Categorias** (ou "Gerenciar esquema").

**Importei um `.qdpx` e as respostas de categoria estão todas no meu nome.**
Limitação do formato REFI-QDA, que não guarda autoria de atributos (só de trechos). Para preservar autoria por pesquisador, use o `.qualilab` nativo.

**Apaguei um código/categoria/documento sem querer.**
Abra **pílula do projeto → Espelhos do projeto**: se o espelho automático estava ligado, há um retrato de antes da exclusão, e **Restaurar** devolve o projeto àquele instante (os PDFs originais não voltam). Sem espelho, recupere de um `.qualilab` exportado. O Ctrl+Z só desfaz a última *codificação de trecho*.

**Criei a conta e não consigo entrar / o código não é aceito.**
A confirmação do cadastro é por **código digitado**, não por link: o e-mail traz um número, e você o digita na tela **"Confirme seu cadastro"**. Digite **todos** os números dele. Recusado, o motivo mais comum é ter **expirado** (vale por uma hora) ou você estar lendo um e-mail antigo depois de ter pedido **Reenviar código** — nesse caso só vale o do e-mail **mais recente**. Confira o **spam**. Se a conta já estiver confirmada, use **"Já confirmei — quero entrar"** e faça login normalmente.

**Problemas com a nuvem do grupo** (o servidor não responde, a chave é recusada, o e-mail de cadastro traz um link em vez de código, um colega não acha o projeto).
Veja [Problemas comuns na nuvem do grupo](#problemas-comuns-na-nuvem-do-grupo), em 2.4.

**Esqueci minha senha.**
Na tela de acesso à nuvem, clique em **Esqueci minha senha**, informe o e-mail da conta e clique em **Enviar código**. Chega um **código** por e-mail: digite-o na tela que se abre e clique em **Confirmar código**, e o QualiLab segue para **criar uma senha nova**. Feito isso, você entra direto. É código, e não link, porque o antivírus de link de muitas caixas institucionais abre o link antes da pessoa e o gasta. O código vale por pouco tempo e só uma vez; se ele não servir, use **Reenviar código** e digite o do e-mail mais recente. Se o e-mail trouxer um link em vez de um código (uma nuvem de grupo cujo modelo de e-mail é o padrão do Supabase), clique no link: ele abre a mesma tela de senha nova, e se der "Link expirado", peça outro. Confira o **spam**. Por segurança, a mensagem na tela é a mesma exista ou não uma conta com aquele e-mail (o app não confirma quem está cadastrado).

Se aparecer **"O servidor atingiu o limite de e-mails desta hora"**, não é problema com a sua conta:
o servidor tem uma cota de envio por hora, compartilhada entre confirmações de cadastro e
recuperações de senha, e ela se esgotou. Espere alguns minutos e tente outra vez; se insistir, avise
quem administra o servidor (a cota sobe configurando um SMTP próprio).

**A IA não falou de alguns documentos que eu selecionei (ou parou no meio de um).**
A seleção passou do que cabe num envio e foi cortada. Volte à coluna de configuração e procure a **faixa amarela**: ela diz quantos documentos ficaram **de fora** (esses não recebem sugestão nenhuma) e quantos entraram **só pelas primeiras ~133 páginas**. Para os que ficaram de fora, selecione menos documentos e rode outra vez; para um documento longo demais, divida-o em documentos menores. Os limites e o que cada corte significa estão em [17.1](#171-como-a-ia-funciona-aqui).

**O PDF importou com o texto bagunçado.**
PDFs muito visuais (colunas, tabelas, digitalizações) podem extrair mal. Tabelas não são reconstruídas. Quando possível, prefira `.docx`/`.txt`, ou cole o texto limpo.

---

## 19. Atalhos de teclado

| Atalho | Onde | Ação |
|---|---|---|
| **Botão direito** sobre uma seleção | Codificação | Menu para aplicar/criar código (a barra flutuante sobre a seleção abre o mesmo menu) |
| **Botão direito** sobre um grifo | Codificação | Remover / alterar código, anotar trecho |
| **Botão direito** sobre o grifo de um colega | Leitura ▸ Documentos (projeto coletivo) | *Concordo* / *Discordo* (ou desfazer) |
| **↑ ↓** / **Enter** | Menu do botão direito | Escolher / aplicar o código |
| **Ctrl+K** | Em qualquer tela | Paleta de comandos: ir a um documento, tela ou ação |
| **?** | Em qualquer tela (fora de campo de texto) | Mapa de atalhos |
| **1 … 5** | Codificação, com trecho selecionado | Aplicar um dos 5 códigos recentes da sessão (a lista numerada no painel) |
| **Ctrl+Z** | Codificação | Desfazer a última codificação (aplicada ou apagada) |
| **Enter** / **Shift+Enter** | Busca (**pesquisar**) | Próxima / anterior ocorrência |
| **Enter** / **Esc** | Renomear documento | Confirmar / cancelar |
| **Delete** / **Backspace** | Codificação | Excluir o grifo em foco (clique num grifo para focá-lo) |
| **↑ ↓** | Árvore de códigos | Percorrer os códigos |
| **← →** | Árvore de códigos | Fechar / abrir o nó |
| **Home** / **End** | Árvore de códigos | Primeiro / último código visível |
| **Enter** / **Espaço** | Árvore de códigos | Selecionar o código (ou aplicá-lo, se há trecho selecionado) |
| **Tab** / **Shift+Tab** | Janela de diálogo | Circular pelos controles, sem sair da janela |
| **Esc** | Em qualquer tela | Fechar o que estiver por cima: menu, busca, paleta, filtro, diálogo (num diálogo, o foco volta ao botão que o abriu) |
| **← →** | Barra de telas | Ir à tela anterior / seguinte |
| **← →** | Divisa de painel | Ajustar a largura (16 px por toque) |
| **Duplo clique** | Divisa de painel | Voltar à largura padrão |

---

## 20. Glossário

- **Código**: rótulo aplicado a um trecho; hierárquico (família → subcódigos).
- **Categoria / atributo**: propriedade do documento inteiro (sete tipos de campo).
- **Codificação**: uma aplicação de um código a um trecho específico (com autor e camada).
- **Camada**: *individual* (de cada pesquisador) ou *final* (gabarito consolidado).
- **Gabarito**: a camada final consolidada da equipe.
- **Reconciliação**: tela onde a equipe consolida o gabarito (projeto coletivo).
- **Memo**: nota analítica por projeto/documento/código/trecho.
- **Censura**: código que mascara trechos sensíveis nas saídas de transparência e no que vai para a IA. Os formatos de trabalho (`.qualilab`, QDPX, QDC, CSV, JSON) saem completos, ver [5.5](#55-censura-mascarar-trechos-sensíveis).
- **Histórico do projeto**: a trilha de auditoria do processo, na aba Memos: a lista das operações que alteraram o projeto (importações, mesclagens, exclusões, aplicações em lote, consolidações, exportações), com data e autor. Não desfaz nada nem guarda conteúdo apagado, ver [11.1](#111-histórico-do-projeto-a-trilha-de-auditoria).
- **Co-ocorrência**: dois códigos aplicados ao mesmo trecho (ou sobrepostos).
- **Conexão**: relação nomeada entre dois códigos, ou entre código e categoria, como *contradiz* ou *é parte de*; é anotação, não medida, ver [7.5](#75-conexões-dizer-o-que-um-código-tem-a-ver-com-outro).
- **Discordância**: o veredito *Discordo* sobre o código de um colega, na Leitura ou na Reconciliação; não apaga nada nem entra nas contagens, ver [9](#9-leitura).
- **Espelho**: retrato do projeto inteiro num instante, para restaurar depois, ver [16](#espelhos-do-projeto-ponto-de-restauração).
- **Modo (armazenamento)**: onde os dados ficam (arquivo, rascunho ou nuvem).
- **Tipo de projeto**: individual (sem reconciliação) ou coletivo.
- **Papel**: administrador (esquema, gabarito, membros, espelhos), membro (codifica) ou somente leitura (lê e comenta em memos). O que cada papel pode fazer se ajusta item a item na matriz do projeto, ver [13](#o-que-cada-papel-pode-fazer-decidido-na-criação).
- **REFI-QDA / QDPX / QDC**: padrão aberto de intercâmbio entre ferramentas de QDA.
- **ATI**: *Annotation for Transparent Inquiry*, método de transparência do QDR.
- **W3C Web Annotation**: padrão aberto de dados de anotação (base do ATI, hypothes.is etc.).
- **Opt-in**: recurso desligado por padrão que só age quando você o aciona (a regra da IA no QualiLab).
- **BYO-key** (*bring your own key*): usar a sua própria chave de API de um provedor de IA (o padrão no QualiLab; guardada só no seu navegador).
- **Explorar com IA** (até a v1.4.37, "MCP/RAG"): a tela (experimental) em que a IA **pede** o material de que precisa, em vez de receber um recorte que você montou antes; cada pedido dela fica visível. Ver [17.6](#176-explorar-com-ia-a-ia-pede-o-material-em-vez-de-receber).
- **Provedor / LLM**: o serviço de modelo de linguagem que a IA chama (Gemini, OpenAI, Anthropic, Azure, um compatível com OpenAI, ou o **Ollama local** na sua própria máquina).
- **Ollama local**: modelo de linguagem rodando na sua máquina (via [Ollama](https://ollama.com/)), chamado **direto pelo navegador**, sem passar pelo servidor, a opção em que o material **não sai do seu computador**.

---

<p align="center"><sub>QualiLab, o seu laboratório de pesquisa qualitativa. Desenvolvido por <a href="https://orcid.org/0000-0002-5165-6232">Luiz Pimenta Filho</a> (LabDados / FGV Direito SP). Licença MIT.</sub></p>
