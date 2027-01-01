<p align="center"><b>Português</b> · <a href="docs/README.en.md">English</a> · <a href="docs/README.es.md">Español</a></p>

<p align="center">
  <a href="https://qualilab.app"><picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/images/logo-escuro.svg">
    <img src=".github/images/logo-claro.svg" alt="QualiLab QDA" width="360">
  </picture></a><br>
  <b>o seu laboratório de pesquisa qualitativa</b><br>
  <sub>your own lab for qualitative research</sub>
</p>

<p align="center">
  <a href="https://doi.org/10.5281/zenodo.21935682"><img src="https://img.shields.io/badge/DOI-10.5281%2Fzenodo.21935682-1682D4?labelColor=00427A" alt="DOI 10.5281/zenodo.21935682"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/Licença-MIT-1682D4?labelColor=00427A" alt="Licença MIT"></a>
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/Versão-2.0.0-1682D4?labelColor=00427A" alt="Versão 2.0.0"></a>
  <a href="https://qualilab.app/manual-pt"><img src="https://img.shields.io/badge/Idiomas-PT%20·%20EN%20·%20ES-1682D4?labelColor=00427A" alt="Idiomas PT · EN · ES"></a>
</p>

O QualiLab QDA é um software **gratuito e de código aberto** de análise qualitativa de dados (QDA/CAQDAS), uma alternativa a opções pagas como ATLAS.ti, NVivo e MAXQDA. É amigável para quem está começando, sem abrir mão de recursos avançados. Trabalhe sozinho, no seu computador e até sem internet, ou em equipe, na nuvem do próprio grupo. Os dados ficam sob o seu controle, e a IA é opcional.

Abra no Chrome ou no Edge, sem instalação nem assinatura, [instale grátis pela Microsoft Store](https://apps.microsoft.com/detail/9pd7qqgp75g2) ou [baixe o `index.html`](https://github.com/LuizPF42/QualiLab/releases/download/stable/index.html) para usar sem internet.

<p align="center">
  <a href="https://qualilab.app"><b>Abrir o QualiLab</b></a> &nbsp; · &nbsp; <a href="https://apps.microsoft.com/detail/9pd7qqgp75g2"><b>Microsoft Store</b></a> &nbsp; · &nbsp; <a href="https://qualilab.app/manual-pt"><b>Manual de uso</b></a> &nbsp; · &nbsp; <a href="https://github.com/LuizPF42/QualiLab-plugin"><b>Plugin (Claude, ChatGPT, Gemini)</b></a>
</p>

<p align="center">
  <img src="docs/manual-img/00-codificar-e-categorias.png" alt="Codificação de uma entrevista no QualiLab: trechos destacados em cores, o menu de códigos aberto sobre a frase selecionada e, à direita, as categorias do documento respondidas." align="top"><br>
  <sub>QualiLab no navegador, com menus, códigos e categorias.</sub><br>
  <sup>Experimente com o corpus acima (fictício) no modo rascunho.</sup>
</p>

| Na pesquisa | O que você pode fazer |
| --- | --- |
| Análise qualitativa | Combine códigos nos trechos, categorias por documento e memos de análise. |
| Análise visual e relações | Estabeleça conexões entre códigos ou categorias, e visualize frequências, nuvens de palavras, co-ocorrências e mais. |
| Busca semântica | Encontre palavras de sentido parecido em todos os documentos. O modelo roda no seu navegador, sem enviar nenhum texto pela internet. |
| Trabalho em equipe | Codifique de forma independente, compare decisões e reconcilie divergências. |
| Privacidade e propriedade dos dados | Trabalhe localmente ou use uma nuvem própria do seu grupo, configurada com as regras de segurança e privacidade pelo próprio QualiLab. |
| IA opcional, com conferência de citações | A IA vem desativada por padrão. Se optar por usá-la, escolha o modelo e confira o prompt. O QualiLab verifica se ela reproduziu fielmente os trechos citados e, quando possível, se indicou o documento correto. |
| Escrita científica | Leve tabelas editáveis, citações com referência, gráficos e um rascunho da seção de métodos para o seu artigo ou dissertação. |
| Quadros de evidências | Reúna trechos que sustentam ou contrariam um argumento e mostre quantos foram selecionados do conjunto analisado. |
| Ciência aberta | Publique materiais suplementares interativos, documente o processo de análise e declare o uso de IA. |
| Portabilidade | Salve o projeto em um arquivo `.qualilab` e troque dados com outras ferramentas via QDPX. |

> [!NOTE]
> O QualiLab é desenvolvido por [**Luiz Pimenta Filho**](https://luizpf42.github.io/) no âmbito do [**LabDados / FGV Direito SP**](https://direitosp.fgv.br/nucleos-de-pesquisa/laboratorio-dados-pesquisa-empirica-direito-labdados). O código é escrito com o [**Claude Code**](https://claude.com/claude-code), da Anthropic, sob direção e revisão do autor.
>
> Inspirado por **[Taguette](https://www.taguette.org/about.html)**, **[Magnolia](https://www.caledavis.eu/magnolia.html)**, **[QualCoder](https://github.com/ccbogel/qualcoder) (e [Exegete](https://github.com/nicotem/exegete))** e **[OpenQDA](https://openqda.org/)** — projetos que merecem o seu apoio; os créditos estão [no fim](#créditos-referência-e-licença).

> [!IMPORTANT]
> Antes de usar dados reais, confira [Onde os dados ficam e sua privacidade](#onde-os-dados-ficam-e-sua-privacidade) e a seção [Responsabilidade e limites](#responsabilidade-e-limites). O QualiLab não representa posição institucional da FGV, que não tem qualquer responsabilidade pelo software.

[Transparência](#transparência-e-visibilidade-para-sua-pesquisa) · [Funcionalidades](#o-que-ele-faz) · [Privacidade](#onde-os-dados-ficam-e-sua-privacidade) · [Instalação](#executando-localmente) · [Colaboração](#equipe-e-projeto) · [IA](#ia-desligada-por-padrão-e-com-a-sua-chave) · [Interoperabilidade](#formatos-e-interoperabilidade) · [Como citar](#como-citar-o-qualilab)

---

## Por que existe

Um levantamento sistemático de 28 ferramentas de análise qualitativa, publicado em 2025 por Jan Küster e Karsten D. Wolf (Universidade de Bremen), conclui que **"o estado atual do CAQDAS é inadequado para sustentar plenamente práticas de pesquisa qualitativa de ciência aberta"**.

Entre os principais achados, o campo é dominado por software proprietário, com licenças caras. A maioria das ferramentas não oferece colaboração em tempo real nem trilha de auditoria do processo. Apenas **2** têm uma política de segurança pública. Das que integram IA, **nenhuma revela ao usuário o *prompt*** que antecede as chamadas, e poucas permitem usar um modelo local. Nas palavras dos autores, as ferramentas veteranas **"evoluíram para aplicações grandes, complexas e pesadas, com interfaces por vezes confusas".**

O QualiLab busca ser o mais intuitivo possível: você carrega um documento, seleciona um trecho e já codifica, sem configuração prévia. Ao mesmo tempo, oferece um esquema de categorias nativo que convive com a codificação de trechos de forma integrada, no mesmo ambiente, sem precisar alternar entre software e planilhas e permitindo análises cruzadas.

O QualiLab também busca um bom meio-termo entre individual e coletivo: um modo 100% local e off-line para pesquisas próprias, com todas as funções essenciais de análise, e nuvem própria para coletivas, com camadas de codificação por pesquisador, reconciliação, papéis de administrador, membro e somente-leitura, tudo nativo, sem precisar de troca de arquivos por e-mail ou nuvens pessoais e fusões complicadas.

> Küster, J.; Wolf, K. D. **The Current State of CAQDAS is Insufficient for Open Science Qualitative Research.** *Electronic Communications of the EASST*, v. 85 (deRSE25), 2025. DOI [10.14279/eceasst.v85.2709](https://doi.org/10.14279/eceasst.v85.2709), licença CC-BY 4.0.

### Onde o QualiLab está nessa régua

A coluna central mostra quantas das 28 ferramentas atendiam a cada critério em 2025 (antes da criação do QualiLab).

| Critério | Levantamento (n=28) | QualiLab |
|---|---|---|
| Licença livre | 12 livres, 13 proprietárias, 3 sem licença | ✅ MIT |
| Custo por usuário/ano | €95 a €430 nas proprietárias | ✅ €0 |
| Roda sem competência técnica para instalar | apontado como **o** gargalo do software aberto do campo | ✅ é uma URL, sem instalação e sem build; instalação opcional (PWA via MS Store), com janela própria, ícone nos arquivos e abertura por duplo clique |
| Windows · macOS · Linux · Web | 13 · 12 · 7 · 18 | ✅ os quatro |
| Interoperabilidade REFI-QDA completa | 9 (sendo 7 proprietárias) | ✅ QDPX (validado contra o `Project.xsd` oficial) + QDC, com [o que o formato não guarda](#formato-de-intercâmbio) avisado na exportação |
| Colaboração em tempo real | 5 | ✅ |
| Sem servidor obrigatório | 20 oferecem alguma forma de *on-premise* | ✅ o modo Arquivo não tem servidor nenhum; a nuvem é a do seu grupo, numa conta de vocês |
| Exportação sem perda para revisão | "a perda de dados na exportação impossibilita a reprodução" | ✅ o `.qualilab` é *round-trip* completo |
| **`system prompt` da IA visível ao usuário** | **0** | ✅ o prompt inteiro pode ser lido antes de enviar, em **⚙ Configurar Prompt**; na Explorar com IA, as instruções fixas aparecem na abertura, e cada consulta, na conversa |
| **`system prompt` editável** | 0 | ✅ postura, instruções e memos injetados |
| Modelo de IA local ou próprio | 2 | ✅ Ollama local, endpoint próprio, Azure |
| Análise de IA sem passar por servidor do fornecedor | 0 entre as proprietárias | ✅ BYOK, o navegador chama o provedor direto |
| Codificar texto · PDF | 26 · 6 | ✅ os dois (no PDF, texto **e** região) |
| Codificar planilha · áudio · vídeo · imagem | 2 · 11 · 12 · 11 | ✅ planilha: importa `.csv` e `.xlsx`, e cada linha vira um documento codificável; só não codifica dentro da grade · ❌ áudio, vídeo e imagem: fora de escopo (abaixo) |
| **Trilha de auditoria do processo** | 7 | ✅ desde a 2.0.0: cada ação individual, com autor e hora, ao lado das operações do projeto (registradas desde a 1.4.51), e as dez últimas ações de cada pessoa reversíveis (Acompanhar ▸ Trilha de auditoria); só-acréscimo na nuvem, exportável em CSV, com resumo no Relatório |
| Metadado de citação (`CITATION.cff`) | 3 | ✅ |
| Política de segurança pública | 2 | ✅ [`SECURITY.md`](.github/SECURITY.md) |
| Arquivado com DOI (Zenodo) | 4 | ✅ [`10.5281/zenodo.21935682`](https://doi.org/10.5281/zenodo.21935682) |
| Arquitetura de plugins · scripts | 1 · 3 | ½ ☑️ apenas o [QualiLab Plug-in](https://github.com/LuizPF42/QualiLab-plugin); os demais, excluídos por decisão (abaixo) |

**Fora do escopo.** O QualiLab é uma ferramenta de **texto**. Áudio, vídeo e imagem exigem anotação sobre linha do tempo ou sobre pixels, que é outro produto e não uma funcionalidade a mais. Para isso, veja o [QualCoder](https://github.com/ccbogel/qualcoder) ou o [Magnolia](https://www.caledavis.eu/magnolia.html).

**Extensibilidade por dados, não por plugins.** O QualiLab não tem arquitetura de plugins, por ser um arquivo único `index.html` que faz o app rodar sem instalação. O que ele oferece no lugar são duas superfícies abertas: o formato **`.qualilab`**, legível por um [**Plug-in só leitura para assistentes de IA**](https://github.com/LuizPF42/QualiLab-plugin) com a sua própria assinatura (preservando censuras), e a exportação em formatos padrão aberto ([**REFI-QDA**](https://www.qdasoftware.org/) e [**W3C Web Annotation**](https://www.w3.org/TR/annotation-model/)).

---

<a name="da-análise-à-publicação"></a>

## Transparência e visibilidade para sua pesquisa

A pesquisa qualitativa não termina na codificação. Sua análise fica mais forte apresentando os achados, mostrando como se chegou a eles e apresentando a outros pesquisadores as evidências.

- **Para escrever.** Copie para o Word tabelas de participantes, livros de códigos e frequências como tabelas editáveis ou exporte os dados em CSV. Salve gráficos em SVG ou PNG.
- **Para sustentar argumentos.** Monte um quadro com trechos favoráveis e contrários, referências das fontes e notas analíticas.
- **Para documentar o método.** Revise um rascunho que descreve o corpus, a codificação, o uso de IA e, quando aplicável, o desenho do estudo.
- **Para compartilhar.** Exporte um relatório interativo com evidências clicáveis, imprima o relatório padrão em PDF ou publique anotações em formato aberto.

![À esquerda, a nuvem de palavras dos trechos codificados; à direita, as peças prontas: tabela de participantes, livro de códigos, frequência dos códigos e texto de métodos.](docs/manual-img/00a-nuvem-e-pecas.png)

---

## O que ele faz

Uma linha por recurso: aqui é o inventário. O **passo a passo** de cada um está no [manual do usuário](docs/MANUAL.md).

<a name="material"></a>
<details>
<summary><strong>Material e formatos de entrada</strong></summary>

| Recurso | O que é |
|---|---|
| **Formatos de entrada** | `.txt`, `.md`, `.docx`, `.pdf` e colar texto. Planilha (`.csv`/`.xlsx`): cada linha vira um documento. Pasta do **Zotero** (RDF): cada referência com PDF vira um documento, os metadados viram categorias e a referência vira memo |
| **Reflow de PDF** | detecta **colunas** (artigo em duas colunas deixa de sair embaralhado), remove cabeçalho, rodapé e número de página repetidos, remonta parágrafos independentemente da entrelinha, corrige hifenização de fim de linha e de-duplica sobre-impressão |
| **`.docx` sem sujeira** | títulos, listas e tabelas viram texto limpo por quebra de linha e indentação, **sem marcadores injetados** (que virariam conteúdo codificável) |
| **PDF original** | a página de verdade, com os seus grifos desenhados sobre ela; dá para selecionar e codificar ali. Use as miniaturas, o sumário e o filtro de páginas codificadas para navegar no PDF. |
| **OCR no navegador** | a página inteira ou **por área** (arraste um retângulo, revise o texto lido, codifique). Roda no navegador, sem servidor (baixa o motor no primeiro uso; depois funciona offline) |
| **Página do trecho** | a correspondência trecho ↔ página sobrevive à ida e volta e aparece na Leitura, no Relatório e nos exports (CSV/JSON/W3C) |
| **Editar o texto extraído** | corrige a extração e **reancora automaticamente os grifos** já feitos |
| **Sinal de qualidade** | avisa quando um documento provavelmente saiu mal extraído (vazio, sem espaços entre palavras, glifos quebrados, OCR de baixa confiança) |

</details>

<a name="codificação-e-esquema"></a>
<details>
<summary><strong>Codificação e categorias</strong></summary>

| Recurso | O que é |
|---|---|
| **Codificar trechos** | selecione e aplique pelo botão direito; **Ctrl+Z** desfaz a última |
| **Códigos hierárquicos** | cor por família e tonalidade por profundidade; matiz e saturação personalizáveis, propagados à subárvore |
| **Família × código** | uma regra só: quem tem subcódigos **agrupa** e não recebe trechos; a contagem da família soma os filhos |
| **Categorias do documento** | sete tipos (texto fechado, texto aberto, número, data, sim/não, múltipla escolha, caixa de seleção). A descrição de cada uma é a **instrução de codificação** — o mesmo texto que a pessoa lê e que entra no prompt da IA |
| **Esquema em lote** | agrupar, mesclar, promover a Hierarquia 0, **dividir** um código em subcódigos, e um **mapa espacial** dos códigos |
| **Conexões** | registre como dois códigos, duas categorias ou um código e uma categoria se relacionam: *Ativismo judicial* **contradiz** *Deferência ao legislador*. Use uma das seis relações prontas ou crie a sua, com direção, comentário e, se quiser, um trecho como evidência. É uma anotação sua, não uma medida ([manual](https://qualilab.app/manual-pt#mapa-conexoes)) |
| **Quadro de conexões** | uma folha em branco para montar uma hipótese: arraste os códigos e as categorias dela e puxe as setas. Cada projeto pode ter vários quadros, exportados como figura (SVG, PNG) e no `.qdpx`. Rede, Matriz e Tabela mostram todas as conexões ([manual](https://qualilab.app/manual-pt#quadro-conexoes)) |
| **Busca** | literal (expressão regular, maiúsculas, palavra inteira) e global em todo o corpus |
| **Busca semântica (≈)** | clique em **≈**, ao lado da caixa de pesquisa no alto da tela, e digite uma ideia: o app sugere termos do seu corpus com sentido próximo: *medo* traz **receio**, **assustador**, **insegura**. O [modelo](https://huggingface.co/Xenova/paraphrase-multilingual-MiniLM-L12-v2) roda no navegador, sem chave e sem servidor, em todos os modos. Na primeira vez, baixa cerca de 113 MB (224 MB com WebGPU) |
| **Censura** | um código especial marcado com ⦸ e hachuras no texto, que mascara os trechos nas saídas de Publicar e no que vai para a IA; a sua tela e os arquivos de trabalho seguem com o texto inteiro |

</details>

<a name="telas"></a>
<details>
<summary><strong>Telas de análise e visualização</strong></summary>

O menu lateral organiza as telas por etapa. Use **Ctrl+K** para ir direto à tela desejada.

| Tela | Para quê |
|---|---|
| **Codificação** | o leitor com os grifos, mais os painéis de categorias e de códigos |
| **Reconciliação** | *(coletivo)* agrupa as codificações sobrepostas, mostra quem concorda e quem discorda, com a justificativa de cada um, filtra por codificador e por categoria do documento, e consolida o gabarito. Explore as decisões por tipo de divergência, documento ou código. |
| **Leitura** | reler o resultado: o documento inteiro com os grifos no contexto, ou todos os trechos de um código. As pastas agrupam os documentos por categoria e valor. |
| **Gráficos** | frequência, nuvem de palavras, co-ocorrência, código × categoria, cobertura, tempo, concordância entre codificadores e conexões. Clicar numa barra abre a Leitura naquele código. Cada figura é numerada e indica a base e a fonte. |
| **Memos** | nota analítica por projeto, documento, código **ou trecho**, compartilhada e co-editável |
| **Esquema** | organizar códigos e categorias em lote |
| **Trilha de auditoria** | o que mudou no projeto, quando e por quem, numa linha do tempo com filtros e com as suas dez últimas ações reversíveis |
| **Publicar** | Peças prontas, Quadro de evidências e Relatório |

</details>

<a name="equipe-e-projeto"></a>
<details>
<summary><strong>Pesquisa em equipe</strong></summary>

| Recurso | O que é |
|---|---|
| **Camadas** | cada pesquisador codifica na sua (`individual`); a equipe consolida um gabarito (`final`) na Reconciliação. Vale também para as respostas de categoria |
| **Papéis** | administração, membro e somente-leitura. O que cada papel pode fazer (comentar, codificar, adicionar documentos, criar códigos, usar IA) se decide item a item, ao criar o projeto. As regras valem no servidor, e não só na tela |
| **Distribuição de documentos** | matriz documentos × pesquisadores, com rodízio: cada um só **enxerga** o que lhe foi atribuído |
| **Codificação cega** | cada pessoa vê só o próprio trabalho, sem o gabarito nem as conversas de IA dos colegas. As marcas de censura de todos continuam à vista |
| **Verbete travado** | opcional: só a administração edita a definição dos códigos, para o instrumento não mudar no meio de uma rodada |
| **Tipos de projeto** | individual (tudo vai direto ao gabarito) ou coletivo |
| **Tempo real** | codificações, respostas de categoria, memos, documentos, códigos, categorias e mudanças da equipe sincronizam ao vivo (com verificação de reserva a cada ~1 min se o canal oscilar; os memos, quando ele volta ou ao trocar de tela). Conexões e quadros pedem recarregar a página |
| **Nuvem do grupo** | um servidor próprio da equipe, numa conta própria do **Supabase**: **Criar minha nuvem**, na tela de entrada, cria o servidor (com todas as regras de segurança e privacidade aplicadas) depois que você autoriza no supabase.com, e fornece o link para a equipe |

</details>

<a name="ia-desligada-por-padrão-e-com-a-sua-chave"></a>
<details>
<summary><strong>Inteligência artificial</strong></summary>

**A IA vem desligada.** Ao criar um projeto, você decide se ela fica disponível para ninguém, só para a administração ou para todos. Mesmo ligada, nada é enviado sem um clique seu.

Para usá-la, clique em **configurar chave**, no cabeçalho, informe a sua chave e escolha um modelo. O navegador fala direto com o provedor (com Azure ou servidor próprio, pode usar a nuvem do seu grupo como passagem se a conexão direta falhar, sem guardar a chave).

| Recurso | O que é |
|---|---|
| **Auto-codificação** | cinco assistentes: **Repetir Codificação** (sem IA), **Sugerir Codificação**, **Sugerir Categorização**, **Definir Categoria** e **Organizar Códigos**. Você aprova ou recusa item a item, e nada é gravado sem confirmação |
| **Analisar com IA** | conversa sobre o material que você recorta (documentos, trechos por código, ou os dois), citando as fontes, com postura metodológica escolhível e prompts salvos |
| **Explorar com IA** | 17 ferramentas de só-leitura são fornecidas à IA para que ela **peça** o material em vez de receber um recorte pronto; **cada chamada aparece na tela**, lida do dado e não da narração do modelo, e as instruções que a IA recebe ficam à vista na abertura |
| **Conferência de citações** | o QualiLab procura no material enviado cada citação entre aspas de cinco palavras ou mais, mostra as que não encontrou e, quando a IA diz de que documento vieram, confere isso também |
| **Revisão de sugestões** | se a IA alterar as palavras de um trecho, você vê a versão dela ao lado do texto original. O grifo é sempre feito no original |
| **Prompt visível e editável** | em **⚙ Configurar Prompt**, veja e ajuste o que será enviado, com o modelo, a estimativa de tokens e o custo em reais, antes de enviar |
| **Modo cego** | a IA responde sem ver o seu gabarito, e o painel mostra quanto vocês concordam |
| **Memória do projeto** | anotações que passam de uma conversa para outra. A IA propõe, você aprova e pode desligar cada uma |
| **Provedores** | Gemini, OpenAI, Anthropic, Azure OpenAI ou qualquer API no formato clássico da OpenAI (DeepSeek, Mistral, Qwen, vLLM), direto ou via **OpenRouter** (uma chave para centenas de modelos; é um intermediário, e o material passa pelo servidor dele), e **Ollama local**, em que nada sai da sua máquina |
| **Corte de material avisado** | se o material passar do limite, uma faixa diz quantos documentos ficaram de fora ou entraram só em parte |

> Desligar a IA não impede ninguém de copiar um trecho para outra ferramenta. Por isso o Relatório **relata** o que passou pelo QualiLab, em vez de prometer que nada passou por fora.

</details>

<a name="publicação-e-transparência"></a>
<details>
<summary><strong>Peças prontas para artigos e dissertações</strong></summary>

Em **Publicar → Peças prontas**, cada peça sai do seu projeto pronta para o texto:

| Peça | O que traz | Como levar |
|---|---|---|
| **Tabela de participantes** | os documentos do estudo, com as categorias que você escolher | Word ou CSV |
| **Livro de códigos** | os códigos e as suas definições, com um exemplo de cada um, se quiser | Word ou CSV |
| **Frequência dos códigos** | o número de trechos e de documentos por código | Word ou CSV |
| **Texto de métodos** | um rascunho que descreve o corpus, a codificação e o uso de IA, para você revisar | Word |
| **Citações** | qualquer trecho codificado, com a referência da fonte | copiar e colar |
| **Gráficos** | as figuras da tela Gráficos | SVG ou PNG |

As peças usam o gabarito quando existe e, na falta dele, as marcações individuais. Um trecho marcado por várias pessoas conta uma só vez.

</details>

<a name="quadros-de-evidências-e-citações"></a>
<details>
<summary><strong>Quadros de evidências e citações</strong></summary>

Na **Leitura**, clique com o botão direito em um grifo. **Copiar como citação** inclui a referência e mascara as partes censuradas. **Usar num quadro** abre o código com o trecho já selecionado.

Marque um trecho como **contrário** para distinguir no quadro o que sustenta e o que contraria o argumento. A nota informa a proporção de trechos citados. Se houver gabarito, o quadro usa apenas os trechos dele. Copie o quadro para o Word ou exporte em CSV.

![Quadro de evidências com a seleção de trechos à esquerda e a prévia da tabela à direita.](docs/manual-img/00b-quadro-de-evidencias.png)

Na imagem, feita com o estudo fictício *IA generativa na advocacia*, o quadro cita **3 dos 7 trechos** do código “Uso na sombra”, de **3 fontes**. A nota da tabela informa ao leitor quantos trechos foram selecionados.

</details>

<a name="relatórios-e-materiais-suplementares"></a>
<details>
<summary><strong>Relatórios e materiais suplementares</strong></summary>

| Saída | O que é |
|---|---|
| **Relatório Interativo (ATI)** | página HTML **auto-contida** (sem servidor) com os trechos grifados clicáveis; clicar abre a nota analítica num painel lateral. Equivale ao *overlay* da **Annotation for Transparent Inquiry** do QDR, hospedável por você |
| **Relatório Padrão** | montador por seções, com prévia ao vivo, **copiar texto** e **imprimir / PDF** |
| **Web Annotation (W3C)** | as anotações no [padrão aberto do W3C](https://www.w3.org/TR/annotation-model/) (JSON-LD), a mesma língua de dados sob o ATI, o [hypothes.is](https://web.hypothes.is/), o Anno-REP e o Dataverse |

Em projetos coletivos, **ATI e W3C** usam o gabarito quando existe e as marcações individuais quando não há gabarito. O **Relatório Padrão** segue o seletor **Ver**. As três saídas mascaram os trechos censurados.

No ATI e no W3C, **Ocultar autoria** retira os nomes de quem codificou para revisão cega. O conteúdo continua exigindo revisão para anonimização. O quadro de evidências, o ATI e o W3C omitem a nota analítica de trechos que tocam conteúdo censurado.

</details>

<a name="transparência-metodológica-e-declaração-de-uso-de-ia"></a>
<details>
<summary><strong>Transparência metodológica e declaração de uso de IA</strong></summary>

Em **Antes de publicar**, confira a censura, a autoria e as declarações que acompanham o relatório.

- **Uso de IA.** A declaração distingue a disponibilidade de IA dos registros de uso, inclusive anteriores à desativação. Para conversas salvas com citações, informa quantas citações foram encontradas no material enviado à IA e quantas não foram encontradas ou indicavam o documento errado. Também conta as codificações e as respostas de categoria aprovadas a partir de sugestões de IA.
- **Histórico.** Inclua a data inicial, o número de operações registradas e os tipos de ação.
- **Desenho do estudo.** A declaração aparece automaticamente em projetos coletivos na nuvem com categorias usadas como metadados do desenho na codificação cega.

Se o texto guardado de uma citação divergir do documento atual, o **Relatório** avisa e permite abrir o trecho na **Leitura**. Confira a citação antes de exportar. O aviso fica no aplicativo e não altera o arquivo exportado.

</details>

<a name="trilha-de-auditoria-e-espelhos"></a>
<details>
<summary><strong>Trilha de auditoria e espelhos</strong></summary>

A **trilha de auditoria** registra o que mudou no projeto, quando e por quem. O **espelho** é um retrato do projeto inteiro, que se pode restaurar.

| Trilha de auditoria | |
|---|---|
| **O que entra** | as operações (importar, mesclar, excluir, consolidar, exportar) e, desde a 2.0.0, cada ação individual (codificar, responder uma categoria, renomear, anotar), com data, autor, nomes e contagens |
| **O que não entra** | o texto do corpus, das notas e das respostas livres; leitura, navegação e tempo de tela |
| **Onde se lê** | em **Acompanhar ▸ Trilha de auditoria**, com filtros, busca e exportação em CSV. O Relatório pode incluir um resumo |
| **Desfazer** | vale para as suas dez últimas ações individuais, no mesmo navegador e enquanto nada mudou por cima delas |
| **Garantias** | na nuvem, nem o administrador edita ou apaga uma linha pela interface do banco. Não é prova forense: quem opera o servidor, ou o dono do arquivo, pode alterá-la |
| **Portabilidade** | viaja no `.qualilab`; o QDPX não tem onde guardá-la |

| Espelho | |
|---|---|
| **O que guarda** | documentos, categorias, códigos, codificações, memos, conexões, quadros, discordâncias, conversas e memórias de IA (e, na nuvem, a distribuição de documentos). Não guarda os PDFs originais |
| **Quando é criado** | quando você quiser, com rótulo, e sozinho antes de importar, limpar, excluir, mesclar, dividir, editar texto, passar um projeto da nuvem de coletivo para individual ou restaurar (no máximo um a cada 10 minutos, salvo ao limpar, ao trocar o modo e ao restaurar; ficam os 5 automáticos mais recentes) |
| **Limite** | mora no mesmo lugar do projeto, então não substitui um backup externo |

Mais detalhes no manual: [trilha de auditoria](https://qualilab.app/manual-pt#trilha-auditoria) e [espelhos](https://qualilab.app/manual-pt#espelhos).

</details>

<a name="apontar-o-seu-assistente-para-o-corpus"></a>
<details>
<summary><strong>Integração com assistentes de IA</strong></summary>

*Não faz parte do app e é opcional: vive num repositório próprio, de onde qualquer pessoa instala.*

Se você já assina o Claude, o ChatGPT ou o Gemini, pode usar essa assinatura no lugar de uma chave de IA: com o [**QualiLab Plug-in**](https://github.com/LuizPF42/QualiLab-plugin), o próprio assistente consulta o seu projeto.

| Plug-in | |
|---|---|
| **O que o assistente pode fazer** | consultar o projeto com as ferramentas da tela **Explorar com IA** (exceto a busca semântica `suggest_terms`, cujo índice fica no navegador) e as mesmas regras de conduta. Ele só lê: não altera nada |
| **Que projetos ele lê** | os `.qualilab` das pastas `QualiLab` (em Documentos e na pasta pessoal), sem subpastas, ou só o arquivo que você indicar |
| **Censura** | aplicada em tudo o que o Plug-in entrega. Atenção: um assistente com acesso próprio ao disco pode abrir o arquivo original, sem máscara |

</details>

---

<a name="onde-os-seus-dados-ficam"></a>

## Onde os dados ficam e sua privacidade

É a pergunta que decide o quanto da ferramenta você pode usar, e a resposta depende do modo. A regra de ouro: **o material só sai do seu dispositivo se você deixar.**

| Modo | Armazenamento | Indicador | Quando usar |
|---|---|---|---|
| **Arquivo** | Arquivo `.qualilab` no disco (só no **Chrome** e no **Edge**) | ícone de arquivo, verde | Trabalho solo contínuo, dados sensíveis, uso offline |
| **Nuvem** | O Supabase do seu grupo (Postgres + Auth) | ícone de nuvem, azul | Equipes colaborativas, múltiplos dispositivos |
| **Rascunho** | `localStorage` do navegador | ícone de frasco, sem cor | Só testar rápido, sem compromisso (efêmero) |

O **rascunho** some se você limpar os dados do site. Para não perdê-lo, um clique no painel do projeto o passa para arquivo ou para a nuvem. Um arquivo já aberto **reabre sozinho** na próxima sessão, com a permissão do navegador.

- **Nuvem**: a empresa Supabase hospeda o banco, sob os termos dela, e quem administra o projeto consegue ler o conteúdo. O autor do QualiLab não tem acesso a ele.
- **Antiga nuvem pública**: saiu do app na versão 2.0.0. Se você deixou um projeto nela, escreva para [contato@qualilab.app](mailto:contato@qualilab.app).
- **IA**: **vem desligada** — todo projeto nasce sem ela, e ativar é um ato ([acima](#ia-desligada-por-padrão-e-com-a-sua-chave)). Depois de ativada, os trechos que você **pedir** para analisar são enviados ao **provedor de IA** que você usar (Gemini/OpenAI/Anthropic/Azure…), sob a política dele; o **Ollama local** é a exceção (roda na sua máquina, nada sai dela). A censura é mascarada antes do envio; só no Analisar com IA você pode incluir, código a código, um trecho censurado como contexto.
- **Publicação** (Relatório Interativo / Web Annotation): o que você divulgar fica **público**.

**O QualiLab não anonimiza sozinho.** A **censura** mascara só os trechos que você marcou, e os arquivos de trabalho (`.qualilab`, QDPX, QDC, CSV e JSON) saem com o texto inteiro. Para achar outras ocorrências de um nome, use **Repetir Codificação**, que funciona com a IA desligada, e revise antes de aplicar.

<details>
<summary><strong>Contagem de uso e serviço do QualiLab</strong></summary>

**Contagem de uso.** No app publicado, criar um arquivo com conexão à internet soma uma criação ao total diário por padrão. O aviso envia só o tipo de evento, sem o nome do arquivo, o conteúdo do projeto ou um identificador pessoal. Desmarque **Contar a criação deste projeto** antes de criar o arquivo para desativar o envio. O navegador guarda essa preferência. Abrir ou reabrir arquivos, usar o rascunho e entrar numa nuvem não contam.

**Por que contar.** O QualiLab opta pela sua privacidade e não usa telemetria tradicional. Para saber quantos projetos são criados e mostrar que a ferramenta é usada, guarda apenas o total de cada dia, sem nome, IP ou qualquer outra informação.

**Por que a nuvem passa por um serviço do QualiLab.** O Supabase não aceita que uma página como a do QualiLab crie, atualize ou reative uma nuvem diretamente. Um pequeno serviço faz isso por você e também encontra a nuvem pelo nome curto. Ele não recebe a sua pesquisa nem guarda a autorização. Cada nuvem criada assim é contada, sem opção de desligar; a configuração à mão não passa por ele.

**E o endereço IP?** Todo site recebe o IP de quem o acessa. O Supabase, que hospeda esse serviço e a contagem, guarda o registro dos acessos por alguns dias. O QualiLab não usa esse endereço nem o junta à contagem.

</details>

<a name="modo-rascunho-backup-automático-em-pasta"></a>
<details>
<summary><strong>Modo rascunho</strong></summary>

Salva no próprio navegador, até ~5 MB, e serve para testar. Para trabalhar de verdade, use **Salvar como arquivo** no painel do projeto.

Se continuar no rascunho, ligue o **backup automático em pasta** (Chrome e Edge): o app mantém uma cópia `.qualilab` atualizada no seu computador. Ele fica em **pílula do projeto → Onde ficam os dados**. Se o navegador não conseguir salvar, um aviso vermelho oferece o download na hora.

</details>

<a name="modo-arquivo-para-dados-sensíveis"></a>
<details>
<summary><strong>Modo arquivo</strong></summary>

O projeto é um arquivo `.qualilab` seu, em qualquer pasta, HD externo, volume criptografado ou servidor institucional. Nada precisa ser enviado para salvá-lo. Funciona no **Chrome** e no **Edge**; no Firefox e no Safari, use o rascunho (para trabalhar localmente) ou a nuvem.

Também funciona sem internet: PDF, Word, OCR e planilha só pedem rede no primeiro uso. Para dados sensíveis, teste esses recursos antes de desconectar e veja se a pasta escolhida não sincroniza com um serviço de nuvem.

</details>

<a name="modo-nuvem-a-nuvem-é-do-seu-grupo"></a>
<details>
<summary><strong>Modo nuvem</strong></summary>

**Cada grupo usa a própria nuvem**, numa conta do grupo no Supabase. O banco pertence a quem pesquisa, as chaves ficam com quem for autorizado, e o material não passa pelo autor do QualiLab.

| Nuvem do grupo | |
|---|---|
| **Criar** | **Criar minha nuvem**, na tela de entrada: dê um nome curto, escolha a região e autorize no supabase.com. O app devolve o **link para a equipe**. A autorização não fica guardada ([passo a passo](https://qualilab.app/manual-pt#criar-nuvem)) |
| **Entrar** | pelo link da equipe ou pelo **nome curto**, que fica num cadastro aberto: use o nome do grupo, não o de uma pessoa |
| **Convidar** | o link de convite já leva o código do projeto. Antes de trocar de servidor, o app mostra o endereço e pede confirmação |
| **Atualizar** | o app avisa quando o servidor está desatualizado e oferece a atualização. À mão, rode de novo o [`supabase/schema.sql`](supabase/schema.sql): ele não apaga projetos nem dados |
| **Sem conexão** | codificações, respostas, notas e conversas de IA esperam numa fila e sobem sozinhas, mesmo se você fechar a aba. Mudanças em documentos, no esquema e na equipe avisam na hora se falharem |

**O que a nuvem não resolve:**

- **Não há criptografia ponta a ponta**: quem administra o projeto consegue ler o conteúdo. Para material sensível, use o modo Arquivo.
- Quem tem o endereço da nuvem pode criar uma conta nela, sem confirmar o e-mail, mas não vê projeto nenhum sem o código de convite.
- Cópias de segurança e limites do plano são por conta do grupo ([manutenção do servidor](https://qualilab.app/manual-pt#servidor-dia)).

</details>

---

## Instalação e configuração

<a name="executando-localmente"></a>
<details>
<summary><strong>Executar localmente e instalar como aplicativo</strong></summary>

**No navegador:** abra [qualilab.app](https://qualilab.app) no Chrome ou no Edge. Não há o que instalar.

**Como aplicativo:** no Windows, instale pela [Microsoft Store](https://apps.microsoft.com/detail/9pd7qqgp75g2), onde ele se chama **QualiLab QDA** (o "QualiLab" sem sobrenome é outro programa). Nos outros sistemas, use "Instalar QualiLab" na barra de endereço. O aplicativo abre sem internet, tem janela própria e abre os seus `.qualilab` com duplo clique.

**Num arquivo só:** [baixe o `index.html`](https://github.com/LuizPF42/QualiLab/releases/download/stable/index.html) e dê duplo clique. Ele funciona sem servidor. PDF, Word, OCR e planilha pedem internet no primeiro uso. Para garantir que continuem disponíveis sem rede depois, prefira o aplicativo instalado (que mantém o cache offline). Se o seu navegador bloquear arquivos locais, abra a pasta por um servidor simples, como `python -m http.server 8000`.

</details>

<a name="configuração-da-nuvem-supabase"></a>
<details>
<summary><strong>Configuração da nuvem (Supabase)</strong></summary>

O caminho normal é **Criar minha nuvem**, na tela de entrada: o app monta o servidor por você, e o [manual](https://qualilab.app/manual-pt#criar-nuvem) mostra cada tela.

**Um cuidado para qualquer nuvem:** o e-mail que vem com o Supabase só chega a quem é da conta dona do projeto. Para que os colegas recuperem a senha por e-mail, configure um serviço de envio (SMTP) próprio, ou [defina uma senha provisória](https://qualilab.app/manual-pt#senha-esquecida).

Para montar o servidor à mão ou publicar a sua própria cópia, veja [Para quem programa](docs/DEVELOPERS.md#configurar-a-nuvem-à-mão).

</details>

---

## Formatos e interoperabilidade

Nada do que você produz aqui fica preso aqui. Esta seção reúne o que entra, o que sai, e o que cada formato preserva ou perde.

<a name="importação-e-exportação"></a>
<details>
<summary><strong>Importação e exportação</strong></summary>

| Formato | Importa | Exporta | Notas |
|---|:---:|:---:|---|
| **`.qualilab`** (nativo) | ✅ | ✅ | O projeto inteiro, sem perda de análise, em qualquer modo. Ao importar num projeto coletivo, **preserva a resposta de cada pesquisador** de origem. Formato aberto e documentado ([abaixo](#o-qualilab-não-é-um-formato-mágico)) |
| **QDPX** ([REFI-QDA](https://www.qdasoftware.org/)) | ✅ | ✅ | Intercâmbio com ATLAS.ti, MAXQDA, NVivo, Quirkos, QualCoder. O pacote gerado é **validado contra o `Project.xsd` oficial (v1.0)** por um harness de round-trip mantido no repositório de desenvolvimento — o que é **tentativa de intercompatibilidade, não garantia**. Importa `.qdpx` do ATLAS.ti com os PDFs |
| **QDC** (codebook [REFI-QDA](https://www.qdasoftware.org/)) | ✅ | ✅ | Só o livro de códigos (é o que o formato tem). Compatível com o codebook do Taguette |
| **`.sqlite3`** (Taguette) | ✅ | ✕ | O projeto nativo do Taguette lido direto no navegador, via [sql.js](https://github.com/sql-js/sql.js): documentos, tags com hierarquia e trechos |
| **Zotero RDF** (pasta) | ✅ | ✕ | Coleção exportada com arquivos. Você escolhe quais metadados viram categorias e o que é listado, pelo nome, antes de entrar |
| **Planilha** (`.csv`/`.xlsx`) | ✅ | ✅ | Importa `.csv` e `.xlsx`, exporta `.csv`. Importa documentos (uma linha por documento), reimporta o **CSV de atributos** e também importa trechos codificados de planilhas, sempre com prévia do que muda antes de gravar |
| [**Web Annotation (W3C)**](https://www.w3.org/TR/annotation-model/) · **Leitor ATI** | ✕ | ✅ | Na aba Relatório. Censura mascarada |
| **CSV de trechos** | ✅ | ✅ | Um trecho por linha (documento, código, página, autor, camada); também pode ser reimportado pela importação de trechos por planilha, mas o autor e a camada de cada linha não voltam: tudo entra em nome de quem importa, na camada que a pessoa escolher (para guardar um e outro, use o `.qualilab`) |
| **JSON** | ✕ | ✅ | Documentos, categorias (e respostas), códigos e codificações com camada, autor e página, sem memos, IA, histórico nem conexões (para isso, o `.qualilab`) |

> Os formatos de **trabalho e migração** saem **crus, censura inclusive**: é por eles que você leva o seu material para outra ferramenta e o traz de volta, e mascarar ali seria perda irreversível. Quem mascara são as saídas de **transparência**. O menu de exportação avisa isso na hora.

</details>

<a name="o-qualilab-não-é-um-formato-mágico"></a>
<details>
<summary><strong>Estrutura do arquivo <code>.qualilab</code></strong></summary>

O `.qualilab` é um formato aberto: **não é preciso ter o QualiLab para lê-lo**. Sem PDF, é um arquivo JSON, que abre em qualquer editor de texto. Com PDF, é um zip com o projeto e os originais.

Ele guarda o texto inteiro, inclusive o censurado. Na exportação, ficam de fora a distribuição de documentos, os espelhos e o que o app refaz sozinho, como o índice da busca semântica.

O esquema completo e um exemplo em Python estão em [Para quem programa](docs/DEVELOPERS.md#estrutura-do-arquivo-qualilab).

</details>

<a name="formato-de-intercâmbio"></a>
<details>
<summary><strong>Formato de intercâmbio</strong></summary>

**QDPX** (projeto completo) e **QDC** (livro de códigos) seguem o padrão aberto [REFI-QDA](https://www.qdasoftware.org/), da *Rotterdam Exchange Format Initiative*, a quem cabe o crédito pelo formato. O QualiLab importa e exporta os dois, e os arquivos gerados são validados contra o esquema oficial.

O QDPX não tem onde guardar quem respondeu cada categoria nem a separação entre gabarito e codificações individuais. Na exportação, o app diz o que se perde e pergunta quais codificações levar. Confira o resultado na ferramenta de destino. A [declaração de conformidade](docs/DEVELOPERS.md#conformidade-com-o-refi-qda) está em Para quem programa.

</details>

<a name="transparência-ativa-da-rt--qdr--ati"></a>
<details>
<summary><strong>Transparência ativa</strong></summary>

O QualiLab adota as práticas de **transparência da pesquisa qualitativa** do movimento **DA-RT** e do [Qualitative Data Repository (QDR)](https://qdr.syr.edu/). O método do QDR, a **Annotation for Transparent Inquiry (ATI)**, liga cada afirmação do texto às fontes que a sustentam.

Na aba **Relatório**, você gera o **Relatório Interativo (ATI)**, uma página que pode publicar onde quiser, e a exportação em [**W3C Web Annotation**](https://www.w3.org/TR/annotation-model/), um padrão aberto lido por outras ferramentas.

</details>

---

## Para quem programa

[Convidamos contribuidores ao código](https://github.com/LuizPF42/QualiLab/issues) (para melhorias ou novas implementações)!

O código do app já é aberto (licença MIT) e está inteiro neste repositório. O repositório de desenvolvimento, com os testes e o histórico, é privado no momento por segurança, porque registra falhas ainda em correção. Com a evolução do projeto e o uso real, o objetivo é abri-lo também.

**[Para quem programa](docs/DEVELOPERS.md)** traz a configuração da nuvem à mão, a estrutura do arquivo `.qualilab`, a arquitetura e os testes.

Ao relatar um problema, diga a **versão em uso**, que aparece no rodapé do app e na tela de entrada.

<a name="backlog"></a>
<details>
<summary><strong>Backlog</strong></summary>

O que está em estudo hoje, sem data prometida. A lista completa, com o que foi descartado e por quê, fica no repositório de desenvolvimento.

- **Criptografia ponta a ponta com passkey**: trabalhar em equipe na nuvem sem que quem opera o servidor possa ler o corpus. Há uma versão em revisão, ainda fora do app.
- **Conexões entre trechos**, feitas na leitura ("esta afirmação contradiz aquela"). Hoje elas ligam dois códigos, duas categorias ou um código e uma categoria.
- **Conexões em mais telas**: na Leitura, no Relatório e na exportação W3C.
- **Desfazer em lote**: reverter uma importação ou uma aplicação de sugestões inteira. Hoje dá para desfazer as dez últimas ações individuais ou restaurar o projeto todo por um [espelho](#trilha-de-auditoria-e-espelhos).
- **Melhorias na troca de dados com outros softwares abertos**, como o [Magnolia](https://www.caledavis.eu/magnolia.html), o [labiia_quali_magnolia](https://github.com/cardososampaio/labiia_quali_magnolia) e o [IRaMuTeQ](http://www.iramuteq.org/).
- **Adoção de novos formatos abertos de troca de dados qualitativos**, como o [`qda.md`](https://github.com/MiiL-UCLouvain/qdamd-format), do [adoqQDA](https://github.com/MiiL-UCLouvain/adoqQDA).

</details>

---

<a name="limites-e-responsabilidade"></a>

## Responsabilidade e limites

O QualiLab é gratuito, de código aberto e está em desenvolvimento ativo. Antes de usá-lo com dados reais, vale conhecer alguns cuidados.

- **Os dados são seus, e as escolhas também.** Anonimizar, obter consentimento e seguir as regras da sua pesquisa (LGPD, comitê de ética, sigilo) cabe a quem pesquisa. Para material sensível, prefira o modo **Arquivo**, sem internet, e não a nuvem.
- **O que já foi revisado.** Modelos de IA (Claude Opus 5.6, Kimi K3.1 Pro, ChatGPT 6.3 Astra e Gemini Carbon) revisaram a segurança e o desempenho do QualiLab, inclusive da versão 2.0.0. Ainda não houve revisão por pares nem auditoria independente.
- **Sem garantia.** Como todo software sob licença MIT, o QualiLab é oferecido como está, e o autor não responde por perda de dados, vazamento ou uso indevido. Ele não representa a FGV nem qualquer outra instituição, que não têm responsabilidade por ele.

<details>
<summary><strong>Limites técnicos</strong></summary>

| Assunto | O que esperar |
|---|---|
| **Navegador** | o modo Arquivo funciona no Chrome e no Edge. No Firefox e no Safari, estão disponíveis o modo Nuvem e o rascunho |
| **Trabalho ao vivo** | codificações, respostas, memos, documentos, códigos, categorias e mudanças da equipe (papel, modo cego e distribuição) chegam ao vivo (com verificação de reserva a cada ~1 min se o canal oscilar; os memos, quando ele volta ou ao trocar de tela). Conexões e quadros pedem recarregar a página |
| **Sem internet** | na nuvem, o que você escreve espera a conexão voltar, mas abrir outro documento ou projeto pode exigir rede. Para trabalhar offline, use o modo Arquivo |
| **Tamanho da nuvem** | o plano gratuito do Supabase oferece cerca de 500 MB ([confira](https://supabase.com/pricing)) e pausa a nuvem após cerca de uma semana quase sem uso. Os dados ficam, e quem a criou a reativa pelo QualiLab |
| **Censura** | mascara os trechos que você marcou, nas saídas de Publicar e no que vai para a IA. Ela não encontra sozinha o que é sensível nem cobre títulos, valores de categoria, memos e arquivos de trabalho (`.qualilab`, QDPX, QDC, CSV, JSON). Veja no manual [como preparar uma cópia para publicar](https://qualilab.app/manual-pt#laboratorio-copia) |
| **Voltar atrás** | o botão desfazer vale para as suas dez últimas ações. Para operações maiores, restaure um espelho, que não inclui os PDFs |
| **Troca com outras ferramentas** | o QDPX não guarda a diferença entre gabarito e codificações individuais, nem quem respondeu cada categoria. Confira o resultado na ferramenta de destino |
| **PDFs na nuvem** | o original só sobe se você autorizar. A partir daí, quem administra o banco pode abri-lo |
| **Livro de códigos** | os membros podem criar e renomear códigos, a menos que a administração restrinja. Excluir, mesclar e censurar são só da administração |
| **Distribuição e codificação cega** | existem só na nuvem, em projetos coletivos, e não vão no `.qualilab` |

</details>

**E se o projeto parar?** O QualiLab é mantido por uma pessoa, sem financiamento, com testes automáticos a cada mudança. O seu material não fica preso nele: o app é um único arquivo, que funciona offline, e tudo pode ser exportado a qualquer momento em formatos abertos (`.qualilab`, REFI-QDA, W3C, CSV, JSON).

---

## Como citar o QualiLab

Se o QualiLab ajudou na sua pesquisa, cite-o assim, com a versão que você usou (ela aparece no rodapé do app):

<a name="citar-abnt"></a>
<details>
<summary><strong>ABNT</strong></summary>

> PIMENTA FILHO, Luiz Cláudio. **QualiLab QDA**. Versão 2.0.0. [*S. l.*]: Zenodo, 2026. Programa de computador. DOI: 10.5281/zenodo.21935682. Disponível em: [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682). Acesso em: dia mês ano.

</details>

<a name="citar-apa"></a>
<details>
<summary><strong>APA</strong></summary>

> Pimenta Filho, L. C. (2026). *QualiLab QDA* (Versão 2.0.0) [Software de computador]. Zenodo. [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682)

</details>

<a name="citar-mla"></a>
<details>
<summary><strong>MLA</strong></summary>

> Pimenta Filho, Luiz Cláudio. *QualiLab QDA*. Versão 2.0.0, Zenodo, 2026, [https://doi.org/10.5281/zenodo.21935682](https://doi.org/10.5281/zenodo.21935682).

</details>

**BibTeX** (o arquivo [`CITATION.cff`](CITATION.cff) serve a gerenciadores como o Zotero):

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

### Referência

O enquadramento da [motivação](#por-que-existe) e a tabela [Onde o QualiLab está nessa régua](#onde-o-qualilab-está-nessa-régua) se apoiam em:

> Küster, J.; Wolf, K. D. *The Current State of CAQDAS is Insufficient for Open Science Qualitative Research.* **Electronic Communications of the EASST**, v. 85 (deRSE25: Selected Contributions of the 5th Conference for Research Software Engineering in Germany), 2025. DOI [10.14279/eceasst.v85.2709](https://doi.org/10.14279/eceasst.v85.2709). Licença CC-BY 4.0.

Os dados do levantamento estão publicados em domínio público (CC-0) no Zenodo e no Harvard Dataverse, e a metodologia é mantida no repositório [zemki/state-of-caqdas](https://github.com/zemki/state-of-caqdas), que aceita contribuições da comunidade.

---

<a name="créditos-referência-e-licença"></a>

## Créditos e agradecimentos

As principais inspirações foram:

- **[Taguette](https://www.taguette.org/about.html)**: ferramenta de QDA aberto, pioneira em simplicidade e funcionamento on-line, com suporte a múltiplos formatos de importação de documentos e exportação do codebook em REFI-QDA (`.qdc`).
- **[Magnolia](https://www.caledavis.eu/magnolia.html)**: QDA com foco em poder e intuitividade, codificação de áudio, vídeo e imagem, transcrição de áudio e vídeo e análise de surveys. Um projeto impressionante e totalmente gratuito que merece sua atenção.
- **[QualCoder](https://github.com/ccbogel/qualcoder)**: QDA maduro e completo (codificação de texto, imagem, áudio e vídeo; relatórios e medidas de concordância), livre e de código aberto. Uma referência robusta para quem precisa de uma ferramenta de desktop full-featured.
- O **[Exegete](https://github.com/nicotem/exegete)** permite analisar projetos no formato do QualCoder em conversa com um assistente de IA. Seu uso do Model Context Protocol (MCP) inspirou a criação do **[QualiLab-plugin](https://github.com/LuizPF42/QualiLab-plugin)**, que dá ao assistente acesso somente para leitura aos documentos, códigos, trechos codificados e memos do projeto.
- **[OpenQDA](https://openqda.org/)** ([código](https://github.com/openqda/openqda), AGPL-3.0): QDA aberto e colaborativo, feito na Universidade de Bremen, com arquitetura pensada desde o começo para receber extensões da comunidade. É o projeto de Jan Küster e Karsten D. Wolf, os autores do levantamento que enquadra a [motivação](#por-que-existe) deste README: a crítica que abre o texto vem de quem também está construindo uma resposta para ela.

Todos demonstram que é possível fazer ferramentas de qualidade sem cobrar das pessoas que mais precisam delas, e que vale a pena apoiá-las.

Agradecemos também à [**Rotterdam Exchange Format Initiative (REFI)**](https://www.qdasoftware.org/about) por desenvolver o padrão aberto [REFI-QDA](https://www.qdasoftware.org/), que permite trocar projetos (`.qdpx`) e livros de códigos (`.qdc`) entre o QualiLab e outras ferramentas de análise qualitativa.

ATLAS.ti, NVivo e MAXQDA são marcas dos seus respectivos donos. O QualiLab não tem vínculo com eles nem é endossado por eles.

<a name="licença"></a>
<details>
<summary><strong>Licença MIT e licenças de terceiros</strong></summary>

MIT License: livre para usar, modificar e distribuir, com ou sem fins comerciais, desde que o aviso de copyright seja mantido.

```
Copyright (c) 2026 Luiz Pimenta Filho
```

### Licenças de terceiros

O QualiLab ser MIT não muda o que as licenças das bibliotecas que ele usa pedem — e as duas
coisas convivem sem conflito. A lista completa, com quem é quem, está em
**[`THIRD-PARTY-NOTICES.md`](docs/THIRD-PARTY-NOTICES.md)**.

O que decide obrigação é uma distinção só: **o que está embutido no `docs/index.html` é
redistribuído pelo QualiLab; o que vem de CDN não é** (ali o QualiLab só aponta uma URL, e quem busca
o arquivo é o navegador do pesquisador). Por isso os avisos dos componentes embutidos — Preact e
preact/hooks (MIT), htm (Apache-2.0) e as três fontes (SIL Open Font License 1.1) — **viajam dentro
do próprio arquivo**, e não apenas num arquivo do repositório: a cópia que a pessoa baixa é o
`index.html` sozinho, e a OFL pede o aviso em *cada cópia*. Os avisos do htm e das fontes são
**invariante do arquivo**, e a checagem roda **neste repositório**, a cada push: o
[`check_index.py`](.github/scripts/check_index.py) recusa um `docs/index.html` de que qualquer um
deles tenha sumido.

</details>
