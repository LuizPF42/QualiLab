# Changelog

Mudanças relevantes para quem **usa** o QualiLab. O histórico completo (incluindo refatorações
e decisões internas) está nos commits e no guia de desenvolvimento, que vive no repositório de desenvolvimento.

A versão aparece na barra de status, no rodapé do app, e na tela de entrada. **Cite esse
número ao relatar um problema**: sem ele não há como saber qual build o seu navegador carregou.

> **Este arquivo é próprio deste repositório desde ago/2026** e descreve só o aplicativo
> publicado aqui. O QualiLab dentro do assistente (extensão do Claude Desktop, plugin) tem
> numeração e changelog próprios, no repositório `QualiLab-plugin` — ele leva as mesmas
> ferramentas de leitura para dentro do seu assistente, e é outro produto.
>
> Ao publicar uma versão: suba o `QUALILAB_VERSION`, acrescente a seção aqui **antes** de
> gerar (o `gen-estavel.sh` recusa publicar uma versão sem seção) e regenere.

## 2.0.0 (01/01/2027)

**Major: interface nova, peças prontas para o texto da pesquisa e o fim da nuvem pública.**

O primeiro número da versão mudou por três motivos. Quase tudo trocou de lugar na tela, e quem já usava o QualiLab vai precisar de alguns minutos para se reencontrar. Uma coisa deixou de existir, a nuvem pública. E a nuvem de cada grupo pede uma atualização, que se faz com um botão. O que o app já fazia continua nele, e os seus projetos abrem como estão.

A lista é longa. Para a maioria das pessoas bastam os quatro primeiros blocos, até **Onde foi parar cada coisa**. Depois vêm as **novidades** e as **correções**, separadas por assunto, para você ir direto ao que usa.

### Em um minuto

- **As telas seguem o caminho da pesquisa.** O menu à esquerda vai de codificar a publicar, nessa ordem, e as opções de cada tela ficam sempre à direita.
- **O resultado sai pronto para o seu texto.** Tabela de participantes, livro de códigos, citações com a referência da fonte, quadro de evidências e um rascunho da seção de métodos, que o Word recebe como tabela editável.
- **Uma folha em branco para montar hipóteses.** No **Quadro de conexões** você põe só os códigos de uma ideia e liga um ao outro com setas.
- **Dá para ver quem fez o quê, e voltar atrás.** A **Trilha de auditoria** ganhou tela própria e mostra cada ação. As suas dez últimas têm o botão **desfazer**.
- **As citações da IA são conferidas.** O app procura, no material que a IA recebeu, os trechos que ela pôs entre aspas, e mostra os que não estão lá. E não há mais modelo padrão: quem escolhe o modelo é você.
- **Na nuvem, a tela responde no clique.** Aplicar, trocar ou remover um código e responder uma categoria não esperam mais o servidor, e o projeto abre no documento sem esperar o texto dos outros.
- **O que você digita tem botão Salvar.** Memos, respostas escritas, nomes e instruções deixam de se salvar sozinhos, e a barra de baixo avisa quando há texto por salvar.
- **Ficou mais difícil perder trabalho.** O mesmo projeto aberto em duas abas, uma queda de rede no meio de uma importação ou a restauração de um espelho podiam custar trabalho sem aviso nenhum.
- **A censura fecha casos que escapavam**, no Relatório, no que vai à IA e no trabalho em equipe.
- **Quem é removido da equipe só volta com um convite novo**, e todo convite tem prazo.
- **O manual foi reescrito**, em português, inglês e espanhol, com as telas desta versão.

### O que você precisa fazer

- **Se você trabalha num arquivo ou no rascunho:** nada. Os seus projetos abrem como estão.
- **Se o seu grupo tem uma nuvem:** quem a criou verá o aviso **Atualizar o servidor** ao entrar. É um botão, e os projetos ficam como estão. Até lá, todos continuam trabalhando, e só espera o que depende do servidor novo: o Quadro de conexões, as ações individuais da Trilha, as regras novas de convite e de código do projeto e as marcas que dizem de onde veio cada resposta. Quem mantém o banco à mão roda o `schema.sql` de novo.
- **Se você usa IA:** olhe o selo **IA** no alto da tela. Amarelo quer dizer que falta a chave ou o modelo. Quem tinha só a chave salva escolhe um modelo, uma vez só; até lá, nada é enviado.
- **Se você codificou na página de um PDF** (a vista **original**) uma palavra ou expressão que se repete naquela página, confira. Até esta versão, o código ia para a primeira vez em que ela aparece, e não para a que você marcou. Isso importa sobretudo para a censura: em **Auto-codificação ▸ Repetir Codificação**, escolha o código de censura, e a lista mostra as ocorrências que ficaram sem ele.
- **Se o seu navegador traduzia o QualiLab sozinho** (um corpus em inglês num Chrome em português, por exemplo), confira os trechos marcados nessa época. O que começa ou termina no meio de uma palavra foi gravado no lugar errado. Comece pelas censuras.
- **Se você ainda tem um projeto na antiga nuvem pública:** o app não a oferece mais. Escreva para [contato@qualilab.app](mailto:contato@qualilab.app).
- **Se você ainda abre o endereço antigo** (`luizpf42.github.io/QualiLab`): passe a usar [qualilab.app](https://qualilab.app). Se houver um rascunho guardado lá, a página antiga o entrega a você como arquivo.

### O que deixa de existir, e o que muda de regra

- **A nuvem pública saiu do app publicado em qualilab.app.** Ela já aparecia como "deprecado" desde a 1.4.82. Sem ela, os dados de cada grupo ficam numa conta do próprio grupo, e não num servidor do QualiLab. Para trabalhar em equipe, use a nuvem do grupo: a criação automática, em **Criar minha nuvem**, continua funcionando. Numa nuvem de grupo, o botão de voltar passa a se chamar **Sair desta nuvem**.
- **Convites antigos, só com o código do projeto,** eram da nuvem pública. A tela de entrada diz isso e sugere pedir um link novo, da nuvem do grupo.
- **O endereço antigo leva ao qualilab.app.** O navegador guarda as coisas por endereço. Por isso, quem ainda tem um rascunho lá encontra uma página que o baixa como `.qualilab`, com os PDFs, para abrir no endereço novo, e os atalhos para as nuvens de grupo já usadas naquele navegador. Nada é apagado.
- **O texto digitado não se salva mais sozinho.** Memos e notas, respostas de texto, número e data, nomes e definições, instruções da IA: cada um tem **Salvar** e **descartar** logo abaixo. `Ctrl+S` salva tudo o que estiver pendente, e Enter salva os campos de uma linha. Antes o app gravava pouco depois da última tecla, mas dizia "salvo automaticamente" sem ter gravado nada, e recarregar a página naquele instante perdia o texto. O que se escolhe com um clique (um código, uma opção, uma caixa, **Concordo**) continua gravado no clique.
- **Nenhum modelo de IA vem escolhido.** O app não tem mais lista fixa de modelos. Ela vem do próprio provedor, com a sua chave, em **configurar chave ▸ Consultar modelos disponíveis e preço**, e o preço vem dessa consulta. Listas fixas envelhecem sem avisar: um modelo sai de linha, e outro responde e cobra no lugar dele.
- **O código do projeto é só da administração, e convite tem prazo.** Os detalhes estão em **Equipe e convites**, nas correções.
- **O QualiLab passa a contar quantos projetos são criados**, e nada além disso. Na tela de entrada, a caixa marcada **Contar a criação deste projeto** desliga a contagem. Com ela marcada, criar um arquivo soma 1 ao total do dia num servidor do QualiLab: não vai nome, nem conteúdo, nem um identificador seu. A criação automática de uma nuvem já passa por um serviço do QualiLab, que conta quantas são criadas; por isso ali não há caixa. Abrir um arquivo, entrar numa nuvem e usar o rascunho não são contados. O ⓘ ao lado de cada frase explica, e a política de privacidade foi atualizada.
- **Os endereços de seção do manual mudaram.** Os antigos (por exemplo `#7-esquema`) deixam de existir; os novos são curtos e iguais nos três idiomas (por exemplo `#esquema`).

### Onde foi parar cada coisa

| Antes | Na 2.0 |
|---|---|
| As telas, em abas no alto | No **menu à esquerda**, agrupadas por etapa: **Codificar**, **Ler e organizar**, **Analisar**, **Publicar** e **Acompanhar**. O menu recolhe para uma coluna de ícones (**recolher o menu**, embaixo); numa janela estreita, ele abre pelo botão ☰ do cabeçalho |
| Projeto, IA, conta, **exportar** e **importar** numa segunda linha | Na **única linha do cabeçalho** |
| **Trocar de projeto** e **Sair**, na nuvem | No **botão da conta**, à direita do cabeçalho |
| Os painéis de cada tela: os filtros da Leitura e dos Gráficos, as opções do Relatório e das telas de IA | Sempre **à direita**, com um botão na barra da tela para abrir e fechar. Dá para arrastar a largura; numa janela estreita, o painel abre por cima do texto |
| **Auto-codificação**, junto das telas de análise | Em **Codificar**, porque é lá que ela aplica códigos e categorias |
| O histórico do projeto, no fim do índice dos Memos | Em **Acompanhar ▸ Trilha de auditoria** |
| As saídas do Relatório: leitor interativo (ATI), relatório padrão e W3C | Em **Publicar ▸ Relatório**, ao lado de **Peças prontas** e **Quadro de evidências**. O menu **exportar ▾** abre direto em cada uma |
| A chave e o modelo de IA, na conta, e a IA do projeto, na janela do projeto | Numa janela só, pelo selo **IA** do cabeçalho |
| A busca do documento aberto | Chama-se **localizar**, na barra do leitor |
| A caixa com a lupa, que só achava telas e ações pelo nome | Pesquisa no texto de **todos os documentos**. Os comandos continuam em `Ctrl+K` e na barra de baixo |

### Novidades

#### Cabeçalho, menu e janelas

- **O projeto no cabeçalho** aparece só pelo nome, entre dois ícones: onde ele está guardado (arquivo, nuvem ou rascunho) e se é de uma pessoa ou de um grupo. As palavras aparecem ao passar o mouse. Toda nuvem agora é azul; a do grupo era roxa para se distinguir da pública, que saiu.
- **Três janelas, cada assunto na sua.** A pílula do projeto abre o que vale para todos: **Geral**, **Equipe**, **Onde ficam os dados**, **Espelhos** e **Limpar ou excluir**, um painel por vez, no lugar de uma página longa com oito seções. O selo **IA** abre a **Inteligência artificial**, com a IA do projeto em cima e a sua chave e o seu modelo embaixo. **Minha conta** fica com o que é seu: nome, senha, idioma e a lista de projetos.
- **Pesquisar e localizar são coisas diferentes.** **Pesquisar**, no cabeçalho, procura em todos os documentos e aparece na Codificação e na Leitura; nos Memos, procura em todos os memos. **Localizar**, na barra do leitor, procura só no documento aberto. `Ctrl+K` abre os comandos e também oferece pesquisar no texto o que você digitou.
- **≈ termos parecidos** fica ao lado da caixa de pesquisa e sugere palavras dos seus próprios documentos com sentido próximo ao que você digitar. Antes, era preciso abrir a busca e ligar um botão para saber que isso existia. A janela explica o que faz antes de baixar o modelo, o que só acontece na primeira vez.
- **Janelas e avisos têm um formato só:** título, índice quando há vários painéis e as ações no rodapé.
- **O tema claro é o padrão.** Quem tinha escolhido o escuro continua no escuro, que agora é cinza neutro. O botão alterna entre os dois. O automático, que seguia o tema do sistema, saiu: quem o usava abre no claro.
- **A tela de entrada** ficou em dois lados: a apresentação do QualiLab à esquerda e as portas à direita. Ela mostra o rascunho deste navegador, com o número de documentos e a hora em que foi salvo, e a pílula **Conheça mais sobre o projeto** abre a página Sobre do site, no seu idioma. No Windows, sugere instalar pela Microsoft Store.
- **Voltar à tela inicial**, na pílula do projeto, sai do rascunho ou do arquivo para abrir outro projeto. O arquivo de que você saiu fica em **Continuar de onde parou**; antes era preciso procurá-lo de novo no disco. Ali mesmo, o nome do projeto muda com Enter.
- **Entrar numa nuvem pela primeira vez** pede só o nome curto dela. A tela trazia uma lista com uma opção só, **Outra nuvem…**, já marcada.
- **Projeto novo, uma pergunta e um botão.** A pergunta sobre a IA tinha **Continuar sem IA** ao lado de **Continuar**, e os dois faziam a mesma coisa. Agora há um botão, que diz a escolha do momento.

#### Salvar, e trabalhar na nuvem sem esperar

- **A tela muda no clique, e a gravação segue por trás.** Medido com uma nuvem que leva 0,15 segundo para responder: aplicar um código demorava 0,16 segundo para aparecer, e remover um código ou responder uma categoria, um terço de segundo. Agora aparecem em cerca de um centésimo de segundo, e **Concordo** e **Discordo** também. Se o servidor recusar, a tela volta ao que era e diz o motivo. Se a rede cair, a alteração espera e vai depois, como antes; só trocar o código de um trecho não espera: sem rede, volta ao que era e avisa.
- **Abrir um projeto da nuvem leva um terço do tempo.** O documento da tela chega primeiro, já com os grifos, e os outros vêm depois. Medido numa nuvem de verdade, com 200 documentos: de 2,4 segundos para menos de um. Enquanto o resto não chega, as telas que leem o projeto inteiro dizem **Carregando o projeto**, e nada é exportado nem enviado à IA.
- **No Esquema também.** Mudar um código de lugar, promovê-lo ou agrupar vários levava de um terço de segundo a mais de um segundo, mais quanto mais códigos fossem, e o projeto inteiro era lido de novo a cada vez. Agora aparece no clique.
- **Mesclar códigos, consolidar tudo e aplicar o que a IA sugeriu deixaram de ir um trecho por vez.** Numa nuvem de verdade, num projeto de 8 mil trechos, mesclar dois códigos de 160 trechos levava 39 segundos, e agora menos de 2, fora o espelho automático. **Consolidar tudo**, na Reconciliação, manda os trechos juntos. Um cartão no canto diz o que está acontecendo: excluir um documento ou um código num projeto grande, por exemplo, passava segundos sem sinal nenhum, enquanto o espelho de antes era feito.
- **Importar e espelhar levam menos da metade do tempo**: importar o corpus de exemplo caiu de 7,8 para 2,9 segundos. Com o servidor atualizado, os espelhos da nuvem são montados e guardados direto no servidor (sem baixar todas as tabelas para o navegador nem enviar de volta ao armazenamento), e o espelho automático também passa a disparar antes de qualquer importação em projetos com conteúdo. E uma linha com problema no meio de uma importação grande não faz mais o lote inteiro ser reenviado linha por linha.
- **Enviar vários arquivos** manda quatro por vez, e o cartão conta quantos já foram.
- **Trocar de documento já traz os grifos certos.** Por um instante, os do documento anterior apareciam sobre o texto do novo. Voltar a um documento já aberto é imediato, e o app lê os vizinhos da lista antes de você pedir.
- **O que um colega codifica aparece em cerca de um quarto de segundo**; antes, um segundo e meio. O que ele remove também chega na hora, quando os dois usam esta versão; antes, podia levar cinco minutos em algumas telas.
- **Leitura, Reconciliação e Gráficos** deixam de reler o projeto inteiro a cada clique, e a primeira vez que você abre uma delas leva metade do tempo: numa nuvem de verdade, com 200 documentos e 8 mil trechos, de 5,2 para 2,6 segundos. A leitura começa quando o mouse para sobre o nome da tela no menu, então muitas vezes ela já abre pronta. Aberta por um link ou com F5, a tela pede os trechos enquanto os textos ainda estão chegando, e não mais depois deles.
- **Cada campo digitado diz em que pé está:** não salvo, salvando, na fila de envio, salvo ou o motivo de não ter sido salvo. **Salvo** só aparece quando o texto está mesmo gravado, no arquivo ou no servidor. Trocar de documento, de código ou de tela não perde o texto: ele espera onde você o deixou.
- **A barra de baixo** mostra quantos textos faltam salvar, diz quais são e salva ou descarta dali mesmo. Fechar a página, trocar de projeto, sair da conta e restaurar um espelho perguntam antes. Sair da conta também pergunta se ainda há algo sendo salvo na nuvem.
- **Se o que está gravado mudou enquanto você escrevia**, a tela avisa e pergunta antes de pôr o seu texto no lugar.
- **O texto de um documento em edição** segue a mesma regra: dá para abrir outro documento e voltar.
- **Sem botão, de propósito:** o nome de um código ou de um quadro que você acabou de criar, digitado no próprio lugar. Enter confirma, Esc desiste.

#### Codificar

- **O texto fica numa folha sobre a mesa**, e o painel de códigos tem quatro partes, de cima para baixo:
  - o filtro, por nome ou caminho, sem diferença de acento ou maiúscula. Se o código não existe, ele o cria e já o aplica ao trecho selecionado;
  - os códigos recentes, numerados de 1 a 5;
  - a árvore de códigos;
  - o verbete do código escolhido, recolhido.
- **O menu de aplicar código** mostra no topo o trecho e as codificações que ele já tem, e **+ Criar novo código** fica sempre embaixo.
- **Um subcódigo em dois gestos.** **＋ subcódigo** abre o código de origem na árvore com o nome novo já em edição: é digitar e apertar Enter. Se o código de origem já tem trechos, o Esquema agora pergunta para onde eles vão, como a Codificação já fazia; antes ele ficava com subcódigos e trechos ao mesmo tempo.
- **As categorias mostram o que falta.** A definição vem recolhida e abre pelo nome; a resposta, a autoria e o gabarito ficam sempre à vista. Categoria que você ainda não respondeu diz **sem resposta**, mesmo quando há gabarito.
- **Documento anterior e seguinte:** em janela larga, os botões **‹ ›** passam de um ao outro, sem sair do lugar quando o nome do documento muda de tamanho.
- **A Auto-codificação** abre numa página com as cinco ferramentas, e **Repetir Codificação** ganhou **Texto livre**: palavras, expressões ou uma expressão regular, para codificar em lote, sempre com a sua revisão antes de gravar.
- **Cores de família:** o botão "preto" virou **cinza**, que é como o trecho já aparecia no texto; o preto fica só para a censura. "Automática" virou **inédita**: escolhe uma cor longe das que as outras famílias usam, e um código de topo novo já nasce assim.
- **Clicar de novo no código selecionado** tira a seleção, na Codificação e no Esquema.
- **Enviar arquivos** ficou mais direto: dá para arrastá-los para qualquer tela. Imagem, planilha, arquivo vazio e arquivo que já está no projeto não viram mais documento, e um aviso diz o nome de cada um.
- **Enviar vários arquivos** abre o primeiro, e os outros entram na lista. Cada um passava pela tela ao chegar, e ela parava no último.
- **O menu importar começa pelos documentos** (`.txt`, `.md`, `.docx`, `.pdf`), em qualquer tela. Ele só trazia planilhas e projetos, e quem procurava ali um Word ou um PDF não achava.
- **O primeiro código do projeto:** marque um trecho, clique em **aplicar código**, escreva o nome e tecle Enter. O menu dizia "Nenhum código criado ainda", e o painel mandava clicar num código que não existia.
- **A primeira categoria:** o que a cria já está à vista na aba **Categorias**. Ao acrescentar valores, o campo e o botão **＋** não saem do lugar; antes desciam a cada valor, e o ✕ do primeiro ia parar embaixo do mouse. Categoria sem valores diz isso. Também dá para **renomear uma opção** (✎ ou duplo clique no valor) levando junto todas as respostas já preenchidas com ela (incluindo caixas de seleção e a marca de origem da IA; na nuvem, exige o servidor atualizado).
- **As tabelas de um Word** aparecem em colunas no leitor. As células se desencontravam de uma linha para a outra. No Relatório Interativo elas vinham coladas; agora também ficam em colunas, e as listas, com o recuo.
- **PDF original:** miniaturas das páginas, o **Sumário** do próprio PDF, o filtro **Codificadas**, ir direto a uma página, a barra deslizante e as teclas de página. A página aparece nítida em telas com ampliação (125% ou mais, no Windows), onde saía borrada, e acompanha a largura quando você abre as miniaturas ou o painel da direita. **Codificar por área** é arrastar sobre a página, e a área é lida com três vezes a resolução de antes. O OCR de uma área abre para revisão mesmo quando volta vazio, para você transcrever um manuscrito ou uma figura.

- **Codificar na página do PDF ficou igual a codificar no texto.**
  - O código vai para as palavras que você marcou. Quando elas se repetiam na página, ele ia para a primeira vez em que aparecem.
  - O grifo cobre só essas palavras. Na maioria dos PDFs ele cobria a linha inteira, e clicar em qualquer ponto da linha abria a nota.
  - A seleção para onde o mouse está. Passar pela margem ou pelo espaço entre dois parágrafos jogava a seleção para o começo ou o fim da página, e atravessar duas colunas não funcionava.
  - Os códigos recentes aparecem junto do trecho, e a página não desce mais a cada seleção.
  - Depois do OCR, dá para selecionar as palavras **sobre a imagem** de uma página escaneada, sem desenhar uma área.
  - **localizar** mostra os achados na página e vai de um a outro. O filtro de código e o **Ver:** valem nela também.
  - Cabeçalho, rodapé e número de página não estão no texto. Marcados, o app agora diz isso, em vez de codificar as mesmas palavras em outro lugar.
  - Corrigir uma palavra no texto não tira mais da página a linha corrigida, nem os grifos dela.
- **Quem lê pelo PDF continua no PDF.** Os botões **‹ ›** e a lista de documentos voltavam sempre ao texto; agora o documento seguinte abre na mesma vista do que está na tela. E abrir um trecho pela Leitura, pela Reconciliação ou pela IA, com o original aberto, leva ao trecho no texto; a tela ficava parada na página.
- **Ler um PDF sem parar.** `PageDown`, a barra de espaço e a roda do mouse descem pela página e, no fim, passam à seguinte; `PageDown` pulava o que estava abaixo da tela. A barra das páginas não fica mais em cima do texto. O **Sumário** de um PDF com muitos capítulos era ilegível, e agora leva à altura do título na página. Mudar o zoom mantém no lugar o que você estava lendo.
- **Os códigos que você usou por último** num documento voltam a aparecer junto do trecho, com os números 1 a 5, depois de fechar e abrir a página. A lista voltava vazia.
- **Soltar o mouse fora da folha** também vale. O texto ficava azul, e o app não percebia a seleção.
- **Num trecho com muitos códigos**, o menu do botão direito mostra todos. Ele se espremia em uma linha e meia, com a janela vazia embaixo.
- **Um clique no texto** solta o trecho escolhido, e o menu do botão direito abre junto do mouse. Os códigos recentes que acompanham o trecho não sobem mais por cima do cabeçalho quando a página rola.

#### Ler, reconciliar e organizar

- **A Leitura abre em pastas:** **Todos**, **Sem categoria** e uma pasta por categoria, com os valores e quantos documentos há em cada um. O documento abre ao clicar no cartão. Em **Trechos**, os códigos aparecem como caixas, e as famílias, como pastas. As pastas tomaram o lugar da lista de documentos e da árvore de códigos que ficavam à direita: em Trechos, o painel é só **Filtrar por categorias**, e o `Ctrl+K` acha um documento ou um código pelo nome.
- **Na Leitura, cada código tem o nome ao lado do texto.** Antes era preciso clicar no grifo para saber qual era, e os subcódigos de uma família têm cores parecidas. Agora a margem traz um colchete na cor do código e o nome dele, na altura do trecho. Clicar no nome, ou no grifo, abre a nota analítica ali mesmo, com quem marcou, e um ícone avisa quais códigos têm nota. **Pastas** e **Codificar** ficam sobre a folha, sempre à vista, e as setas **‹ ›** passam de um documento ao próximo.
- **Dá para anotar um trecho sem sair da lista, em Leitura ▸ Trechos.** Cada cartão tem o botão **anotar**, que abre a nota analítica do trecho; antes era preciso ir à Codificação. Onde já há nota, um ícone a abre ao lado, com o código, quem marcou e quem escreveu.
- **Co-ocorrência com, em Leitura ▸ Trechos, abre o mesmo menu de aplicar código,** com a busca, as cores e a árvore. Eram caminhos inteiros em texto simples. Dá para escolher também uma família inteira.
- **A Reconciliação abre pelo tipo de decisão:** **Divergem**, **Todos concordam**, **Só uma pessoa marcou** e **No gabarito**. Também há pastas por documento e por código. Cada cartão diz quem leu o documento e não marcou o trecho ("1 de 3") e quem marcou outro código no mesmo lugar. Consolidar em lote fica só na pasta **Todos concordam**, onde não há o que decidir. O que você acabou de decidir continua na pasta até você sair dela, com **remover do gabarito** ao lado. Nas Categorias, uma tabela vem ordenada pela divergência.
- **Reconciliar categorias, num clique.** Para levar uma resposta ao gabarito era preciso escolhê-la de novo na lista, documento por documento, e redigitá-la, se fosse texto. Agora há **consolidar** ao lado de cada resposta, e **consolidar onde todos concordam** leva de uma vez as que duas pessoas ou mais deram iguais, numa categoria ou no projeto inteiro.
- **Reconciliar com o trabalho pela metade.** Na pasta de uma categoria, os documentos que ninguém respondeu ainda vêm por último e não contam mais como pendentes. Com 30 de 80 respondidos, a tela dizia "80 pendentes", abria num documento vazio, e **próximo pendente** passava por todos eles. E a entrada, num projeto grande, mostra primeiro os 60 documentos que mais pedem decisão, com um campo para achar qualquer outro pelo nome; ao voltar de uma pasta, ela está onde você a deixou.
- **O Esquema tem um cabeçalho só** (**Códigos** e **Categorias**, **Árvore** e **Mapa**), expande e recolhe a árvore inteira, e fixa a barra de ações em lote no pé da lista quando dois ou mais códigos estão marcados. As categorias aparecem em grade. No Mapa, **Espaço** + arrastar move a tela, e os códigos de censura ficam em alto contraste. O painel **Detalhes** ficou mais baixo, com o texto na largura toda.
- **O memo é uma folha de escrita.**

- **Organizar, no Mapa do Esquema,** perguntava, ouvia sim e não movia nada: só funcionava na primeira vez. Agora ele arruma sempre, uma família em cada círculo, na ordem da árvore e sem nada em cima de nada. E **ajustar** não deixa mais códigos embaixo da dica nem da barra do Mapa.
- **De longe, o Mapa mostra o nome das famílias num tamanho que se lê.** Um esquema grande abre a um quarto do tamanho, e nele cem nomes viravam cem riscos. Chegando perto, voltam os nomes de todos.
- **No Mapa, um subcódigo novo nasce ao lado da família dele.** Num mapa já arrumado, ele aparecia do outro lado, com uma linha atravessando tudo.

#### Gráficos e o Quadro de conexões

Uma conexão liga dois códigos ou categorias com uma relação que tem nome, como "é causa de" ou "contradiz", e pode levar um comentário e um trecho como evidência. A aba **Conexões** dos Gráficos é o lugar de montá-las e de vê-las.

- **O Quadro** é a primeira vista: uma folha em branco. Arraste da lista à direita só os códigos e as categorias de uma hipótese, puxe um dos pontos da borda de uma caixa até a outra (ou `Alt` + arrastar) e diga como as duas se relacionam, com seta ou sem. Se o projeto já tem conexões, um botão traz de uma vez os códigos ligados por elas.
- **As setas são as conexões do projeto**, e não um desenho à parte. A que você cria no Quadro aparece no Esquema, na Rede, na Matriz e na Tabela, e o contrário também vale. Tirar uma caixa do quadro não exclui o código. Excluir a conexão, pelo cartão da seta ou com `Delete`, vale para o projeto inteiro, e o app pergunta antes. Um duplo clique na seta abre a edição.
- **Um projeto pode ter vários quadros**, um por hipótese, cada um com nome e arranjo próprios. **organizar** aproxima o que está ligado, e **desfazer** volta ao arranjo anterior. O cartão de uma caixa mostra os vizinhos que ficaram fora do quadro, e um clique traz cada um.
- **SVG** e **PNG** baixam o quadro inteiro, inclusive o que está fora da tela. Os quadros viajam no `.qualilab`, entram nos espelhos e saem no `QDPX` como diagramas do padrão. Os diagramas de um `QDPX` ainda não são lidos de volta, e o resumo da importação diz quantos eram.
- **Rede, Matriz e Tabela** mostram todas as conexões, com filtro por relação e por evidência e saída em CSV:
  - a **Rede** com mais de 24 conexões abre na **vizinhança** do código com mais conexões: à esquerda o que leva a ele, à direita aonde ele leva. Uma barra troca o centro, alterna entre **1 passo** e **2 passos** e oferece **ver a rede inteira**. A figura exportada diz que é uma vizinhança, e de quem;
  - a **Matriz** serve a redes de até 15 nós, com o nome de cada código no alto da coluna. Acima disso os nomes não se leem, e o botão explica o limite e leva à Tabela.
- **A seta de uma relação é uma escolha sua**, entre **com seta**, **sem seta** e **seta nos dois lados**. Ela é da relação, e não de uma conexão só: trocá-la muda todas as que usam aquela relação, e a janela diz quantas são antes de salvar. **Gerenciar relações…** faz a mesma troca e também renomeia. Num projeto coletivo, só a administração troca a seta de uma relação que já existe.
- **Uma conexão pode ser editada:** o lápis ao lado dela, no Esquema, troca a relação, os lados, o comentário e a evidência. Antes era preciso excluir e criar de novo.
- **Quem pode o quê:** num projeto coletivo, quem pode editar códigos arruma os quadros e liga as caixas. Renomear ou excluir um quadro, e editar ou excluir uma conexão, cabe a quem os criou ou à administração. Código de censura não entra no quadro.
- **Os outros gráficos** viraram figuras numeradas, com a base no alto e a fonte embaixo. A tela reabre no gráfico em que você estava (antes voltava sempre à Frequência), e o botão Voltar do navegador passa de um gráfico ao anterior.

#### Publicar

- Projetos individuais incluem também os trechos anteriores à mudança de tipo. O CSV de atributos conta os trechos e deixa em branco as respostas em disputa sem gabarito. O aviso informa quantas células ficaram assim.
- A cópia do relatório leva as declarações da página. As datas e opções aparecem como na tela, e famílias saem da lista de códigos não utilizados. As exportações de transparência esperam as leituras do projeto e das páginas dos PDFs.
- O quadro de evidências, o relatório interativo e as anotações W3C recuperam as notas das pessoas que marcaram o trecho consolidado, respeitando a censura. O leitor interativo conserva as quebras de linha e a cor do grifo sobreposto. A janela do QDPX indica quantas notas a escolha deixa de fora e há aviso se faltarem PDFs. Caracteres de controle antigos deixam de invalidar os arquivos QDPX e QDC.

- **Peças prontas** reúne a tabela de participantes, o livro de códigos com as definições, as citações com a referência da fonte, a frequência dos códigos, um atalho para os Gráficos e um rascunho do texto de métodos. **Copiar para o Word** cola cada uma como tabela editável, com legenda, cabeçalho que se repete quando a tabela muda de página e linhas que não se partem. As tabelas também saem em CSV, e **Tela cheia** mostra a peça no tamanho em que ela sai.
- **Quadro de evidências:** escolha um código, marque os trechos e copie. O título e as marcas de cada código continuam lá se você trocar de tela ou recarregar a página. A coluna Papel só aparece quando você marca um trecho como contrário ao argumento, e a nota do quadro diz quantos trechos foram citados de quantos existem.
- **Direto da Leitura:** o botão direito num grifo oferece **Copiar como citação**, com a censura aplicada e a referência da fonte, e **Usar num quadro**. Com texto selecionado, o botão direito continua sendo o menu do navegador, exceto no projeto coletivo, onde o mesmo menu traz Concordo e Discordo.
- **O Relatório avisa quando uma citação envelheceu.** Se o OCR roda depois de codificar, ou o arquivo veio de outra ferramenta, a citação pode guardar um texto que não está mais naquela posição do documento. O aviso, no alto do Relatório, lista essas citações e abre cada uma na Leitura, para você codificar de novo. O que cada saída leva não mudou: as peças prontas, o relatório padrão e **Copiar como citação** publicam o texto guardado; o leitor interativo e o W3C, o texto de hoje; a planilha de trechos (CSV) e o JSON levam o texto guardado ao lado da posição; e o `QDPX` leva a posição, sobre a qual a outra ferramenta mostra o texto de hoje, inclusive nas marcas de censura. Nas três exportações, o app diz quantos trechos estão assim.
- **Singular e plural certos no que vai para o seu texto:** "Foi codificado 1 trecho", e não "Foram codificados 1 trecho(s)". Vale para o texto de métodos, as notas das tabelas e as declarações do Relatório.

#### Trilha de auditoria e desfazer

- **Cada ação individual aparece:** criar ou renomear código e categoria, aplicar e remover código, responder categoria, escrever nota. As grandes operações, como importar, mesclar e limpar, continuam lá.
- **As suas dez últimas ações têm o botão desfazer**, que continua disponível depois de recarregar a página. O que outra pessoa já alterou não volta por cima: a tela diz por quê.
- **Aceitar no gabarito**, nas Categorias da Reconciliação, também passa a aparecer.
- **No alto, barras mostram quando houve trabalho**, e clicar numa delas mostra só aquele período. No centro, uma linha do tempo por dia; operações iguais seguidas viram uma linha que se abre. À direita, filtros por tipo, pessoa, documento e código.
- **Trocar o código de um trecho** entra na trilha ("Trocou o código X por Y") e também tem volta. Antes, `Ctrl+Z` logo depois da troca apagava a codificação inteira, e a trilha dizia que o trecho tinha sido codificado desde o começo com o código novo.
- **Remover um trecho tem volta em toda parte:** o × dos cartões da Leitura e dos Gráficos e o do menu do botão direito mostram **desfazer**, como a tecla Delete já fazia. O trecho volta com o autor, a origem e a data que tinha.

#### Inteligência artificial

- **Repetir Codificação** encontra também as ocorrências depois das primeiras 200 de um documento. Quando a rodada enche, aplicar e repetir alcança as seguintes.
- **A revisão continua depois de aplicar parte das sugestões.** Ao organizar códigos, dá para tentar de novo só o que falhou. Salvar a mesma conversa duas vezes seguidas gera uma cópia só. O registro da análise diz quanto material chegou a ser enviado.
- **A avaliação às cegas explica as falhas e interrompe o lote em caso de recusa do provedor.** Só respostas válidas entram na comparação. Escolher as mesmas opções em outra ordem conta como concordância. Resposta vazia avisa e uma resposta cortada traz o aviso até no memo. O QualiLab recusa ações incompletas.

- **O estado da IA fica num lugar só, o selo do cabeçalho:** amarelo enquanto faltar chave ou modelo, com **configurar chave** ao lado, e verde depois, com o modelo em uso. As telas de IA deixam de repetir esse aviso.
- **O que vai para a IA está sempre à vista.** O material, o prompt e o envio ficam no painel à direita. Uma linha conta documentos, trechos, códigos e censura, e **Configurar Prompt** mostra os tokens e abre o prompt inteiro, numa janela com índice.
- **Os pedidos à IA seguem a língua da interface.** Com o QualiLab em inglês ou espanhol, as instruções iam em português, e a resposta também vinha em português. Agora elas têm uma versão em cada língua, e as citações ficam na língua do material. Em português, o texto das telas de análise e de auto-codificação é o mesmo de antes. A comparação de qualidade entre as línguas ainda não foi feita: se você usa em inglês ou espanhol, confira as sugestões com mais cuidado.
- **Explorar com IA abre com as instruções que a IA recebe**, palavra por palavra, e com as ferramentas como ela as lê. Elas ganharam uma primeira frase nova, que pede tom neutro e profissional.
- **Explorar com IA** mostra cada consulta como um cartão, com as fontes que ela leu, e um resumo diz o uso de tokens e o custo. **Salvar Conversa (Memos)** guarda as perguntas, as respostas, as consultas de cada resposta e a conferência das citações. A conversa entra na declaração de uso de IA do Relatório. A tela deixa de se chamar experimental.
- **Usar no meu assistente** prepara uma cópia do projeto para analisar no Claude, no Codex ou no Antigravity (Gemini) pelo plugin do QualiLab. O texto censurado vai como `█`, títulos e autores viram códigos (D1, P1…), e categorias, notas, PDFs e histórico ficam de fora. Sugestões de codificação feitas lá voltam para você aceitar ou descartar uma a uma.
- **Sair da tela não joga fora o trabalho com a IA.** A conversa, as sugestões em revisão, o material marcado e a definição em rascunho de cada categoria continuam lá quando você volta, e a resposta que estava a caminho chega mesmo com outra tela aberta. Toda espera tem **Cancelar**, e a pergunta que ficou sem resposta volta ao campo em que foi escrita. Fechar a página, trocar de projeto ou sair da conta avisa quando há algo sem salvar ou sem aplicar.
- **A pergunta que você faz aparece na hora**, com o aviso de que a resposta está vindo, e a resposta é lida do começo. Em **Analisar com IA** e na **Auto-codificação**, o campo esvaziava e nada mais mudava na tela, porque a resposta nascia embaixo do que estava à vista; em **Explorar com IA**, a tela ia para a última linha dela.
- **Da sugestão ao texto, e de volta.** Em **Repetir Codificação**, **Sugerir Codificação** e **Sugerir Categorização**, cada item tem **ver no documento**, e a revisão espera por você. Se você corrigir o texto nesse meio tempo, a sugestão acompanha. Se codificar o trecho ou responder a categoria à mão, ela diz isso e não passa por cima.
- **Uma resposta de categoria que veio da IA diz isso, e quem a aceitou.** O que você aplica em **Sugerir Categorização** aparece como **IA, aceita por** e o seu nome, até alguém mudar a resposta à mão. A marca vai nos espelhos e no `.qualilab`. As respostas aceitas antes desta versão continuam sem ela.
- **A declaração de uso de IA do Relatório** passa a contar também as codificações e as respostas de categoria aprovadas a partir de sugestão da IA.
- **As configurações de IA do projeto** (instruções, postura e prompts salvos) entram nas análises de toda a equipe. Quem não pode usar a IA também não as altera.

**A conferência das citações.** Um modelo de linguagem pode reescrever, traduzir ou inventar um trecho e pô-lo entre aspas. O app agora procura cada citação no material que a IA recebeu, com a censura aplicada:

- **Em Analisar com IA e Explorar com IA**, a tela diz, embaixo de cada resposta, quantos trechos entre aspas (com 5 palavras ou mais) aparecem palavra por palavra no material, e lista os que não aparecem. Na Explorar, a IA também é orientada a conferir as citações antes de responder.
- **O documento também é conferido.** Quando a resposta atribui a citação a um documento, o app verifica se ela está nele e, se não estiver, diz onde aparece. Isso vale quando a resposta chama o documento por apelido ("o segundo documento", "a entrevista com a juíza") ou o nomeia na frase anterior ou no título, e o aviso diz como o app leu.
- **Na Auto-codificação**, as citações da justificativa e do resumo passam pela mesma conferência. Cartão sem problema não ganha linha.
- **Na memória sugerida pela IA**, a conferência aparece antes de você aprovar, porque uma memória aprovada entra nas análises seguintes. Ela é refeita se você editar o texto.
- **Em Sugerir Codificação**, uma sugestão só vira grifo quando o começo e o fim do que a IA citou estão no documento. Antes o fim podia ser estimado pelo tamanho da frase, e o grifo terminava num ponto que ninguém citou. Nas localizações aproximadas, a tela mostra o que a IA escreveu ao lado do texto real. Um trecho que a IA não recebeu não vira grifo, e um que atravessa um "[trecho censurado]" é aceito, com a parte censurada mascarada na revisão.
- **Em Definir Categoria**, o trecho que a IA diz ter copiado do documento só segue adiante se estiver de fato no texto enviado. O que não está aparece num cartão próprio, com o que ela devolveu, e o caso segue só com a sua resposta.
- **Nas conversas salvas**, o resultado fica guardado junto do texto. As antigas, que não o têm, são conferidas em Memos contra o texto atual do projeto, e a tela diz isso. O Relatório soma tudo: quantas citações apareceram no material, e quantas não apareceram ou estavam no documento errado.

#### A nuvem do grupo

- **Criar a nuvem ficou mais simples.** O guia de quem nunca usou o Supabase, o serviço em que ela é criada, passou de cinco passos para três, com as ações numeradas e a imagem de cada tela ao lado. Ele avisa para usar um e-mail de verdade: o Supabase bloqueia contas feitas com e-mail temporário.
- **A região sugerida é a mais próxima de você**, pelo fuso horário do computador, sem consultar serviço nenhum. São cinco opções no lugar de três. A região é onde os dados ficam guardados, e não pode ser trocada depois; por isso a última tela diz em qual a nuvem foi criada, com um aviso se não for a que você pediu.
- **Nuvem pausada por falta de uso.** No plano grátis, o Supabase pausa a nuvem que passa cerca de uma semana quase sem uso. O QualiLab ficava 27 segundos em "Carregando" e voltava à tela inicial sem dizer nada. Agora ele diz que a nuvem parece pausada, que os dados continuam guardados e quem pode resolver, e quem a criou a reativa ali mesmo, em **Reativar a nuvem**.
- **Esqueci minha senha** avisa quando o código pode não chegar. Uma nuvem sem serviço de e-mail próprio só consegue escrever para quem é da conta do Supabase que a criou, e os demais ficavam esperando um código que nunca vinha. A tela diz a quem pedir uma senha provisória, e o manual ensina a defini-la (**Quando alguém esquece a senha**).

#### Manual, nome e logo

- **O manual foi reescrito em duas partes.** **Apresentar a ferramenta** segue as telas na ordem em que você as usa. **Aproveitando potenciais do QualiLab** trata de desenho do estudo, livro de códigos, interpretação, rigor em equipe, anonimização, uso crítico de IA e transparência. Ele abre com um guia de cinco minutos, e as capturas são desta versão, sobre um estudo fictício de três codificadoras.
- **O manual começa pelo que você quer fazer.** Uma tabela no início leva direto ao passo a passo de cada tarefa, e outra diz como se chama aqui o que você conhece do NVivo, do ATLAS.ti e do MAXQDA. Há instruções novas para juntar, mover e dividir códigos, codificar todas as ocorrências de uma palavra, ler o que um grupo disse sobre um tema, trazer respostas de formulário e atributos por planilha, trazer um projeto de outro programa, escolher a saída certa para o texto e trabalhar em equipe sem nuvem, com o que isso não permite. As figuras são as telas de agora. E um link para uma seção para nela: a página parava alguns capítulos antes.
- **A busca do manual** procura no texto de cada seção, e não só nos títulos. As fontes vêm embutidas na página, e abri-lo não faz mais nenhuma requisição fora do site.
- **QualiLab QDA** passa a ser o nome nos lugares em que alguém encontra o programa pela primeira vez: a busca, o cartão de link, o aplicativo instalado e a citação. É o nome que ele já tinha na Microsoft Store. "QualiLab" continua sendo a forma curta. O endereço, os arquivos `.qualilab` e o DOI não mudam.
- **O logo é novo**, com "qda" ao lado do Q. Na aba do navegador e nos tamanhos pequenos continua o Q sozinho.
- **O corpus de exemplo é novo**, com mais categorias e conexões entre códigos.

### Correções

As versões anteriores tinham estes defeitos. Onde vale a pena rever um trabalho já feito, está dito.

#### Trabalho em equipe e pequenos gestos

- **O que a administração muda na equipe chega na hora a quem está com o projeto aberto.** Papel, regras de acesso, codificação cega, distribuição, IA, nome e tipo do projeto valiam para as outras pessoas só depois de recarregar a página. Agora a janela delas se ajusta em instantes e diz o que mudou.
- **Quem sai da equipe não vê mais o texto sem as censuras.** Com o projeto aberto na hora da remoção, a janela lia "lista vazia" do servidor, tirava os grifos, inclusive os de censura, e depois dizia que os documentos tinham sido excluídos. Agora ela diz que você não tem mais acesso e deixa copiar o que você digitou e não salvou. Quem recarrega a página também lê o motivo.
- **O seu nome é o da sua conta.** Num navegador usado por duas contas, recarregar a página trocava, na lista da equipe, o nome de uma pelo da outra. A assinatura das codificações não era afetada.
- **Documento que deixou de ser atribuído a você** não aparece mais como "excluído por outra pessoa".
- **Dividir um código guarda o que você marcou.** Os nomes e as marcas ficam lá depois de uma olhada em outra tela, e "voltar" e "Cancelar" perguntam antes de descartar.
- **Mesclar conserva o código escolhido para ficar** depois de ir ler os trechos.
- **Reconciliação ▸ Categorias:** a pasta de um documento mostra e grava as respostas daquele documento, mesmo se você abriu outro em outra tela no meio.
- **Nuvem de palavras:** ignorar várias palavras seguidas ignora todas.
- **Pesquisar em todos os documentos:** Enter logo depois de digitar abre o que foi digitado, e não o resultado da pesquisa anterior. Com "termos parecidos", o clique leva à ocorrência clicada.
- **Consolidar milhares de respostas** não trava mais a página por segundos.
- **Arrastar um código ou uma categoria para baixo** deixa o item onde a linha azul aparece. E, pelo teclado, Espaço marca a caixa da árvore e Enter aciona o botão em foco.

#### Trabalho que podia se perder

- **Importar a planilha outra vez** distingue linhas de mesmo texto quando há resposta em coluna nova ou um memo diferente. Se uma resposta não puder ser lida, o aviso continua visível mesmo que o texto já esteja no projeto.

- **Editar sozinho** no rascunho ou no arquivo deixou de acusar uma correção de outra pessoa. Se você abrir outro projeto enquanto um espelho restaura o tipo anterior do primeiro, o segundo continua aberto.

- **O rascunho em duas abas:** o que se salvava numa apagava o que a outra tinha feito. Agora uma acompanha a outra; se as duas mudarem no mesmo instante, a segunda avisa que a última alteração não foi salva.
- **O arquivo `.qualilab` em duas abas ou em dois computadores**, inclusive numa pasta do Google Drive ou do OneDrive: acontecia o mesmo. Agora o app confere o arquivo antes de gravar. Se ele mudou por fora, nada é sobrescrito, a tela passa a mostrar a versão nova e avisa que a sua última alteração precisa ser refeita.
- **Remover uma opção de uma categoria** (o ✕ ao lado dela, no Esquema) valia no primeiro clique, sem dizer que havia documentos com aquela resposta. Neles, o campo passava a mostrar "(sem valor)", e quem o preenchia de novo escrevia por cima. E, com o projeto recém-aberto, tirar duas opções em seguida trazia a primeira de volta. Agora o app diz quantos documentos a têm e pergunta; a resposta continua guardada e aparece como **fora da lista**, até alguém trocá-la. Vale também para **mudar o tipo** da categoria: a resposta sumia da tela, e em **Data** o campo dizia "Não informada" por cima dela.
- **O navegador traduzia os documentos.** No Chrome que traduz páginas sozinho, o texto do documento também era traduzido na tela, e o trecho marcado era gravado em outro lugar do texto original, começando ou terminando no meio de uma palavra. Valia para a censura também. Agora o app pede para não ser traduzido (a interface tem português, inglês e espanhol) e, se uma extensão o traduzir assim mesmo, não aceita a marcação e diz por quê. Se você trabalhou com a página traduzida, vale rever: trecho cortado no meio de uma palavra é o sinal.
- **Dois projetos abertos em duas janelas:** recarregar a página (F5) numa delas abria o projeto da outra, e era fácil seguir codificando no projeto errado. Agora cada janela volta ao que ela mesma tinha aberto, seja um projeto da nuvem, um arquivo ou o rascunho, que antes voltava para a tela inicial.
- **Converter um projeto coletivo em individual** apagava todas as respostas de categoria que ninguém tinha consolidado. Quem trabalhava sozinho num projeto criado como coletivo perdia todas, sem volta. Agora as respostas sem divergência vão para o gabarito, e o app guarda antes um espelho, que devolve também o tipo do projeto quando restaurado. No rascunho e no arquivo as respostas não eram apagadas, mas sumiam da tela.
- **O rascunho esquecia o nome e o tipo do projeto** ao recarregar a página. E, salvo como arquivo, um projeto de uma pessoa virava coletivo, com os trechos dela como se fossem de outra. Agora o nome e o tipo ficam, e o que é seu continua seu no arquivo.
- **A mesma conta em duas abas, sem internet:** fechar uma delas antes de a rede voltar perdia o que só ela tinha para enviar. Agora a aba que continua aberta envia por ela, ou a próxima que você abrir.
- **Fechar uma janela com algo digitado jogava tudo fora:** o nome do projeto, o seu nome, a chave e o modelo da IA, o comentário de uma conexão, as colunas de uma planilha. Agora o app pergunta. O caso mais comum era colar a chave da IA, ver a lista de modelos e clicar em **Fechar**, achando que estava salvo.
- **O aviso de alterações que a nuvem recusou** oferecia baixar um `.qualilab`, que não as contém. Agora ele copia o texto delas.
- **Sem internet, as telas de IA** diziam "aplicado" e "Salvo ✓" do que ainda não tinha saído do seu navegador. Agora dizem que está guardado ali, à espera da conexão.
- **Arquivo com PDFs, sem internet:** na primeira visita, ou com o navegador recém-limpo, o arquivo não abria nem se salvava, e a tela dizia que ele estava corrompido. O QualiLab dependia de uma biblioteca baixada da rede; agora faz isso sozinho. Se um dia faltar mesmo a biblioteca, a frase diz que o arquivo não tem problema.
- **PDF em rede que barra um dos servidores de bibliotecas.** O leitor de PDF vinha de um endereço só. Se ele recusasse a sua rede, o que pode acontecer numa universidade em que todos saem pelo mesmo endereço, nenhum PDF abria. Agora há uma reserva, e o arquivo é conferido nos dois casos.
- **Em inglês e espanhol, o que dá errado também é dito no seu idioma.** Falta de internet, sessão expirada, falta de permissão, limite de e-mails: essas frases só existiam em português. O mesmo vale para a qualidade da extração de um PDF e para o que a importação do **Zotero** cria: as categorias e os tipos ("Item type: Journal article") nascem no idioma de quem importa.
- **O resumo de uma importação conta o que entrou.** Se o servidor recusasse linhas de uma planilha, de um Zotero, de um Taguette ou de um livro de códigos, a tela dizia que tudo tinha vindo, com o aviso das recusadas ao lado.
- **Arquivo estragado, ou que não é o que parece:** ao importar, a tela diz isso com palavras comuns, no seu idioma. Um `.qdpx` danificado respondia em inglês técnico, com um link para a documentação de uma biblioteca. Planilha com senha também é avisada.
- **Rascunho cheio tem saída.** Quando o projeto não cabe mais no navegador (cerca de 5 MB), o aviso oferecia só baixar uma cópia, e o que se fizesse dali em diante continuava se perdendo. Agora ele diz o motivo e oferece **Salvar como arquivo**, que leva o projeto como está na tela e não tem esse limite.
- **Sair de um arquivo cuja última gravação falhou** perdia o que você fez depois dela. Agora o app tenta gravar de novo e, se não conseguir, pergunta.
- **Corrigir o texto de um documento já codificado podia estragar os grifos dele.** Num `.txt` salvo no Windows, trocar uma palavra bastava para cada grifo passar a cobrir o documento quase inteiro. Em qualquer documento, duas correções distantes, salvas de uma vez, faziam o mesmo com todos os grifos entre elas. Agora o app acha cada correção, os grifos só se deslocam, e ele só pergunta quando a borda de um grifo caiu dentro do que você reescreveu. O número da página do PDF também continua certo fora das linhas corrigidas. Se você já corrigiu textos assim, vale rever: um grifo que cobre quase tudo é o sinal, e o espelho feito antes da edição tem os trechos no lugar.
- **Apagar o texto inteiro de um trecho** deixava a codificação sem texto nenhum: um cartão vazio na Leitura, que contava como trecho nos Gráficos e no Relatório e não dava para clicar no leitor. Agora ela sai junto com o texto, com a nota dela, depois de o app dizer quantas são.
- **Duas pessoas no mesmo memo:** quem salvava por último apagava o texto da outra, sem aviso. Agora o que o colega salva chega à sua tela em cerca de meio segundo. Se você estava escrevendo ali, o campo avisa, mostra o texto gravado num clique (**ver o gravado**) e pergunta antes de trocar um pelo outro.
- **Um colega exclui o documento enquanto você escreve sobre ele:** a tela passava para outro documento sem dizer nada, e o resto da frase entrava no memo dele. Agora ela avisa, e o que você não tinha salvado fica na barra de baixo, com o botão **copiar**.
- **Uma queda de rede no meio de salvar um texto corrigido:** salvar de novo tirava do lugar os grifos que já tinham sido movidos. Agora a segunda tentativa move só os que faltaram.
- **Duas pessoas, ou duas janelas, corrigindo o mesmo texto:** quem salvava por último apagava a correção do outro, sem aviso, e os grifos iam parar em outras palavras. Agora as duas correções ficam. Se foram no mesmo lugar, nada é salvo, e a tela diz o que fazer. E o código aplicado a um trecho que você selecionou antes de o texto mudar não cai mais em outras palavras: a tela pede para selecionar de novo.
- **Queda curta da rede no meio de uma importação:** a nota e a evidência de um trecho podiam se perder mesmo com o trecho gravado. Agora o app espera, tenta de novo e confere o que chegou a ser gravado.
- **Resumos que diziam mais do que aconteceu:** importar, restaurar um espelho e enviar para a nuvem terminavam em sucesso mesmo quando o servidor recusava parte do material. Agora contam só o que entrou e dizem o que ficou de fora, inclusive os PDFs originais. A exportação em `.qualilab` também diz quantos PDFs não puderam ser lidos.
- **Triplo clique num parágrafo podia codificar uma palavra sem ninguém pedir.** Por um instante, a barra "aplicar código" aparecia em cima do texto, e o terceiro clique caía num código recente. Agora ela já entra acima do trecho, e o triplo clique seleciona o parágrafo.
- **O texto não se mexe mais quando um código é aplicado**, por você ou por um colega. As linhas do parágrafo se rearrumavam, porque só o trecho grifado deixava de ter hifenização.
- **Arrastar uma segunda seleção por cima da barra "aplicar código"** fazia a página parar de responder. E soltar o mouse fora do texto deixava a barra sobre o trecho novo, mas ela aplicava o código ao anterior. Agora a barra só aparece sobre o trecho que vai codificar.
- **Abrir um `.qualilab` exportado** mostrava vazios o memo do projeto, as instruções da IA e as palavras ignoradas da nuvem de palavras. Os textos estavam no arquivo, e agora aparecem, inclusive nos que você já tinha baixado.
- **Mesclar códigos pela IA**, em **Organizar Códigos**, perdia as conexões dos códigos mesclados. Agora elas passam para o código que ficou, como na mesclagem do Esquema, e as caixas dos quadros vão junto.
- **Mesclar códigos podia excluir trechos.** No **Esquema**, na nuvem, isso acontecia quando a mesclagem era feita logo ao abrir a tela, antes de os trechos chegarem (a lista mostrava "0"), ou enquanto um colega codificava com aquele código. Em **Organizar Códigos**, acontecia em qualquer projeto quando a IA propunha duas mesclagens em cadeia: A em B, e depois B em C. Agora o app lê os trechos na hora e só exclui um código quando não sobra nenhum nele. O app faz um espelho antes de mesclar, no máximo um a cada dez minutos, e guarda os cinco últimos: se a mesclagem foi recente, dá para conferir em **Espelhos**.
- **Respostas de categoria que não puderam ser lidas** apareciam como **sem resposta**, e responder de novo gravava por cima do que já estava no servidor. Agora o painel diz que não conseguiu ler e oferece **Tentar de novo**.
- **Marcar várias caixas depressa**, numa categoria de múltipla escolha na nuvem, guardava só a última. Agora ficam todas. Se você já trabalhou assim, vale rever essas respostas.
- **Enviar vários arquivos de uma vez** tirava a pessoa do documento que ela abrisse enquanto isso: cada arquivo que terminava era aberto por cima. Agora ela fica onde está.
- **Clicar duas vezes no mesmo código**, na nuvem, gravava dois trechos iguais, e **Consolidar tudo** clicado duas vezes, o gabarito em dobro. Agora grava uma vez só, inclusive logo ao abrir um documento, quando os grifos dele ainda estão chegando: o código espera por eles. Os repetidos que já existem aparecem como duas codificações iguais no mesmo trecho, e basta remover uma.
- **Um memo ou uma resposta escrita** podia se perder ao recarregar a página logo depois de digitar, ou ao começar outro memo em seguida. Com o botão **Salvar**, isso não acontece mais.
- **Uma alteração feita sem rede e recusada depois pelo servidor** continuava na tela como se estivesse salva, embaixo do aviso de que não foi. Agora sai da tela, e o que era texto digitado volta a aparecer como não salvo, com o motivo.
- **A justificativa de um Discordo** se perdia quando a gravação falhava: a janela fechava do mesmo jeito. Agora ela só fecha depois de salvar.
- **Um número ou uma data que não existe**, como 31/02, sumia sem aviso. Agora o campo diz o que está errado.
- **"Não informada", nas datas, agora é uma resposta.** O botão aparecia aceso em todo documento ainda sem resposta, e clicar nele não gravava nada: um documento sem data ficava pendente para sempre. A planilha também entende "Não informado" em datas e números.
- **Nas Categorias da Reconciliação**, o cartão em que você escrevia mudava de lugar no meio da digitação.
- **Em Dividir**, as teclas marcavam sempre o primeiro trecho: as setas pintavam a linha seguinte, e o teclado ficava na de antes. Agora cada tecla marca a linha em que você está, e digitar o nome de um subcódigo não engasga mais com muitos trechos. Tirar um subcódigo da tabela apagava as marcas dos outros, e agora tira só as dele. E um código com muitos trechos é dividido mais depressa na nuvem, porque eles deixam de ir um de cada vez.
- **Um prompt salvo, excluído logo depois de uma edição**, voltava para a lista.
- **Conversas e memórias de IA que não puderam ser lidas** apareciam como se não existissem. Agora a tela diz que a leitura falhou.
- **Em Explorar com IA**, depois de limpar, uma conversa nova podia nascer como "Salvo ✓" sem ter sido salva.
- **Em Repetir Codificação**, a ocorrência recusada pelo servidor aparecia como "✓ aplicada". Agora ela continua na lista, para você tentar de novo.
- **Em Definir Categoria**, propor de novo com o provedor fora do ar apagava a definição que você tinha em rascunho. Agora ela fica.

#### Espelhos

O espelho é a cópia do projeto inteiro num instante. O app faz um antes das operações que não têm volta, e você pode restaurá-lo em **Espelhos**, na janela do projeto.

- **Limpar o conteúdo guarda sempre um espelho do projeto como está naquela hora.** Se já houvesse um automático de menos de 10 minutos, o app não fazia outro, e o que se tinha codificado nesse intervalo se perdia. Se o espelho não puder ser guardado, o app pergunta antes de seguir.
- **Restaurar não mexe mais na data de nada.** Cada trecho e cada resposta passavam a ter a data da restauração, e a Trilha de auditoria contava todos como feitos naquele minuto. Agora voltam com a data que tinham, e a trilha continua a mesma. O `.qualilab` também passa a guardar quando cada categoria foi respondida.
- **Atualizar categorias por planilha guarda um espelho antes**, quando a planilha troca respostas que já existem: é a única importação que escreve por cima do que está lá. E essas respostas aparecem primeiro na lista do que vai mudar.
- **O painel Espelhos** mostra a lista antes das explicações. Num notebook, cabia um espelho e meio.
- **As perguntas de antes de excluir dizem a verdade.** Diziam que não havia volta, quando o app acabava de guardar um espelho. E, ao excluir um código, não diziam qual era, ao lado de um ✕ que aparece em toda linha: agora trazem o nome e quantos subcódigos, codificações e conexões vão junto.
- **O espelho e a cópia em `.qualilab` leem o projeto na hora.** Antes usavam as listas de quando a página foi aberta: um documento que um colega tivesse acrescentado depois ficava de fora, e **Restaurar** e **Limpar conteúdo** o excluíam sem deixar cópia.
- **Restaurar não desfaz mais a distribuição de documentos.** Num projeto em que cada pessoa vê só os documentos atribuídos a ela, a restauração tirava os documentos de todo mundo, e a tela dizia "restaurado". Agora cada documento volta para quem o tem hoje, e o aviso do fim conta as atribuições que não voltaram.
- **Depois de restaurar, o trabalho continua sendo de quem o fez.** Na nuvem, trechos, discordâncias, conexões e quadros voltavam com o nome da pessoa, mas sem a conta dela, e ela deixava de poder excluir, ou até de ver, o próprio trabalho. Agora voltam na conta de quem ainda está na equipe. Importar um `.qualilab` de fora continua trazendo só os nomes.
- **Respostas de categoria, conversas e memórias de IA dizem quem as repôs.** Ninguém grava uma dessas na conta de um colega, nem a administração. Por isso as dos outros voltam com o nome de quem as fez e, ao lado, **espelho restaurado por** e quem restaurou. Antes passavam para a conta de quem restaurou, e as memórias da equipe entravam nas análises dessa pessoa.
- **Com a IA desativada no projeto**, restaurar excluía as conversas e as memórias de IA. Agora elas ficam como estavam.
- **Num projeto individual**, o trecho que duas pessoas marcaram com o mesmo código voltava como um só, com as notas juntas. Agora volta o de cada pessoa.
- **Uma restauração que para no meio** avisa que o projeto pode ter ficado incompleto e diz o que fazer: restaurar o mesmo espelho de novo, que continua inteiro na lista. Ela só começa depois de enviar as alterações que ainda esperavam a rede, que seriam gravadas por cima.
- **Restaurar ou limpar com outras pessoas no projeto:** nas telas delas o projeto ficava vazio enquanto durava ("Nenhum documento"), o que elas faziam se perdia, e no fim iam parar em outro documento. Agora essas telas dão lugar a um aviso, voltam sozinhas no mesmo documento, e o que estava digitado sem salvar pode ser copiado. Quem restaura também volta ao documento em que estava, uns 2 segundos mais cedo.
- **Enquanto o projeto é restaurado ou limpo**, nada entra nele nem sai dele, e as telas dão lugar a um aviso. Antes, um trecho codificado nesse intervalo sumia do projeto e dos espelhos, e várias telas ficavam presas ao que não existia mais. Abrir outro projeto no meio do caminho também não mistura mais os dois, e o `Ctrl+Z` não tenta desfazer o que era do projeto de antes. **Limpar conteúdo** diz, no fim, quando o espelho não pôde ser feito.
- **O filtro Ver: e o da Reconciliação** acham todo o trabalho de uma pessoa, mesmo quando uma parte veio de um espelho ou de uma importação, só com o nome.

#### Censura

A censura esconde um trecho nas citações, no relatório, no leitor interativo, no W3C e no material enviado à IA. Os arquivos de trabalho (`.qualilab`, QDPX, CSV e JSON) levam o texto inteiro, de propósito. Nos casos abaixo, algo passava onde não devia. **Se você já publicou ou enviou material com trechos censurados, gere de novo e compare.**

- **A nota ao lado de um trecho censurado** podia dizer o nome que o `[censurado]` escondia. Agora a nota analítica de um trecho que encosta em conteúdo censurado fica de fora do leitor interativo, do W3C e do que vai à IA, e o Relatório diz quantas ficaram.
- **Um subcódigo sem a marca, dentro de uma família de censura** (de um arquivo importado ou antigo), conta como censura em todas as saídas do Relatório e nas telas de IA. Sob codificação cega, a faixa dele chega a todos os que leem o documento, para o texto sair mascarado, e tirá-lo da família no Esquema não descobre mais os trechos.
- **O código de censura criado por um colega** só era tratado como censura, nas telas dos outros, depois de recarregar a página. Até lá, o Relatório e as telas de IA mostravam ou enviavam o texto. Agora ele chega junto com o trecho.
- **A censura aplicada na Codificação** só chegava ao Relatório, às citações da Leitura e ao leitor interativo depois de recarregar a página. Agora copiar ou exportar espera a leitura do que mudou.
- **O nome e a definição de um código de censura** não vão mais à IA em **Analisar com IA**. Ela é avisada só de que há trechos censurados.
- **Uma censura que chega de fora sem posição válida** não diz o que escondia. O documento inteiro passa a ficar de fora dessas saídas, com um aviso para reaplicá-la; antes, o texto saía inteiro.
- **Corrigir uma palavra num documento em que uma censura já tinha perdido o lugar** fazia essa censura parecer boa em cima de outras palavras, e o nome que ela escondia voltava a aparecer. Agora ela continua sem lugar, e o documento, fechado nas saídas, até você refazê-la.
- **Censurar um nome na página de um PDF** cobria a primeira vez em que ele aparece na página, e não a que você tinha marcado.
- **Um nome que aparece mais de 500 vezes não tinha como ser censurado em lote.** **Repetir Codificação** dizia "500 ocorrência(s) em 0 termo(s)", com a lista vazia e nada para aplicar; com vários termos, sumia o último, contado mas fora da lista. Agora tudo o que a contagem diz está na lista, e cada rodada vai até 2.000.
- **Um nome partido escapava de Repetir Codificação**, que é como se estende uma censura ao projeto inteiro. "Joana Prado" não era achado quando a linha terminava entre os dois nomes, com o espaço especial do Word, com o acento separado dos arquivos do Mac ou com hífen opcional. Agora é. Se você usou Repetir para censurar nomes, vale rodar de novo.
- **Editar o texto ao lado de uma censura**, como acrescentar um sobrenome a um nome já censurado, deixava o acréscimo à vista. Agora o app avisa antes de salvar.
- **Tirar uma censura espera o servidor.** Remover a marca, trocar o código dela ou desmarcar o código de censura só aparece na tela quando o servidor confirma. Até lá o trecho continua coberto em tudo o que sai, porque a remoção ainda pode ser recusada.
- **O relatório padrão e as figuras dos Gráficos** podiam ser copiados, impressos ou exportados enquanto o app ainda lia as codificações, sem uma censura que um colega tivesse acabado de aplicar. Agora esperam a leitura, como as outras saídas.

#### Equipe e convites

As regras de convite, de remoção e do código do projeto valem depois de **Atualizar o servidor** da nuvem do grupo.

- **Duas janelas do mesmo navegador, duas contas:** quando uma janela entrava com outra conta, a outra continuava mostrando a conta antiga, mas passava a agir como a nova. Um projeto criado ali nascia no nome da pessoa errada. E, se a outra janela saísse da conta, esta mostrava o projeto vazio. Agora a janela avisa na hora, não lê nem grava mais nada, e oferece entrar de novo, com tudo o que estava na tela, ou seguir com a outra conta. Para usar duas contas ao mesmo tempo, abra a segunda em outro perfil do navegador ou numa janela anônima.
- **Sair da conta vale só para este navegador.** Antes, sair no laboratório encerrava também, cerca de uma hora depois e sem aviso, o trabalho aberto em casa.
- **O que um colega cria aparece sem recarregar a página.** Um código novo aplicado por outra pessoa chegava com a cor errada e como "(código excluído)". Agora chega junto com o trecho. Nomes, cores, categorias e documentos novos ou alterados chegam em poucos segundos, ou em cerca de um minuto se alguém da equipe usa uma versão anterior.
- **Quem foi removido só volta com um convite novo.** Antes, um convite guardado ou o código do projeto deixavam a pessoa entrar de novo, às vezes como administradora. O projeto também sai da lista dela. Quem saiu por conta própria continua voltando pelo código, com o papel que tinha e no máximo como membro.
- **Convites têm prazo:** 7 dias para administrador, 30 para os outros papéis, com a data na lista. Os convites antigos de administrador, que nunca venciam, passam a valer por mais 7 dias; os outros ficam como estão. Quando alguém deixa de ser administrador, os convites que criou deixam de valer, inclusive os de antes desta versão.
- **O código do projeto só aparece para a administração**, porque com ele se entra no projeto. Ele saiu também do JSON exportado. Dá para trocá-lo em **Equipe**, e o app oferece isso logo depois de remover alguém, que poderia entrar com outra conta. Quem já está na equipe não precisa fazer nada.
- **As regras de acesso ficam como você as clicou.** Desmarcar três permissões em seguida salvava só a última, e as outras voltavam a aparecer marcadas. **Vale conferir as regras dos seus projetos coletivos**, em **Equipe ▸ Regras de acesso…**. A caixa agora muda no clique; antes, num projeto grande, cada uma relia o projeto inteiro, por uns 3 segundos.
- **Distribuir os documentos de novo não deixa mais a equipe sem nenhum.** O rodízio e a troca do plano apagavam o antigo antes de gravar o novo. Se a rede caísse no meio, ninguém ficava com documento, e a grade seguia mostrando o plano de antes. Agora o novo entra primeiro.
- **Distribuir documentos… abre na grade**, em ordem alfabética, com um campo para achar um documento pelo nome, e cada marca aparece no clique. A janela abria nas regras de acesso, com a grade fora da vista. As regras ganharam um botão próprio, **Regras de acesso…**, ao lado.
- **O criador do projeto rebaixado** voltava a ser administrador a cada atualização do servidor. Não volta mais.
- **Sob codificação cega ou distribuição de documentos**, a lista de projetos deixa de mostrar aos membros quantos documentos e trechos o projeto tem.
- **O que fica no navegador:** sair da conta apaga também a lista de projetos dela, que levava os códigos de entrada. Quem entrava em seguida com outra conta, na mesma página, via por um instante os projetos de quem saiu. Sair de um arquivo apaga o que dava para desfazer, que levava trechos e notas removidos. E o navegador deixa de oferecer salvar a chave de API como se fosse a senha do site.

#### Importar e exportar

- **Data de uma planilha do Excel** chegava à americana: 1º de março virava "3/1/26", que aqui se lê como 3 de janeiro, e 2.500, formatado com o ponto do milhar, podia virar 2,5. Agora a data, o número e o identificador comprido chegam como você os vê no Excel. Se você já importou datas de um `.xlsx`, vale conferir.
- **Importar uma planilha sugere o papel de cada coluna** pelo que ela tem dentro: nome do documento, data, número, Sim/Não, opções, memo. Antes todas vinham como lista fechada, até as datas e os nomes. A coluna com o nome de uma categoria do projeto responde essa categoria, e uma segunda planilha não cria mais tudo em dobro.
- **As respostas de um formulário do Google ou da Microsoft entram certas de uma vez.** A pergunta de marcar várias, que o Google separa por vírgula, vinha como uma lista com uma opção para cada combinação ("ChatGPT, Claude", "ChatGPT, Claude, Copilot"…). Agora vem como **Caixa de Seleção**, com as opções separadas, e uma vírgula dentro da própria opção não a parte ao meio. A janela mostra, antes de importar, as opções que cada lista vai ter, quantos documentos entram e as células que não dá para ler como número, data ou Sim/Não. As perguntas compridas aparecem em duas linhas.
- **A mesma planilha de novo, com as respostas da semana:** o app reconhece as linhas que já estão no projeto, com o mesmo texto e as mesmas respostas, e só as novas entram. Tudo entrava outra vez, em duplicata. Duas pessoas que escreveram a mesma frase continuam sendo duas, e quem quiser tudo de novo desmarca a caixa.
- **As opções de uma lista importada vêm em ordem:** a escala de "Discordo totalmente" a "Concordo totalmente", os números e as faixas ("Menos de 5", "De 5 a 10") do menor ao maior, e o resto de A a Z. Vinham na ordem em que apareciam nas linhas, e era assim que ficavam nas listas e nos gráficos.
- **A ordem das opções de uma categoria pode ser mudada:** arraste cada valor no **Esquema**, ou use as setas do teclado. Não havia como. Como as outras mudanças do esquema, ela se desfaz pela **Trilha de auditoria**.
- **Importar uma planilha grande num arquivo ou no rascunho ficou dez vezes mais rápido.** 1.500 respostas com 11 perguntas levavam 9 segundos, com a tela presa, e o tempo crescia com o quadrado das linhas; agora leva um. Vale também para o `.qualilab`, o QDPX e o Zotero. Na nuvem, a mesma planilha caiu de 13 para 9 segundos, e a barra de andamento anda: ela ficava parada em "1260/15135" e pulava para o fim.
- **Limpar o conteúdo de um projeto grande na nuvem** leva dois terços do tempo.
- **Trechos por planilha, uma linha por trecho.** A importação só aceitava uma coluna para cada código. A planilha mais comum de quem codificou no Excel, com o documento, o trecho e o nome do código, terminava em "Nada a codificar", e o CSV de trechos que o próprio app exporta não voltava. Agora os dois formatos entram, a janela já abre com as colunas reconhecidas, e o código que não existe é criado, dentro da família dele se a planilha a disser.
- **Nas janelas de planilha**, o motivo de o botão estar desligado aparece ao lado dele. Ficava no fim da janela, fora da vista.
- **O nome do documento na planilha** pode ter a extensão do arquivo (`P01.docx`), que o app tira ao receber o arquivo. Antes, a linha era dada como sem documento.
- **Célula que não dá para ler** como data, número ou Sim/Não é contada no aviso, com a linha e a coluna. Ela sumia sem dizer nada.
- **Dos arquivos que não entram, a tela diz cada um, e por quê.** De dez PDFs que não pudessem ser lidos, só o último aparecia, com um motivo em inglês. Agora vêm todos, separados: corrompido, protegido por senha, sem internet para abrir PDF e `.docx`, recusado pelo servidor, ou num formato que dá para salvar como `.docx` (`.doc`, `.rtf`, `.odt`). E o seletor de arquivos passa a mostrar as legendas `.srt` e `.vtt`, que o app já lia.
- **Ao fim de uma importação**, a tela abre o primeiro documento que veio, e não mais o primeiro do projeto.
- **O que é importado entra depois do que o projeto já tinha**, nas listas de códigos e de categorias e no Mapa. As duas listas saíam intercaladas, uma de cada, e no Mapa os dois esquemas ficavam um em cima do outro, também os que vêm de QDPX, planilha ou outro formato sem posições: agora entram embaixo ou ao lado, já arrumados por família.
- **A data de um memo importado** é a de quando ele foi escrito. Aparecia "Última edição" de quem o escreveu, no dia da importação; restaurar um espelho fazia o mesmo.
- **O gabarito das categorias de um arquivo** continua no nome de quem o consolidou. Num projeto em equipe, ele passava para o nome de quem importava, e a trilha dizia que essa pessoa tinha respondido todas as categorias.
- **Acentos de arquivos antigos.** `.txt`, `.md` e legendas salvos pelo Bloco de Notas antigo ou por um Mac antigo entravam com "�" no lugar de cada acento, sem aviso. O mesmo acontecia com o `.csv` que o Excel salva no Windows, e aí **atualizar categorias** nem achava o documento pelo nome. Agora os acentos entram certos; quando não dá para reconhecer, a tela diz qual arquivo é e como salvá-lo de novo. Quem já importou um arquivo assim pode enviá-lo outra vez.
- **QDPX para o QualCoder:** as notas saíam sem data, e pelo código dele a importação parava nessa etapa. Toda nota, trecho e codificação agora leva data, na forma que o padrão usa.
- **QDPX para o ATLAS.ti:** um projeto criado a partir do corpus de exemplo saía com identificadores fora do padrão, e um importador estrito recusaria o arquivo inteiro.
- **QDPX sem as conexões:** se o app não consegue lê-las, por uma queda de rede, por exemplo, a exportação para e avisa. Antes o arquivo saía sem elas, sem dizer nada.
- **Importar QDPX:** a nota ligada a um documento ou a um trecho vai para ele (antes todas iam para o memo do projeto), e a anotação do QualCoder e do Quirkos chega com o trecho citado. Vários valores da mesma variável viram múltipla escolha (antes só o primeiro entrava), e uma data escrita como texto, mesmo incompleta, é lida como data. A nota do projeto não substitui mais o memo que não pôde ser lido.
- **Livro de códigos (`.qdc`):** leva o verbete de cada código, e não só o nome e a cor. O QualCoder o lê como memo do código.
- **Segurança ao abrir um `.qualilab`:** o app confere os identificadores de dentro do arquivo e recusa o que não for válido, ao abrir, ao importar e ao restaurar um espelho guardado nele. A mesma correção saiu na 1.4.116.
- **Texto que sumia de um documento do Word.** Um parágrafo **movido** com o controle de alterações ligado não entrava, sem aviso, e o conteúdo de campos de alguns modelos também não. Agora entram. Se você importou um `.docx` com alterações ainda não aceitas, confira o texto.
- **Leitor de Word** atualizado para a versão que corrige duas falhas de segurança conhecidas. As bibliotecas de arquivos compactados, do Taguette e da nuvem do grupo também estão na versão mais nova.
- **Um endereço de IA Personalizado ou Azure** que não aceita chamadas do navegador mostra o erro quando não há nuvem conectada, e nada é enviado a outro servidor. Com a nuvem do grupo conectada, a segunda tentativa passa por ela, como antes.
- **O link do QualiLab** no rodapé do leitor interativo e no JSON do W3C passa a apontar para qualilab.app.

#### Conexões

Boa parte veio de dois testes com quem nunca tinha usado o QualiLab.

- **Na Rede**, a conexão entre dois códigos da mesma coluna, que aparece em todo ciclo, ficava escondida atrás das caixas e sem rótulo. Agora a seta sai pela lateral, e nenhum rótulo some.
- **No painel do Esquema**, a conexão que chega ao código aberto se lia ao contrário. Agora o outro lado é o sujeito: "**Pressão do chefe** *é causa de* este código".
- **A janela Nova conexão** mostra no alto a frase inteira, com a seta desenhada. **inverter** troca os lados, e a janela avisa quando a conexão no sentido contrário já existe, sem impedir: as duas juntas podem ser uma retroalimentação.
- **A relação que já vem escolhida** na janela é a neutra, **está associado a**, e depois a última que você usou. Vinha a primeira do alfabeto, e quem apertasse **Conectar** depressa declarava que um código **contradiz** o outro.
- **Um duplo clique em organizar**, no Quadro, arrumava e desarrumava: o botão **desfazer** nascia embaixo do mouse. Ele agora aparece do outro lado, e dois arranjos seguidos voltam ao desenho que você tinha feito.
- **Relação nova nasce com seta**, e escrever o nome de uma que já existe avisa que a conexão vai usar a que está lá. Em espanhol, isso vale também para as relações que já vêm prontas. A opção "sem sentido (associação)", que se lia como "não faz sentido", agora é **sem seta**.
- **A lista de alvos** parava em 40 itens sem avisar, e as categorias sumiam num projeto grande. Agora códigos e categorias vêm em grupos separados, cada código com a família dele, e a lista diz quantos ficaram de fora. Enter escolhe o primeiro.
- **Com um colega trabalhando ao mesmo tempo**, a janela relê o projeto antes de oferecer, contar e gravar, e mostra o comentário salvo antes de trocá-lo pelo seu. O que não dá para gravar é explicado nas palavras da tela, e não por uma frase técnica do servidor. O lápis e o ✕ só aparecem para quem pode usá-los.
- **A seção Conexões** de um código se atualiza sozinha quando uma conexão é criada em outro lugar. Em inglês, ela se chama sempre **connection**; parte das telas dizia "link".
- **Nuvem de grupo de antes das conexões:** espelhar, exportar e importar paravam com um erro do banco. Agora funcionam, e o app diz quantas conexões e quantos quadros ficaram de fora.

#### Velocidade, navegação e leitura

- **O app abre mesmo quando o navegador não consegue guardar a cópia para uso sem internet** (disco cheio, perfil do navegador corrompido). Da segunda visita em diante aparecia a página de erro do navegador, com a internet funcionando.
- **Mais rápido em projetos grandes**, medido com 300 documentos e 12 mil trechos: aplicar um código, buscar um código no menu do trecho e localizar no documento redesenham só o que mudou, e não o texto inteiro. A lista dos Memos abre em cerca de metade do tempo, e as telas de IA montam o material mais depressa. **Concordo**, na Reconciliação, também responde em metade do tempo, e um código com centenas de trechos abre na Leitura em menos da metade.
- **Projeto com milhares de documentos** (um questionário importado por planilha, com uma resposta por documento): abrir a lista de documentos, uma pasta da Leitura, os Memos, o material da IA, as Peças prontas ou a Reconciliação travava a tela, de meio segundo a três e meio com 3 mil respostas. Agora quase tudo abre em um ou dois décimos de segundo. Nas **Peças prontas**, a prévia de uma tabela longa mostra as primeiras linhas e diz quantas faltam; a cópia para o Word e o CSV levam todas.
- **Enter em "Pesquisar em todos os documentos"** abre o primeiro resultado e fecha a janela. Ela se fechava e voltava a abrir na mesma hora, por cima do texto encontrado.
- **As buscas acompanham quem digita**, também em computador mais lento. Localizar no documento redesenhava a tela inteira três vezes por letra; agora é uma, e do texto só muda o pedaço em que algo foi achado. Pesquisar nos Memos e na Trilha de auditoria pede metade do trabalho ao computador, num projeto com 12 mil trechos.
- **No rascunho, aplicar um código responde em menos da metade do tempo.** O projeto inteiro era gravado antes de a tela mudar. Agora a marca aparece primeiro, e a gravação vem no instante seguinte, inclusive se você fechar ou recarregar a página. Enviar 120 textos de uma vez, que levava 17 segundos numa máquina lenta, leva menos de 7.
- **Os gestos de todo dia ficaram mais leves em computador lento.** O menu do botão direito sobre um trecho abre em cerca de metade do tempo num esquema com cem códigos, aplicar um código e abrir a aba **Categorias** respondem mais depressa, clicar num trecho marcado não redesenha mais o texto inteiro, e na **Leitura** uma família com centenas de trechos abre em cerca de metade do tempo.
- **Trocar entre o tema claro e o escuro muda a tela inteira de uma vez.** A área em volta do texto e as bordas dos botões mudavam um instante depois do resto.
- **O Mapa do Esquema e o Quadro de conexões acompanham o mouse**: aproximar e afastar com a roda pede metade do trabalho, ou menos.
- **Os termos parecidos (≈) não travam mais a tela** em computador sem placa de vídeo compatível, enquanto o vocabulário é preparado.
- **O app abre com menos trabalho para o computador** (perto de um quinto a menos), e o texto da tela de entrada não muda mais de letra depois de aparecer. Em máquina lenta, em vez da página em branco, o símbolo do QualiLab mostra que ele está abrindo. Quem usa o tema escuro não vê mais o clarão branco no começo.
- **Computador, tablet e navegador antigos.** Num iPad ou Mac parado no Safari 15, o QualiLab não abria: aparecia "QualiLab não carregou". Agora abre. E nenhum PDF abria em navegadores que deixaram de ser atualizados, como o último Chrome do Windows 7 e do Windows 8. Agora abrem.
- **Na lista de documentos, segurar a seta para baixo** não deixa mais a linha marcada fora da vista.
- **Projeto em arquivo com muitos PDFs:** com 120 MB, cada código aplicado levava 3 segundos para ficar salvo, com o computador ocupado enquanto isso. Agora leva 1 segundo, e abrir o arquivo ficou quase duas vezes mais rápido.
- **O PDF acompanha o espaço da tela** também com a aba **Codificar** aberta. As miniaturas das páginas, ou o painel da direita, cortavam a página. A causa estava na peça que desenha as telas, e podia tirar outras coisas do lugar em outros pontos do app, uma vez ou outra.
- **Abrir um documento muito grande** congelava a página por vários segundos, toda vez, nos computadores em que algum programa lê a tela (leitor de tela, corretor, gerenciador de senhas). Num texto de 500 páginas eram 8 segundos, e agora é meio.
- **Trocar de projeto várias vezes na mesma página** ia deixando na memória uma cópia de cada um, com o texto de todos os documentos, e o navegador ficava cada vez mais pesado. Agora só fica o que está aberto.
- **O Voltar do navegador**, clicado duas ou mais vezes seguidas, podia ignorar um dos cliques. `Alt` + `←` também funciona depois de um clique no menu ou na árvore de códigos.
- **Recarregar a página, ou abrir um link,** com a IA desativada no projeto mantém a aba em que você estava. Ao trocar de projeto, o memo que estava aberto e a palavra digitada em **filtrar códigos** não passam mais para o outro.
- **Recarregar a página na Codificação** volta à aba do painel em que você estava (Categorias, Codificar ou Memos). Voltava sempre a Categorias. Num projeto ainda sem códigos nem categorias, abre em Codificar, onde estão os primeiros passos.
- **Excluir o documento aberto** passa ao seguinte da lista. Abria um qualquer.
- **Recarregar a página (F5), ou abrir um link direto,** não diz mais que o projeto está vazio enquanto ele carrega: aparecia "Nenhuma categoria" ou "0 documento(s)", por mais tempo em projeto grande. E quem administra um projeto com codificação cega continua na Reconciliação: era levado para a Codificação.
- **Um clique é um gesto só.** Em **Meus projetos**, com a rede lenta, cada clique a mais em **Criar** criava outro projeto: se houver projetos repetidos e vazios na sua lista, é daí que vêm. Um duplo clique em **＋ código** ou **＋ subcódigo** também criava dois. E uma janela aberta com duplo clique não se fecha mais no segundo.
- **Meus projetos** não diz mais "Você ainda não tem projetos" enquanto a lista carrega.
- **Escolher um trecho não mexe mais na árvore de códigos.** O cartão **Trecho selecionado** entrava por cima dela e empurrava todos os códigos para baixo; cada código aplicado os puxava de volta. Agora ele fica no pé do painel, menor, e os **Primeiros passos** vêm depois dos códigos.
- **Dois códigos no mesmo trecho: a cor é a do último aplicado.** Era sorteada. Metade das vezes, o segundo código não mudava a cor do trecho, como se o clique não tivesse valido, e restaurar um espelho embaralhava as cores do documento. E, de dois trechos que começam na mesma letra, o menor fica por cima; o maior o cobria inteiro.
- **No menu do botão direito, digite o nome de um código que ainda não existe e tecle Enter duas vezes:** ele é criado e aplicado. Antes o Enter não fazia nada, com o menu dizendo "Enter aplica".
- **As abas da Auto-codificação** ficam onde estavam quando se clica nelas. Um botão aparecia antes delas e as empurrava, e a aba embaixo do mouse passava a ser outra.
- **Com a janela em meia tela**, a caixa de pesquisa e a de termos parecidos sumiam embaixo do botão **exportar**, e o nome do projeto passava por cima do selo IA. Agora cada um tem o seu lugar em qualquer largura.
- **No Relatório de um projeto em equipe**, o resumo diz quais codificações contou: "(todas as camadas)", "(gabarito final)" ou o nome da pessoa. Dizia "na camada final/individual considerada".
- **A tela não se mexe sozinha.** O andamento de um envio ou de uma importação aparece num cartão no canto, e não mais numa faixa que empurrava o texto para baixo e, no fim, para cima. Na Reconciliação, **Concordo** e **Discordo** não mudam os botões de lugar: quem discorda aparece na linha de quem marcou, e **Consolidar no final** fica sempre no mesmo ponto do cartão. Responder uma categoria não empurra mais as opções seguintes para baixo (o seu nome entrava numa linha só dele; numa lista de várias escolhas, o segundo clique caía no vazio). Abrir e fechar **localizar** não desce nem sobe o texto, o botão da próxima ocorrência fica parado sob o mouse, e salvar um memo pela primeira vez não empurra o que você está escrevendo: a última edição passou para o pé, ao lado de **Salvar**.
- **O que se publica avisa quando o gabarito está incompleto.** Num projeto coletivo, as Peças prontas, o Quadro de evidências e as saídas ATI e W3C contam só o gabarito, assim que existe um trecho nele. Com a Reconciliação no começo, os números caíam de milhares para poucos, sem nada que dissesse por quê. Agora a tela diz quantos grupos estão no gabarito, e de quantos.
- **Em Repetir Codificação ▸ Texto livre, o código de destino pode ser criado ali mesmo.** Num projeto sem códigos, a tela só dizia "Nenhum código".
- **O nome comprido de uma categoria** aparece inteiro nos filtros dos Gráficos, da Leitura e da Reconciliação. Era cortado no meio da palavra.
- **O resumo do Relatório e o rascunho da seção de métodos** concordam com os números e usam o ponto do milhar: "com 1.409 documentos, 1 código". Diziam "1409 documento(s), 1 código(s)", e, antes do primeiro código, "um esquema de 0 códigos".
- **Repetir Codificação confirma ao lado do botão.** "42 codificação(ões) aplicada(s)" aparecia no alto da lista, fora da vista de quem tinha acabado de clicar no pé.
- **Discordo não faz mais o cartão sumir.** Na pasta "Só uma pessoa marcou", o trecho ia para "Divergem" no clique, e com ele o **justificar**, que só aparece depois do veredito. Agora ele fica até você sair da pasta, e o **Consolidar tudo** de "Todos concordam" deixa de fora o trecho de que você acabou de discordar.
- **Os comandos (`Ctrl+K`) acham códigos pelo nome** e levam aos trechos deles.
- **As listas de códigos** de Repetir e de Sugerir Codificação, de Agrupar, do cruzamento na Leitura, da janela de conexão, da importação de planilha e do `Ctrl+K` seguem a ordem da árvore. Vinham por nível: 2.1, 3.1, 4.1, e só depois 1.2.
- **Os documentos vêm em ordem de nome,** com "Entrevista 2" antes de "Entrevista 10", na tabela de participantes, no Relatório, nas telas de IA, na pesquisa em todos os documentos e nos trechos da Leitura. Vinham na ordem em que entraram no projeto, ou com o 10 antes do 2.
- **Localizar e pesquisar acham o que está na tela.** Uma expressão partida pelo fim da linha, com dois espaços, com o espaço especial do Word, com aspas ou apóstrofo curvos, ou com o acento separado dos arquivos do Mac, dava "nenhuma ocorrência". A nuvem de palavras também junta as duas formas de escrever o acento. A busca por expressão regular continua sendo ao pé da letra. E a janela da pesquisa não sobe e desce mais enquanto você digita.
- **Cada documento abre onde você parou de ler.** O seguinte abria na altura em que o anterior estava, às vezes já no fim, e uma passada por outra tela voltava à primeira linha. O app agora lembra o lugar de cada um, na Codificação e na Leitura. O projeto reabre no último documento, na mesma linha, também no dia seguinte (neste navegador; sair da conta apaga isso). E o texto e o PDF original abrem no mesmo ponto: a página do que você lia, e, na volta, o começo da página que estava na tela.
- **As listas também guardam o lugar.** Quem abria um trecho da Leitura para lê-lo no documento voltava ao começo da lista; nas pastas, saía da pasta. Agora o **Voltar** do navegador, ou o menu, devolve a lista no mesmo cartão. Vale para os trechos, as pastas de documentos, a Reconciliação e as revisões das telas de IA.
- **E cada tela volta como estava.** Clicar numa barra do gráfico para ler os trechos, e voltar, trazia o gráfico sem o filtro. No **Esquema**, quem marcava códigos para mesclar e ia ler um deles voltava com nenhum marcado e a árvore fechada. No **Relatório**, **Ocultar autoria** se desligava sozinho. Agora, enquanto o projeto está aberto, os filtros, as famílias abertas, os códigos marcados, o Mapa com o zoom e as escolhas do Relatório ficam como você deixou.
- **Pesquisar em todos os documentos reabre onde você parou**, com a ocorrência já aberta marcada. Quem percorria as ocorrências uma a uma voltava à primeira da lista a cada vez.
- **Do Esquema se leem os trechos de um código**: **ver os trechos**, nos detalhes dele, e o ícone de livro ao lado de cada código que você vai mesclar.
- **Nos Memos, cada nota de trecho diz de que documento é.** Elas vinham na ordem em que tinham sido escritas, sem dizer de onde. Agora vêm por documento, na ordem do texto, e **ver no documento** abre o trecho na Leitura. A busca mostra o pedaço em que achou, no trecho ou na nota. O botão **Salvar** fica à vista também numa janela baixa.
- **A lista de documentos abre no documento aberto.** Num projeto grande, ela abria na primeira linha, com um contorno que parecia dizer que era aquele. As setas também partem dele: seta para baixo e Enter abrem o seguinte.
- **A aba do navegador diz o que está nela:** o documento que você lê, ou o nome da tela. Dizia sempre o documento da Codificação.
- **Na Reconciliação, dá para ler o trecho no documento.** Cada cartão ganhou **ver no documento** e **ver mais**, que mostra a citação inteira; ela vinha cortada, sem saída. Na volta, a pasta, o bloco aberto e a ordem dos cartões são os mesmos. O nome do documento fica preso no alto enquanto você desce pelos trechos dele.
- **Aumentar a letra, abrir o painel da direita ou recarregar a página** não tira mais o texto do lugar. Num texto longo, três cliques em **A+** levavam a leitura vinte linhas adiante.
- **Localizar procura dali em diante.** A cada letra digitada, quem lia na página 40 era levado à primeira ocorrência do documento; e, se a palavra não existia, ficava perdido no lugar em que a última letra o tinha deixado. Agora vale a primeira ocorrência a partir de onde você está, o texto não se mexe se ela já está à vista, e **nenhuma ocorrência** devolve você ao lugar.
- **O editor de texto de um documento abre onde você estava lendo**, com a palavra que estava selecionada já selecionada, e, ao salvar ou cancelar, o leitor volta para lá. Abria sempre na primeira linha, e quem visse um erro na página 40 tinha de achá-lo de novo. O papel é o do leitor, e a barra não se quebra mais em duas linhas. **Esc** cancela, e pergunta antes se há algo mudado.
- **Categoria nova já nasce com o cursor no nome.** Ela aparecia no fim da lista, fora da vista, chamada "Nova categoria". No **Esquema**, o botão que a cria fica no alto, sem precisar rolar a página.
- **"Alterações não salvas"** aparecia ao lado das categorias logo depois de salvar, e ficava lá. Agora só aparece quando há mesmo algo por salvar.
- **Localizar e o menu de aplicar código abrem prontos para digitar.** Era preciso clicar no campo antes. No menu, digite parte do nome do código e tecle Enter; o número de um código recente também continua aplicando-o. Reabrir **localizar** traz a busca anterior selecionada, para digitar por cima. Fechar com Esc tira as marcas do texto, que ficavam lá sem a barra, e o contador diz "2000+" quando há mais do que isso.
- **O trecho escolhido continua marcado no texto** enquanto você digita o nome do código no painel ou no menu. O navegador tirava o realce na primeira letra.
- **Com a IA ativada**, o menu à esquerda cabe inteiro em telas de notebook. E, quando o material não cabe no que a IA lê de uma vez, a frase diz quantas páginas vão.
- **Imprimir (`Ctrl+P`) funciona em qualquer tela.** Fora do Relatório, a folha saía em branco. Agora sai o conteúdo inteiro da tela, sem menu nem botões e em papel branco, mesmo com o tema escuro: o documento com os grifos, um gráfico, a lista de códigos, a trilha. Se o projeto tem censura, a folha avisa que é uma cópia de trabalho, em que o trecho censurado se lê; para outras pessoas, use o Relatório. O **Relatório** impresso não deixa mais títulos sozinhos no fim da página nem páginas quase vazias, e mostra as cores dos códigos.
- **O filtro Ver: diz o que mostra.** "Individuais (todos)" incluía o gabarito, e passa a se chamar **Todos (com o gabarito)**. O Relatório diz "todas as camadas".
- **Nas janelas**, o erro do que você fez ali aparece nela mesma, e não numa faixa atrás. **Remover a chave** da IA pergunta antes. Um câmbio que não é número é avisado, em vez de apagar o que estava salvo. Dizer "não" a **Limpar conteúdo** não fecha a janela do projeto, e clicar no idioma que já está em uso não recarrega a página.
- **Excluir um projeto** mostra que está excluindo, o que na nuvem pode demorar. Num projeto em arquivo, a pergunta diz o que acontece: o arquivo continua no disco, vazio. Quem exclui um arquivo ou o rascunho volta à tela inicial; ia parar na lista de projetos da nuvem. **Remover a chave** da IA só aparece quando há uma chave guardada.
- **Os Primeiros passos** saem da frente quando há um trecho selecionado, e não voltam depois do primeiro código aplicado.
- **Num projeto de uma pessoa só**, as Peças prontas, o Quadro de evidências e os Gráficos não falam mais em "camada consolidada". A frase ia até na nota da tabela que se cola no trabalho.
- **Data incompleta** aparece legível ("2013", "03/2013") nas pastas da Leitura, na lista de documentos, na tabela de participantes, no painel de categorias, na Reconciliação e na trilha, e as datas ficam em ordem cronológica.
- **No tema escuro**, dá para ler o convite do Quadro vazio e as palavras achadas numa busca. Num projeto de uma pessoa só, o nome dela não se repete mais embaixo de cada resposta.
- **O selo IA** ficou mais legível no tema claro, e o nome do documento não é mais cortado, na Codificação, em janelas de 1440 a 1600 px.
- **Código × Categoria e Tempo** contam as respostas de cada pessoa enquanto não há gabarito, como já fazia o filtro ao lado deles. Num projeto em equipe ainda não reconciliado, todo documento aparecia como "(sem valor)". As colunas seguem a ordem das opções da categoria, e a de quem não respondeu vem por último.
- **Clicar em "(sem valor)", em Código × Categoria,** abria a Leitura vazia, com uma centena de trechos na célula. Agora mostra os trechos, e os filtros por categoria ganharam a opção **(sem valor)**: os documentos que ninguém respondeu.
- **Na aba Codificadores,** o seletor **Ver:** não fazia nada, e saiu. A Cobertura mostra as porcentagens com vírgula.
- **A nuvem de palavras** caía quando um trecho tinha a palavra "constructor".
- **Em inglês**, a categoria de um documento se chama sempre **attribute**, no app e no manual. Parte das telas dizia "category".

### Versões de desenvolvimento

As versões 1.4.113 a 1.4.115 não foram publicadas aqui, e o que elas traziam está nesta. Duas mudanças delas não aparecem nas listas acima: o servidor não deixa um projeto sem administrador, mesmo com duas pessoas saindo ao mesmo tempo, e a cópia do app guardada para uso sem internet leva só o aplicativo e os recursos públicos, nunca convites nem arquivos seus.

## 1.4.116 (25/12/2026)

### Correção de segurança: abrir um arquivo `.qualilab`

Um arquivo `.qualilab` montado de propósito podia, ao ser **aberto**, alterar a página do QualiLab.
Atualize antes de abrir um arquivo que não foi feito por você ou pela sua equipe.

- O QualiLab confere os identificadores de dentro do arquivo e **recusa** o que não for válido, ao abrir
  e ao importar. A tela avisa, e nada é gravado no arquivo. Os projetos salvos pelo QualiLab não mudam.
- A mesma conferência vale para o **espelho** guardado dentro do arquivo, na hora de restaurar.
- Nos **Gráficos**, uma palavra como "constructor" num trecho codificado derrubava a nuvem de palavras.
  Agora ela aparece como qualquer outra.

Esta versão sai da 1.4.112 e não pede nenhuma mudança no servidor do seu grupo. Os números 1.4.113 a
1.4.115 foram usados só no desenvolvimento.

## 1.4.112 (11/12/2026)

### Menu de aplicar código: o nome inteiro de cada código, e as famílias à vista

O menu que abre com o botão direito sobre um trecho selecionado (e pelo **aplicar código ▾** da
barra flutuante) cortava os nomes com "…": com o corpus de exemplo, 12 dos 16 códigos apareciam
pela metade, e o nome inteiro só aparecia parando o mouse em cima. As famílias também não
apareciam, então um código recuado dois níveis ficava sem o pai na tela.

- Cada código aparece com o nome **inteiro**, quebrando linha quando não cabe. O menu ficou um
  pouco mais largo.
- As **famílias** voltam a aparecer, como títulos sobre os códigos de dentro delas. O título não
  se clica, porque família não recebe trechos; o **✎** e o **＋** dele funcionam como nos códigos
  (o **＋** cria um código novo dentro da família e o aplica à seleção).
- Na **busca** e nos **recentes**, onde não há os títulos, o caminho da família aparece numa linha
  pequena acima do nome.
- Trocar, remover, consolidar e anotar, no mesmo menu, também mostram o caminho do código sem
  cortar.
- A **barra flutuante** sobre a seleção mostrava os recentes cortados em 18 letras; agora mostra o
  nome inteiro, em até três linhas.

## 1.4.111 (11/12/2026)

### Importar QDPX do ATLAS.ti: o trecho importado é a citação que foi marcada

Quando o ATLAS.ti no Windows exporta um PDF codificado, o arquivo descreve cada citação de duas
formas: por um retângulo na página e pelo texto completo. O app usava o retângulo, e o retângulo
pega as linhas inteiras que toca: o trecho importado começava e terminava onde as linhas começam e
terminam, não onde a citação começa e termina. Num projeto público de 56 documentos, o texto
importado coincidia com a citação marcada em cerca de metade dos casos (169 de 321). Agora
coincide em 315.

- O app usa o texto completo da citação e o procura na página que o arquivo indica. O retângulo
  serve para escolher entre repetições da mesma frase naquela página.
- Uma seleção pequena dentro de uma linha (um ano, um nome) entra só com o que foi marcado, e não
  mais com a linha inteira ou com uma palavra vizinha.
- Um cabeçalho de página que foi codificado (o nome da revista, por exemplo) sumia do texto
  importado, porque o app remove os cabeçalhos que se repetem. Agora ele fica na página em que foi
  codificado. Pelo mesmo motivo, o texto de alguns documentos pode sair com uma página em outra
  ordem de leitura, quando é essa ordem que contém as citações inteiras.
- Quando a citação não está na página indicada, ela não é procurada no resto do documento: entra
  no resumo da importação como trecho não localizado, em vez de ser gravada em outro lugar com cara
  de certa. Citação achada com pequenas diferenças de extração (hífen de fim de linha, caractere
  ilegível) aparece no resumo como localizada de forma aproximada.
- Arquivos que descrevem a citação só pelo retângulo, como os do MAXQDA e os do ATLAS.ti no Mac,
  são importados exatamente como antes.

## 1.4.110 (08/12/2026)

### Filtros na Reconciliação: por codificador e por categoria do documento

A Reconciliação não tinha filtro nenhum. Em **(Todos os documentos)**, os trechos de todos os
documentos vinham misturados, e não havia como ver "só os documentos de gênero feminino" ou "só o
que o Bruno codificou". Agora o alto da coluna da esquerda tem o grupo **Filtros**, com dois
recortes que valem juntos:

- **Codificador** mostra só os trechos em que aquela pessoa codificou e só as categorias que ela
  respondeu. Cada card continua com a equipe inteira: os outros codificadores, o placar "N de M"
  e as respostas dos colegas seguem lá. Não é o filtro **Ver:** das outras telas, que esconderia
  os colegas e faria todo placar virar "1 de 1".
- **Categorias do documento** deixa só os documentos com o valor escolhido, como o filtro da
  Leitura.

Com um filtro ligado, as listas da coluna mostram só o que está nele, e cada tela diz quanto ficou
de fora ("Filtro ativo: 2 de 4 trecho(s)"), com **limpar filtros**. Os botões de consolidar em
massa agem sobre o que está na tela.

### Categoria Sim/Não nos filtros

Nos filtros por categoria da Leitura e dos Gráficos, uma categoria do tipo Sim/Não só oferecia
"(qualquer)", e filtrar por ela era impossível. Agora ela oferece **Sim** e **Não**. Uma categoria
de data, que também só oferecia "(qualquer)", saiu do filtro da Leitura.

## 1.4.109 (08/12/2026)

### O modo foco não esconde mais a Reconciliação

O botão **admin / ● foco** existe para o administrador ver o projeto como um membro vê. Só que
ele escondia a aba **Reconciliação**, e um membro comum a enxerga (num projeto coletivo sem
codificação cega, é lá que ele marca "Concordo" e "Discordo"). O resultado era a aba aparecer
para os membros e sumir para o administrador justamente quando ele fingia ser um deles. Agora o
foco a mantém; quem continua tirando a Reconciliação da tela é a codificação cega. O foco segue
escondendo o Esquema e o filtro **Ver:**, e fixando a tela nas suas próprias codificações.

## 1.4.108 (08/12/2026)

### Justificar o "Concordo" e o "Discordo"

Na revisão entre codificadores dava para dizer **se** um código se aplica a um trecho, mas não **por
quê**. Agora, depois de dar o veredito, o botão **justificar** (ao lado do **desfazer**) abre a janela
da nota analítica para você escrever o motivo. Vale na Reconciliação (as duas telas de Códigos) e no
botão direito da Leitura, e também para os vereditos que você já tinha dado.

- **A justificativa do Concordo é a nota analítica** da codificação que a sua concordância criou: sai
  no leitor de transparência, no Relatório, na dica do grifo e na tela Explorar com IA, como toda nota
  de trecho.
- **A justificativa do Discordo fica na própria discordância.** Ela não vira nota do trecho de outra
  pessoa, porque cada trecho codificado tem uma nota só, e o seu motivo se misturaria com a análise de
  quem você contrariou. Viaja no `.qualilab` e chega à tela Explorar com IA; como as discordâncias, não
  sai no leitor de transparência nem no Relatório.
- **Os cards da Reconciliação ganham a seção Justificativas**, com o que cada pessoa escreveu sobre
  aquele trecho: as notas de quem codificou (marcadas **concordou** quando vieram de um Concordo) e os
  motivos de quem discordou (marcados **discordou**). É onde se decide o gabarito, então é onde o
  porquê precisa estar.
- **Desfazer um veredito justificado pergunta antes**, porque o texto é apagado junto.
- **Correção de carona:** na janela da nota analítica, o que se digitava logo que ela abria podia ser
  apagado. Não acontece mais.

**Nuvem do seu grupo:** a justificativa do Discordo precisa de uma atualização do banco (versão 5). Quem
administra a nuvem verá o aviso **Atualizar o servidor** na tela de entrada; até lá, o resto funciona, e
justificar uma discordância responde com uma frase que manda atualizar. Quem mantém o banco à mão roda
de novo o `supabase/schema.sql`. A nuvem pública já foi atualizada.

## 1.4.107 (07/12/2026)

### Explorar com IA vê o Concordo e o Discordo

- Num projeto coletivo, a tela **Explorar com IA** passa a ver a revisão entre codificadores. Um
  **Concordo** chegava à IA como uma codificação qualquer daquela pessoa; agora vem marcado como
  concordância, e a IA é avisada de que concordar não é uma leitura independente do trecho. Uma
  codificação que nasceu de sugestão da IA aprovada por você também vem marcada.
- O **Discordo** não chegava à IA. Agora cada trecho diz quem discordou e quando. O texto guardado
  na discordância não é enviado, e discordância sobre código de censura fica de fora.
- Dá para perguntar direto, por exemplo "onde os codificadores discordaram?": a IA pode pedir só os
  trechos com Concordo, ou só os com Discordo, sem ler o projeto inteiro.
- As notas analíticas dos trechos a IA já via.

## 1.4.106 (07/12/2026)

### "Esqueci minha senha" passa a ser por código

- Em caixas de e-mail institucionais (Microsoft 365 com verificação de links, a regra na FGV) o link
  de redefinição de senha não funcionava: o antivírus da caixa abre todo link que chega para conferir
  se é seguro, e esse acesso gastava o link, que vale uma vez só. Quem clicava depois via "link
  inválido ou expirado", e pedir de novo não adiantava. O cadastro já tinha esse problema resolvido
  com um código digitado; a redefinição de senha tinha ficado de fora.
- Agora **Esqueci minha senha** pede o e-mail e abre a tela do código: digite o código que chegou,
  clique em **Confirmar código** e crie a senha nova. **Reenviar código** pede outro.
- Se o e-mail ainda trouxer um link (um e-mail pedido antes desta versão, ou uma nuvem de grupo cujo
  modelo de e-mail é o padrão do Supabase), o link continua funcionando como antes.

## 1.4.105 (07/12/2026)

### O link de convite leva a pessoa ao projeto

- Quem abria o link de **copiar link** de um convite da nuvem pública num navegador que nunca usou o
  QualiLab caía na tela de entrada comum, sem nenhuma menção ao convite, e as portas em destaque
  ("Com meu grupo") levam à nuvem do próprio grupo, não à pública. O código ficava guardado, mas só
  aparecia depois de a pessoa achar sozinha o botão "Conectar à nuvem pública (deprecado)".
- Agora a tela de entrada mostra o cartão **Você recebeu um convite para um projeto**, com o código e
  o botão **Continuar para a nuvem pública**, e o login de lá diz que o convite espera do outro lado
  da conta. Depois de criar a conta (ou entrar), a pessoa cai em **Entrar no projeto** com o código
  preenchido, como o manual promete. **Ignorar o convite** o esquece.
- Numa página conectada à nuvem de um grupo, esse convite não é mais oferecido na tela de projetos
  daquele servidor (o código é de outro); o cartão leva de volta à nuvem pública. Os convites de uma
  nuvem de grupo já levavam o servidor no link e continuam como estavam.

## 1.4.104 (06/12/2026)

### O OCR recupera as letras de PDFs feitos no Word

- Um documento do Word em Calibri, salvo ou impresso em PDF, pode trazer as ligaduras como outra letra:
  "iniciaƟva" no lugar de "iniciativa", "hƩps" no lugar de "https", "liơgios" no lugar de "litígios".
  A busca não acha essas palavras, e até aqui nada avisava. Agora, quando há muitas, a pílula âmbar de
  extração ruim aparece no leitor.
- **O OCR passa a refazer as páginas de texto ilegível**, e não só as escaneadas. Antes, rodar o OCR
  num documento com "Ɵ" ou com **�** (a ligadura perdida da 1.4.103) não mudava nada: toda página que
  já tinha texto ficava como estava. Agora a página com texto ilegível é lida pela imagem, e as letras
  voltam. O botão passou a se chamar **OCR: ler páginas escaneadas ou ilegíveis**. A página inteira é
  refeita, e o OCR pode errar alguma letra que estava certa; as páginas com texto legível continuam
  como estavam. Rode o OCR antes de codificar o documento: ele reconstrói o texto.

### Palavras coladas em PDFs com texto justificado

- Em alguns PDFs (comum em documentos do Word com texto justificado), palavras saíam coladas:
  "daAIR", "evidenciarque". O espaço estava no PDF, mas o app o descartava quando o vão entre as
  palavras era estreito. Vale para documentos enviados a partir desta versão; os que já estão no
  projeto ficam como estavam, e rodar o OCR neles reconstrói o texto.

## 1.4.103 (06/12/2026)

### PDFs que não entravam na nuvem

- Alguns PDFs gerados pelo SEI (e por outros sistemas que imprimem pelo Chrome) eram recusados ao
  enviar com a mensagem "Falha ao ler *arquivo*.pdf: unsupported Unicode escape sequence". A fonte
  desses arquivos (Calibri) mapeia as ligaduras "ti", "tí", "fí" e "tt" para um caractere nulo, que o
  banco recusa. Agora o documento entra. Cada ligadura perdida aparece no texto como **�**: o arquivo
  não diz que letras eram, e o app não as inventa. Quando há muitas, a pílula âmbar de extração ruim
  aparece no leitor e sugere rodar o OCR. *(Correção: nesta versão o OCR ainda mantinha o texto dessas
  páginas como estava e não recuperava as letras. Isso foi corrigido na 1.4.104.)*
- A mesma limpeza vale para texto colado, `.txt`, `.docx` e QDPX, e para projetos de rascunho ou
  arquivo que já tinham esse caractere e forem enviados à nuvem, inclusive as discordâncias marcadas
  na Leitura e na Reconciliação. Os trechos codificados continuam no mesmo lugar: a troca não muda o
  tamanho do texto.
- Não é preciso atualizar o banco da sua nuvem para esta versão.

## 1.4.102 (05/12/2026)

### Mais rápido em projetos grandes

Uma leva dedicada a desempenho, a partir de uma auditoria externa conferida item por item no código.
Nada muda no que o app faz; muda o quanto ele demora e o quanto ele pesa.

- **Busca semântica (≈ termos)**: cada consulta refazia a leitura do vocabulário do corpus inteiro,
  com a tela parada, por cerca de 6 segundos num projeto de 141 documentos. Agora isso só acontece
  quando algum texto muda.
- **Reconciliação**: "Consolidar tudo" relia o projeto inteiro da nuvem uma vez para cada trecho, e
  500 trechos eram 500 leituras ao mesmo tempo. Agora é uma leitura, no fim. Em projetos grandes os
  blocos de cada documento começam fechados.
- **Exportar QDPX**: a conversão de posições, que travava a tela por segundos em projetos grandes, é
  instantânea, e o arquivo sai comprimido (bem menor; qualquer programa que lê QDPX abre igual).
- **Exportar e importar planilhas** e as contagens do histórico: duas leituras do projeto em vez de
  uma ou duas por documento. Exportar deixou também de pular, sem avisar, um documento cuja leitura
  falhava: ou o arquivo sai completo, ou aparece o erro.
- **Relatório**: num projeto grande (mais de 1,5 milhão de caracteres), a prévia interativa e a do
  W3C não se montam sozinhas ao abrir a tela, porque isso a travava. Um botão **Gerar a prévia** a
  monta quando você quiser; exportar continua igual.
- **Gráficos**: cada aba calcula só quando está aberta, e a nuvem com **todas** as palavras deixou
  de travar a aba (o desenho é o mesmo).
- **Telas de IA**: digitar nos campos não remascara mais o material selecionado a cada tecla.
- **Navegação**: a lista de documentos, o filtro por categoria da Leitura, o minimapa do leitor e a
  barra de seleção ficaram mais leves.
- **Memória**: PDFs abertos, o OCR e os índices de projetos fechados passam a ser liberados; antes
  ficavam na memória até fechar a aba.
- **Banco da nuvem**: as regras de escrita deixaram de ser avaliadas também em cada leitura, a
  limpeza de notas ao apagar trechos deixou de varrer a tabela inteira, e as leituras paginadas
  ganharam o índice que pedem. Nada muda em quem pode o quê. Na nuvem pública isso já está valendo.
  Quem tem a própria nuvem recebe ao rodar de novo o `supabase/schema.sql` (o app não pede isso,
  porque nada deixa de funcionar sem).

### Corrigido

- **Distribuição de documentos**: com mais de 1.000 atribuições (por exemplo, 500 documentos com 3
  pessoas cada), a grade mostrava parte dos documentos atribuídos como "sem dono". Agora lê o plano
  inteiro.
- A dica das palavras da nuvem aparecia em português em qualquer idioma.

## 1.4.101 (02/12/2026)

### Assistentes de IA e buscadores leem o que é o QualiLab

Quem pedia a um assistente de IA para ler qualilab.app podia receber só o título da página: o texto
que apresenta o QualiLab a quem não roda JavaScript vinha depois de quase 260 KB de fontes e
estilos, e muitos leitores de página param antes disso. Agora esse resumo (em português, inglês e
espanhol, com os links do Sobre e do manual) é a primeira coisa da página. Para quem usa o app,
nada muda: com JavaScript ele não aparece.

Por dentro, saiu código sem uso que uma verificação automática nova apontou; nada muda no que você
vê.

## 1.4.100 (02/12/2026)

### Abrir arquivo pelo Windows: o erro agora aparece

Com o QualiLab instalado, abrir um `.qualilab` com duplo clique e o app não conseguir guardá-lo
caía na tela inicial sem dizer nada, como se o arquivo nunca tivesse chegado. Agora aparece um
aviso com o nome do arquivo. Se o duplo clique abrir a tela inicial sem o arquivo nem aviso, confira
em **Configurações → Aplicativos → Aplicativos padrão** qual aplicativo o Windows usa para
`.qualilab`.

## 1.4.99 (02/12/2026)

### Página "Sobre" no site

O que é o QualiLab, por que existe, o que ele faz, onde ficam os dados, formatos e limites agora
têm página própria no site, nos três idiomas: [qualilab.app/sobre](https://qualilab.app/sobre),
[/about](https://qualilab.app/about) e [/acerca](https://qualilab.app/acerca). É o mesmo texto do
README, com o visual do manual. O manual e o Sobre ganharam, no topo, o botão **Abrir o QualiLab** e
um link de um para o outro.

## 1.4.98 (02/12/2026)

### Cartão de link redesenhado

A imagem que aparece ao compartilhar o endereço do QualiLab (WhatsApp, LinkedIn, X) foi
redesenhada pelo centro: o ícone e o nome agora aparecem inteiros também na miniatura quadrada do
WhatsApp, que antes cortava o "Q" pela metade. Quem já tinha visto o cartão antigo pode continuar
vendo-o por alguns dias, até o aplicativo atualizar a prévia.

## 1.4.97 (02/12/2026)

### O manual em páginas prontas

O manual agora tem uma página por idioma, com o texto inteiro já na página:
[qualilab.app/manual-pt](https://qualilab.app/manual-pt), [manual-en](https://qualilab.app/manual-en)
e [manual-es](https://qualilab.app/manual-es). Ele abre mais rápido, funciona até com o
JavaScript desligado e passa a ser encontrado pelos buscadores. O link "Leia o manual", da
tela de entrada e da barra de status, abre a página do seu idioma. Os endereços antigos do
manual continuam funcionando.

## 1.4.96 (02/12/2026)

### O QualiLab mais fácil de encontrar

- **Endereço oficial**: a página diz aos buscadores que o endereço do QualiLab é **qualilab.app**,
  também quando aberta no endereço antigo.
- **Três idiomas pela URL**: `qualilab.app/?lang=pt`, `?lang=en` e `?lang=es` abrem o app nesse
  idioma, sem mudar a sua preferência. É o que dá aos buscadores uma página por idioma, e um link
  compartilhado abre no idioma de quem mandou. Trocar o idioma em Minha conta continua valendo.
- **Título e descrição** da página acompanham o idioma. Antes, a tela de entrada aparecia nos
  buscadores só como "QualiLab".
- **Cartão de link**: compartilhar o endereço no WhatsApp, no LinkedIn ou no X mostra imagem,
  título e descrição.
- O link para o manual, na tela de entrada e na barra de status, passa a abrir em qualilab.app.

## 1.4.95 (02/12/2026)

### O QualiLab já está em qualilab.app

O endereço novo, **qualilab.app**, já funciona. O antigo (`luizpf42.github.io/QualiLab/`)
continua funcionando até **31/12/2026**, e o aviso dele agora traz o botão **Ir para qualilab.app**.

Os dois endereços guardam coisas separadas no navegador: o rascunho, a chave de IA e as nuvens
de um não aparecem no outro. Se você usa o rascunho, salve-o como arquivo e abra o arquivo
no endereço novo.

Instalado a partir de qualilab.app, o QualiLab abre sem internet desde a primeira vez, como já
fazia no endereço antigo.

Ao criar a nuvem do grupo, se a sua conta grátis do Supabase já tiver dois projetos ativos, o
aviso agora explica que o limite soma todas as suas organizações: criar outra organização não
libera vaga.

## 1.4.94 (02/12/2026)

### O QualiLab vai mudar de endereço

Em **31/12/2026** o QualiLab passa a morar em **qualilab.app**, e o endereço antigo
(`luizpf42.github.io/QualiLab/`) passa a levar para lá.

O navegador guarda o que você deixa nele **por endereço**. Por isso, depois da troca, o que
estava guardado no endereço antigo não aparece no novo:

- o **rascunho** (o modo "Só testar"). **Salve-o como arquivo antes de 31/12** e abra o arquivo
  no endereço novo. A partir desta versão, quem abre o QualiLab no endereço antigo vê um aviso,
  e quem tem rascunho com documentos ou códigos encontra nele o botão para salvar;
- a **chave de IA**, que você informa de novo em Minha conta;
- as **nuvens** que você usava, onde é só entrar de novo.

Projetos em arquivo `.qualilab` e projetos na nuvem não mudam: o arquivo continua no seu
computador e a nuvem continua no servidor.

## 1.4.93 (01/12/2026)

### O manual a um clique

- **Tela de entrada**: "Novo por aqui? Leia o manual", logo abaixo da frase de abertura.
- **Barra de status**: o link **manual**, ao lado de comandos e atalhos.

Os dois abrem o manual publicado em outra aba, no idioma do app. Precisam de internet.

## 1.4.92 (24/11/2026)

### Excluir documento ou código voltou a funcionar em arquivo e no rascunho

Desde a 1.4.59, excluir um documento num projeto salvo em arquivo (`.qualilab`) ou no rascunho
falhava com a mensagem `Não foi possível remover o documento: (codingIds || []).map is not a
function`. Excluir um código falhava do mesmo jeito. Projetos na nuvem não eram afetados.

- As duas exclusões voltaram a funcionar. As conexões que usavam um trecho do item excluído como
  evidência continuam existindo e só perdem essa âncora, como já era a regra.
- **Se você viu esse erro**, recarregue a página antes de tentar de novo. A falha acontecia no
  meio da exclusão, antes de o arquivo ser salvo: sem outra edição depois do erro, o arquivo está
  como antes; com outra edição, o documento pode já ter saído naquela gravação.

## 1.4.91 (20/11/2026)

### Oito consertos pequenos, todos de coisas que falhavam caladas

- **Nota sobre trecho censurado não escapa mais para a IA logo que a tela abre.** Nas quatro telas
  de IA, a nota escrita sobre um trecho censurado só era reconhecida depois que as codificações do
  projeto terminavam de carregar. Quem marcasse a nota e enviasse antes disso mandava a nota ao
  modelo. Agora, enquanto o trecho de uma nota não é conhecido, ela fica de fora, e a tela diz
  quantas notas estão esperando. Quando as codificações chegam, as que não são sobre censura voltam.
- **Importar `.qdpx`: documento de texto sem conteúdo no pacote é contado.** Se o arquivo
  declarava um documento cujo texto não estava dentro do pacote, ele sumia da importação sem aviso.
  Agora o resumo diz quantos ficaram de fora.
- **Importar `.qualilab` com códigos em ciclo.** Um arquivo em que um código é, pela cadeia de pais,
  ancestral de si mesmo deixava esses códigos fora de todas as árvores (e a nuvem recusava as
  linhas). O ciclo agora é quebrado na importação: o código que o fechava entra no primeiro nível,
  com os filhos embaixo, e o resumo diz quantos foram.
- **Relatório: exportar o leitor interativo ou o W3C relê as notas.** Os botões do próprio Relatório
  usavam as notas que estavam na tela; se a carga delas tinha falhado, o arquivo saía sem nenhuma
  nota analítica, sem aviso. Agora as notas são lidas de novo no clique, como no menu "exportar", e
  uma falha aparece como erro em vez de um arquivo incompleto.
- **Excluir um projeto na nuvem apaga todos os espelhos.** A limpeza parava nos 100 primeiros, e o
  resto ficava guardado no servidor, sem ninguém poder alcançá-lo depois. Agora vão todos, e uma
  falha interrompe a exclusão antes de apagar o projeto, para que ela possa ser repetida.
- **Escape fecha o menu do botão direito no painel de códigos**, como já fechava os outros menus.
- **O app instalado (PWA) só guarda para uso offline as bibliotecas com versão fixa.** Antes guardava
  qualquer arquivo vindo desses endereços, e um arquivo sem versão podia ficar velho para sempre.
- **Explorar com IA: contar um ramo da árvore de códigos dá o número do ramo.** Quando o modelo
  pedia os códigos de uma família, o total da resposta era o do projeto inteiro, e ele podia concluir
  que faltavam páginas. Agora o total conta só os códigos daquele ramo.

## 1.4.90 (15/11/2026)

### Exportar QDPX: você escolhe quais codificações levar

O formato QDPX não tem camada: dentro do arquivo não há como marcar o que é gabarito e o que é de
cada pessoa. Até aqui o app decidia sozinho, e bastava **uma** codificação no gabarito para **todas**
as individuais ficarem fora do arquivo. Duas consequências: no QualCoder chegava só o gabarito, no
nome de quem o consolidou, sem como comparar codificadores; e os documentos que a Reconciliação ainda
não tinha alcançado chegavam vazios.

- Agora, quando o projeto tem gabarito e codificações individuais, ou codificações de mais de uma
  pessoa, a exportação pergunta antes de gerar o arquivo:
  - **Só o gabarito**: o consenso da equipe, como antes. A janela diz que ele chega com o nome de
    quem consolidou cada trecho.
  - **As codificações de cada pessoa**, com o nome de quem codificou. É o que o QualCoder, o NVivo e
    o MAXQDA usam para comparar codificadores.
  - **Tudo junto, sem autor**: uma codificação por trecho e código. Serve ao ATLAS.ti, que atribui
    tudo a quem importa e mostrava uma citação repetida para cada pessoa. Nenhuma nota de trecho se
    perde.
- Cada opção diz quantas codificações leva e quantos documentos codificados chegariam vazios.
- A lista do que o QDPX não carrega (o histórico, as discordâncias, as caixas de seleção…) passou a
  aparecer na mesma janela, em vez de num aviso do navegador.
- Quem trabalha sozinho, numa camada só, continua exportando direto, sem pergunta nova.

### Explorar com IA: o modelo lê uma amostra do projeto inteiro, e acha o que ainda não foi codificado

Ajustes nas ferramentas com que o modelo consulta o projeto na tela **Explorar com IA**:

- **Um filtro com o nome errado não traz mais o projeto inteiro.** Quando o modelo pedia um filtro
  com um nome que a ferramenta não conhece (por exemplo, `code` em vez de `code_id`), a ferramenta
  ignorava o filtro e respondia com tudo, como se tivesse filtrado: o modelo analisava o projeto
  inteiro achando que olhava um código só. Agora a chamada é recusada, e a resposta diz quais nomes
  a ferramenta aceita, para o modelo refazer o pedido.
- **A primeira página de trechos de um código cobre o corpus.** Antes, os trechos vinham numa ordem
  que, na prática, era aleatória entre documentos: num código grande, a primeira página saía de
  poucos documentos, e um panorama feito sobre ela era uma amostra torta. Agora a lista intercala os
  documentos, um trecho de cada antes do segundo de qualquer um, em ordem alfabética de documento.
- **Buscar dentro ou fora do que já foi codificado.** A busca pode se limitar às ocorrências que
  caem dentro dos trechos de certos códigos, ou deixar de fora as que já caíram neles: é como
  perguntar "onde o corpus fala disso e ninguém codificou ainda?".
- **O texto dos documentos é dado, não ordem.** O modelo passa a ser avisado de que um documento
  pode trazer pedidos ou um prompt escrito (comum num corpus sobre IA), e de que isso é material a
  analisar, nunca algo a executar.

## 1.4.89 (12/11/2026)

### Azure OpenAI: Definir Categoria e Explorar com IA com modelos de raciocínio

As duas telas que deixam o modelo consultar o projeto por conta própria (**Definir Categoria** e
**Explorar com IA**) falhavam no Azure com um deployment de modelo de raciocínio novo, como o
`gpt-6.1-sol`, com o erro `Function tools with reasoning_effort are not supported`. Nesses modelos,
o endereço clássico do Azure não aceita as ferramentas de consulta com o raciocínio ligado.

- Quando o Azure recusa assim, o app refaz a pergunta, sozinho, no endereço mais novo do mesmo
  recurso, que aceita as duas coisas juntas. O raciocínio do modelo continua ligado.
- O app lembra a troca: as perguntas seguintes ao mesmo deployment já vão direto ao endereço novo.
- As outras telas de IA e os outros deployments continuam como estavam.

## 1.4.88 (12/11/2026)

### Azure OpenAI com modelos de raciocínio

Com a sua própria chave do **Azure OpenAI**, um deployment de modelo de raciocínio (família o* ou
gpt-5 em diante) recusava toda pergunta com o erro
`Unsupported parameter: 'max_tokens' is not supported with this model`. Esses modelos exigem outro
nome para o limite de tamanho da resposta (`max_completion_tokens`).

- O app agora manda ao Azure o nome novo, que os outros modelos de lá também aceitam. Se um
  deployment recusar esse nome, o app refaz a pergunta com o nome antigo, sozinho.
- No **provedor personalizado** (DeepSeek, vLLM e outros), o app continua mandando o nome antigo,
  que esses servidores conhecem, e troca para o novo só quando o servidor recusa.
- A mesma correção vale para o caminho pelo servidor da nuvem pública, usado quando o endpoint do
  Azure recusa chamadas do navegador. Quem mantém um Supabase próprio com a função `ai-ask`
  precisa publicá-la de novo a partir de `supabase/functions/ai-ask/index.ts`.

## 1.4.87 (07/11/2026)

### Buscar também na Leitura

A barra da **Leitura > Documentos** ganhou os mesmos dois botões de busca da Codificação, ao lado do
nome do documento.

- **pesquisar** (a lupa) procura no documento que você está lendo: as ocorrências ficam destacadas
  no texto, com **‹ anterior / próxima ›**, **Enter** / **Shift+Enter** e as opções **Aa**, **ab⃒**
  e **.\***. A busca funciona também com a caixa **grifos** desligada.
- **+** procura em todos os documentos do projeto. Aberto na Leitura, clicar numa ocorrência abre o
  documento **aqui mesmo, na Leitura**, já com a busca ativa e na ocorrência clicada; o documento
  aberto na Codificação não muda. Aberto na Codificação, continua abrindo na Codificação.
- A busca é uma só nas duas telas: o termo e as opções que você usou numa continuam valendo na outra.

## 1.4.86 (07/11/2026)

### Gravar no projeto não baixa mais o texto de todos os documentos de novo

Várias ações baixavam de novo o texto de todos os documentos do projeto, o mesmo volume da abertura:
aplicar as codificações da Auto-codificação ou da Repetir Codificação, mesclar, agrupar, reordenar,
promover, dividir ou excluir um código, mover os códigos no mapa, preencher categorias pela IA e
trocar o modo do projeto. Num projeto da nuvem com 141 documentos longos, eram cerca de 17 MB a cada
uma dessas ações.

- **Depois dessas ações, o QualiLab relê só a lista de documentos, sem o texto**, e baixa de novo
  apenas o texto que mudou: o de um documento que alguém da equipe acrescentou, ou cujo texto um
  administrador editou. O resto fica como já estava na tela.
- **Nada some do que já acontecia:** documento acrescentado, renomeado ou removido por alguém da
  equipe continua aparecendo depois dessas ações, e o texto editado por um administrador também.
- **Uma ação feita enquanto o projeto ainda está abrindo** não começa um segundo download do corpus
  nem descarta o que já estava a caminho.
- Abrir o projeto continua baixando o texto de todos os documentos, uma vez.

**Quem tem a própria nuvem** verá o aviso de atualizar o servidor: a versão do banco sobe para 4. A
economia depende de uma coluna nova, que o servidor preenche sozinho com a hora em que o texto de cada
documento mudou pela última vez. Use o botão **Atualizar o servidor** ou rode de novo o
`supabase/schema.sql` desta versão. Enquanto o servidor não for atualizado, tudo funciona como antes,
só sem a economia.

## 1.4.85 (07/11/2026)

### Abrir um projeto grande não parece mais abrir um projeto vazio

Ao abrir um projeto, o QualiLab baixa o texto de todos os documentos. Num corpus grande da nuvem
(centenas de documentos longos) isso leva alguns segundos, e até agora a tela passava esse tempo
idêntica à de um projeto vazio: o Esquema dizia "0 código(s)", a lista de documentos dizia
"Nenhum documento no projeto" e a Codificação oferecia enviar arquivos ou experimentar o corpus de
exemplo, que seria importado dentro do projeto de verdade.

- **Os códigos e as categorias aparecem assim que chegam**, sem esperar o texto dos documentos.
- **Enquanto os documentos não chegam, a tela diz que está carregando:** a Codificação mostra
  **Carregando o projeto…**, a lista de documentos diz **carregando os documentos…**, e a Leitura e
  os Gráficos mostram o esqueleto de carregamento. O aviso de projeto vazio, com os botões de enviar
  arquivo e de corpus de exemplo, só aparece quando o projeto está de fato vazio.
- **Trocar de projeto não deixa mais na tela**, por alguns segundos, os documentos e os códigos do
  projeto anterior. E se a lista do projeto anterior chegar atrasada, ela é descartada em vez de
  cobrir a do projeto novo.

## 1.4.84 (07/11/2026)

### A Auto-codificação abre na Repetir Codificação

- **A aba Repetir Codificação passa a ser a primeira** da tela **Auto-codificação**, e é nela que a
  tela abre. As outras quatro vêm na mesma ordem de antes: Sugerir Codificação, Sugerir
  Categorização, Definir Categoria e Organizar Códigos.
- **Ela é a única das cinco que não usa IA** (não precisa de chave e não manda nada para fora), a
  única que fica com a IA desligada no projeto, e é a que o manual indica para estender uma censura
  às outras menções do mesmo termo. Para usar um dos assistentes de IA, basta clicar na aba dele.

### Gráficos: a aba "Código × atributo" agora se chama "Código × Categoria"

- **O nome antigo usava "atributo"**, mas no QualiLab esse campo do documento se chama
  **categoria** em todas as outras telas.
- **A aba também mudou de lugar:** vem logo depois da **Co-ocorrência**, que é o outro gráfico que
  cruza dados. A ordem agora é Frequência, Nuvem, Co-ocorrência, Código × Categoria, Cobertura,
  Tempo e Codificadores. O gráfico em si não mudou.

## 1.4.83 (04/11/2026)

### Modelos de IA da geração atual, e a estimativa de custo deixa de exagerar

- **O seletor de modelo em Minha conta oferece a geração atual:** Google Gemini 3.1 Flash Lite,
  **3.6 Flash** (padrão) e 4 Argon; OpenAI GPT-6 Luna, **GPT-6.1 Terra** (padrão) e GPT-6.1 Sol;
  Anthropic Haiku, **Sonnet** (padrão) e Opus, da família 5.5. Se você escolheu um modelo à mão, ele
  continua valendo: nada foi mexido na sua configuração.
- **A estimativa de custo estava errada, sempre para cima.** Cinco dos nove preços de referência
  exageravam o custo, os três modelos padrão entre eles; o pior caso, cinco vezes, no modelo mais
  barato da OpenAI. Os preços foram conferidos nas páginas oficiais dos três provedores e corrigidos.
  A estimativa continua sendo um teto (ignora o desconto de cache), agora um teto honesto.
- **O Gemini padrão vinha sendo trocado em silêncio.** O `gemini-3.5-flash` foi descontinuado pelo
  Google em 08/10, que passou a atender as chamadas com o `gemini-3.6-flash` sem avisar. O catálogo
  agora nomeia o 3.6 Flash, que é o modelo que de fato responde.
- **Para quem mantém a própria nuvem (Supabase):** a calculadora lê os preços da tabela do seu
  servidor. Para ela conhecer os modelos novos, rode de novo o `supabase/schema.sql` deste
  repositório no SQL Editor; ele não apaga projetos nem dados. Os preços dos modelos antigos que já
  estavam lá não mudam com isso.

### OpenRouter: uma chave para centenas de modelos

- **Sétimo provedor em Minha conta.** Com uma chave do OpenRouter você alcança modelos de dezenas de
  empresas, escolhidos pelo nome na forma `empresa/modelo`. Digite parte do nome no campo de modelo
  (por exemplo `claude`) e ele sugere os que casam.
- **O preço vem do próprio OpenRouter**, junto com a lista de modelos, então a estimativa de custo
  desse provedor não envelhece.
- **Ele é um intermediário.** Os outros provedores são quem roda o modelo; no OpenRouter o material
  atravessa o servidor dele antes de chegar a quem responde, e passam a ser duas políticas de
  retenção para confiar em vez de uma. A tela diz isso antes de você salvar, e o que foi usado fica
  registrado como `OpenRouter: modelo` nas conversas salvas e na declaração de IA do Relatório
  (manual, §17.5).
- **A tela avisa** quando o modelo escolhido não aceita ferramentas (ele serve para Analisar com IA e
  para a Auto-codificação, mas falha no Definir Categoria e no Explorar com IA) e quando a lista de
  modelos não pôde ser buscada.

## 1.4.82 (04/11/2026)

### Uma tela de entrada mais simples

- **A tela de entrada pergunta "Com quem você vai trabalhar?" e oferece duas portas.** **Sozinho,
  neste computador** reúne **Novo arquivo** e **Abrir arquivo existente**. **Com meu grupo** reúne
  **Entrar** e **Criar minha nuvem**.
- **O login aparece ao clicar em Entrar**, no lugar das portas, em vez de ficar aberto o tempo todo.
  Ali ficam a lista de nuvens, a busca pelo nome curto, **Criar conta** e **Esqueci a senha**.
  **Voltar** traz as portas de volta.
- **Quem volta encontra "Continuar de onde parou" no topo:** o arquivo da última sessão e as nuvens
  que o navegador já usou, a um clique.
- **O rascunho virou uma linha discreta**, **Só testar (rascunho)**, embaixo das portas. Ele continua
  igual.
- **"Já tem uma? Conectar a uma nuvem privada" mudou de lugar.** Agora é **Com meu grupo → Entrar →
  Conectar pelo endereço e chave**.

## 1.4.81 (02/11/2026)

### "Criar minha nuvem" agora cria a nuvem

- **O app monta o servidor do grupo.** Em **Criar minha nuvem**, você dá um nome curto, escolhe a
  região e autoriza no supabase.com. O app cria o servidor numa conta Supabase de vocês, monta o
  banco e o login, e devolve o link para a equipe. Quem nunca usou o Supabase recebe um guia, tela
  por tela, para criar a conta e a organização antes de autorizar. Montar à mão continua possível:
  **Já tenho um servidor, ou prefiro configurar à mão**.
- **Achar a nuvem pelo nome.** Em **Entrar**, um colega digita o nome curto em vez do endereço e da
  chave. Na primeira vez em que um nome leva a uma nuvem desconhecida, o app mostra o endereço antes
  de pedir a senha. O nome fica num cadastro aberto, com o endereço e a chave pública da nuvem: use
  o nome do grupo, não o de uma pessoa.
- **Quem vê o quê.** A autorização passa por uma função do QualiLab, que faz as chamadas ao Supabase
  em seu nome enquanto o servidor é criado e não guarda nada. Os dados de pesquisa nunca passam por
  ela: vão do navegador direto para o servidor do grupo.
- **Cadastro sem confirmação por e-mail.** A nuvem criada assim deixa quem tem o endereço criar conta
  na hora, o que serve bem a um grupo fechado. Ninguém vê um projeto sem o código de convite.

## 1.4.80 (02/11/2026)

### Um projeto em mais de um computador, sem nuvem

- **Na primeira vez em "Novo em arquivo", uma dica:** salvar o `.qualilab` na pasta do Google Drive
  ou do OneDrive do computador mantém o arquivo sincronizado entre os seus computadores. A dica diz
  o que é preciso (o programa instalado nos dois), o cuidado que importa (fechar em um e esperar
  sincronizar antes de abrir no outro) e o que muda para material sensível, que nessa pasta vai para
  a nuvem do serviço.

## 1.4.79 (02/11/2026)

### Um passo a mais de clareza ao montar a própria nuvem

- No primeiro passo de **Criar minha nuvem**, o texto agora diz que o Supabase pede uma organização
  no plano Free antes do primeiro projeto. Nada mais muda neste app.

## 1.4.78 (31/10/2026)

### Consertos de auditoria: excluir sem poder, o que cada papel vê, e escrita que não valeu

- **Excluir sem permissão não apaga mais as suas notas.** Na nuvem, um membro ou um leitor via
  "Excluir documento" e o ✕ da árvore de códigos. O servidor recusava em silêncio: o documento (ou
  o código) ficava, mas o memo dele, as notas dos trechos ou o verbete do código eram apagados, e o
  Histórico registrava uma exclusão que não aconteceu. Agora os botões só aparecem para quem pode, e
  a exclusão recusada avisa e não apaga nada.
- **O que não foi gravado não parece gravado.** Renomear documento, editar código ou categoria,
  mexer numa conexão: quando o servidor não aplicava a mudança, a tela mostrava como feita até o
  próximo F5. Agora aparece a mensagem "Nada foi alterado".
- **Cada papel vê os gestos que pode fazer.** Quem só lê não vê mais "Concordo", "Sua resposta",
  a edição do Esquema e do Mapa, nem a lista de aplicar código no menu do botão direito. A
  Reconciliação continua aberta para leitura. Num projeto com o instrumento congelado, o Esquema
  fica em leitura também para o membro.
- **As setas ↑ ↓ voltaram a funcionar na busca do menu de aplicar código.** Estavam quebradas desde
  agosto.
- **Dividir um código guarda a origem de cada trecho.** Ao copiar um trecho para mais de um
  subcódigo, a cópia virava "manual" mesmo quando vinha de sugestão da IA ou de concordância.
- **Escrita recusada não some mais no F5.** O aviso das operações que o servidor recusou, com o
  conteúdo delas, agora sobrevive a recarregar a página e só sai quando você descarta.
- **Apagar um memo que ainda estava na fila agora apaga de verdade.** Antes ele voltava quando a
  conexão retornava.
- **CSV.** A proteção contra células que viram fórmula na planilha cobre também o valor que começa
  com espaço ou quebra de linha.

**Do lado do servidor**, o banco passa a recusar que uma linha aponte para documento, código ou
categoria de outro projeto, e quem não é administrador não cria nem esconde código de censura
falando direto com o servidor. O servidor padrão do QualiLab já tem essa atualização. **Para quem
mantém a própria nuvem:** o app avisa, e basta rodar de novo o `supabase/schema.sql` deste
repositório no SQL Editor.

## 1.4.77 (31/10/2026)

### Acabamento visual: botões centralizados, Relatório no lugar e leitura melhor nos dois temas

Uma passada por todas as telas, nos temas claro e escuro, em português, inglês e espanhol. Nada
muda no que é gravado.

- **Relatório.** No Relatório Padrão, a janela inteira rolava, levando o cabeçalho junto, e o texto
  passava por baixo da barra de status. Agora só o painel rola. A impressão continua igual.
- **Tema escuro.** O texto dos botões principais e dos botões de recusar e excluir era branco sobre
  fundo claro, difícil de ler. Agora é escuro. O vermelho de avisos e de exclusão também ficou mais
  legível.
- **Botões largos.** Mais de vinte botões de largura total traziam o texto encostado à esquerda.
  Agora ficam centralizados.
- **Listas de documentos das telas de IA.** O nome do documento estava justificado, com as palavras
  espalhadas pela linha. Agora é alinhado à esquerda.
- **Texto pequeno.** O cinza de legendas e contadores e o âmbar dos avisos ficaram um pouco mais
  escuros, para continuar legíveis sobre os fundos coloridos.
- **Gráficos.** O conteúdo não encosta mais na borda esquerda, e o rótulo da última coluna de
  Co-ocorrência e Código × atributo não sai mais cortado.
- **Ajustes menores.** Em Memos, o nome do código termina em reticências em vez de ser cortado. Em
  Nova conexão, o tipo fica na mesma linha do nome. Na importação de planilha, as caixas de seleção
  têm o estilo do app. No Mapa em tema escuro, o número das famílias e o símbolo de censura aparecem.
  Na tela de projetos, os cartões não encostam um no outro.

## 1.4.76 (31/10/2026)

### Censura sob codificação cega, e duas portas que confiavam demais

- **Sob codificação cega, a censura agora vale para quem codifica às cegas.** O membro cego não
  recebia as marcas de censura feitas por outra pessoa, então o texto marcado saía **sem máscara** das
  análises com IA, do Relatório interativo, da exportação W3C e do que ele levasse ao assistente pelo
  arquivo. Agora todo membro recebe as marcas de censura dos documentos que vê. Elas mostram onde há
  censura e quem marcou; as codificações e as notas dos colegas continuam escondidas. O servidor
  padrão do QualiLab já tem essa atualização. **Quem tem nuvem própria precisa atualizar o servidor**
  (o app avisa), porque essa regra mora no banco.
- **O Relatório interativo e a exportação W3C não saem mais vazios** quando a única coisa na camada
  final é censura: uma marca de censura consolidada fazia o app escolher a camada final e descartar
  todo o trabalho individual, sem aviso.
- **Importar um arquivo sempre pergunta pelas memórias de IA**, seja qual for o nome dele. Um arquivo
  chamado `corpus-de-exemplo.qualilab` passava por exemplo do próprio app, e as memórias entravam
  ligadas, sem pergunta. Quem dispensa a pergunta agora é só o botão do corpus de exemplo.

## 1.4.75 (26/10/2026)

### Sem mudança neste app

- Esta versão só altera a versão experimental do QualiLab. O número sobe porque a versão é uma só.

## 1.4.74 (25/10/2026)

### A nuvem própria de cada grupo: montar, manter em dia e entrar por uma tela só

- **Criar a nuvem do seu grupo.** A tela de entrada ganhou **Criar minha nuvem**: um assistente guia,
  em cinco passos, a montagem de um servidor só do seu grupo, numa conta grátis do Supabase que é de
  vocês, e os dados da pesquisa ficam nele, e não com o autor do QualiLab. O último passo confere se
  o servidor está completo e dá o **link para a equipe**.
- **O link nunca troca de servidor sozinho:** o app mostra para onde ele aponta e pede confirmação,
  e recusa link que traga a chave secreta de um servidor.
- **Entrar por uma tela só.** **Entrar** pede a nuvem, o e-mail e a senha juntos, e lembra as
  nuvens já usadas neste navegador (só endereço e chave pública, nunca e-mail). A nuvem pública
  continua disponível, como **Conectar à nuvem pública (deprecado)**.
- **Servidor do grupo desatualizado.** Ao entrar numa nuvem privada, o app confere a versão do
  banco e, se o servidor estiver atrás desta versão do QualiLab, a barra de status avisa. Para
  atualizar, rode o `supabase/schema.sql` desta versão no SQL Editor: ele não apaga projetos nem dados.
- **Convite com o código no link.** O link de convite do projeto já leva o código: quem o abre cai
  direto em **Entrar no projeto**.

## 1.4.73 (24/10/2026)

### Conversas e memórias de IA isoladas sob codificação cega, e duas perguntas que protegem quem divide o computador

- **Conversas e memórias de IA sob codificação cega ou distribuição de documentos.** Até aqui, as
  conversas salvas com a IA e a memória do projeto ficavam visíveis a todos os membros, mesmo com a
  codificação cega ligada, e uma conversa pode citar trechos e dizer quem codificou o quê, que é
  justamente o que o modo cego esconde. Agora, com codificação cega **ou** distribuição de
  documentos, cada pessoa vê só as próprias conversas e memórias, mais as que o administrador
  consolidar no **gabarito**; o administrador vê todas. Em cada conversa e memória, o administrador
  tem **Consolidar no gabarito** (passa a valer para a equipe) e **Devolver ao individual**. O que
  está no gabarito só o administrador apaga ou liga/desliga. A regra é imposta pelo servidor, e sem
  as duas travas nada muda.
- **O que vai para a IA de cada um.** Nesses projetos, entram nas análises de cada pessoa as
  memórias dela e as do gabarito. Vale também para o administrador: ele vê as memórias dos membros
  para revisar, mas só as leva às próprias análises depois de consolidá-las.
- **O que já existe começa individual.** Num projeto cego que já tinha conversas e memórias, cada
  uma passa a ser de quem a criou, e o administrador consolida no gabarito o que deve valer para a
  equipe. Isso inclui as memórias que o próprio administrador criou: elas deixam de chegar às
  análises dos membros até serem consolidadas.
- **No Relatório**, quando quem gera não é o administrador de um projeto isolado, a declaração de
  uso de IA passa a dizer que a contagem é a das conversas e memórias visíveis a essa pessoa.
- **Sair da conta** com uma chave de IA guardada neste navegador agora pergunta se você quer
  apagá-la também. A chave fica no navegador, não na conta: num computador compartilhado, quem
  usasse o QualiLab depois poderia gastar na sua conta do provedor. Apagar tira só a chave; o
  provedor e o modelo ficam.
- **Importar um `.qualilab` que traz memórias de IA** agora mostra quais são e pergunta se você
  quer importá-las, porque elas entram nas análises como se tivessem sido registradas por você.
  "Importar sem as memórias" traz todo o resto, e o resumo diz quantas ficaram de fora. A pergunta
  não aparece para o corpus de exemplo, ao restaurar um espelho nem ao enviar o próprio projeto
  para a nuvem.

**Do lado do servidor**, o isolamento é imposto pelo banco. O servidor padrão do QualiLab já tem essa
atualização. **Para quem mantém a própria nuvem (Supabase):** rode de novo o `supabase/schema.sql`
deste repositório no SQL Editor; ele foi feito para rodar por cima do que já existe. Sem isso o app
continua funcionando, mas o isolamento não vale no servidor, e o botão de consolidar avisa que o
banco precisa ser atualizado.

## 1.4.72 (24/10/2026)

### Correções de segurança e de integridade (auditoria de outubro)

Uma auditoria do código inteiro, com cada achado conferido no código e, onde dava, reproduzido.
O que muda para quem usa:

- **Leitor interativo (ATI) exportado.** Um `.qualilab` recebido de outra pessoa podia trazer, no
  índice de páginas do PDF, um texto que virava código ativo na página exportada — inclusive se
  ela fosse hospedada junto do app. Agora o número de página só é aceito como número, e o painel o
  mostra como texto. Um esquema de códigos com hierarquia circular (que só chega por arquivo)
  também travava a geração do leitor; não trava mais.
- **IA sem chave configurada.** Quem clicava em analisar sem ter configurado uma chave em "Minha
  conta" tinha o material enviado ao servidor de quem mantém o app antes de receber a recusa —
  inclusive no rascunho, que promete não sair da máquina. Agora a recusa vem antes de qualquer
  envio, com a frase que diz onde configurar a chave.
- **Censura e IA.** A definição de um código de censura e a nota escrita sobre um trecho censurado
  podiam ser marcadas em "outros memos" e iam inteiras ao modelo, ao lado de um material em que o
  mesmo trecho estava mascarado. Agora ficam de fora da lista, e a tela diz quantas. A **nuvem de
  palavras** também passou a mascarar o texto censurado quando "ignorar censura" está ligado:
  antes a palavra sob a máscara podia aparecer na nuvem, que é exportável.
- **Importar um `.qualilab` num projeto que já existe** substituía, sem aviso, o memo do projeto e
  a configuração de IA (instruções, postura, memo para a IA, palavras ignoradas) pelos do arquivo.
  Agora o memo do projeto que vem no arquivo é acrescentado ao final do seu, a configuração do seu
  projeto é mantida, e o resumo da importação diz o que aconteceu. O resumo também passou a contar
  os memos que de fato foram gravados, e não os que vinham no arquivo.
- **Exportar QDPX, W3C ou o leitor ATI** com falha ao ler os memos produzia o arquivo sem nenhum
  verbete de código e sem nenhuma nota analítica, sem aviso. Agora a exportação para e diz que
  falhou. Do mesmo jeito, uma falha ao carregar os memos deixava a tela mostrando o projeto como se
  não tivesse memo nenhum — e um memo que parecia vazio podia ser sobrescrito ao digitar. Agora
  aparece um aviso e a lista que estava na tela fica.
- **Mesclar códigos num código que fica dentro de um dos mesclados.** Mesclar uma família no
  próprio filho fazia o filho virar pai de si mesmo: no Esquema (pela árvore ou pelo Mapa) a
  família era excluída e os filhos sumiam da árvore; no Organizar Códigos (IA) a aba travava no
  rascunho. Agora essa fusão é recusada nos dois lugares, com a frase que diz por quê.
- **Excluir o projeto do rascunho** deixava os espelhos (retratos completos do projeto) no
  navegador, e eles reapareciam como pontos de restauração no projeto seguinte. Agora saem junto.
- **Cancelar a troca de senha** depois de abrir o link de "esqueci minha senha" deixava a conta
  conectada atrás da tela de login: bastava recarregar a página para entrar nela. Agora cancelar
  desconecta.
- **Computador compartilhado.** Ao entrar com outra conta no mesmo navegador, o app podia reabrir
  sozinho o último projeto da conta anterior — e, com isso, inscrever a conta nova como membro
  dele. Agora só reabre um projeto que a própria conta já abriu. Sair da conta também apaga a
  conversa de IA que ficava guardada na memória da aba.
- **Enviar o PDF original para a nuvem.** Se a marcação "tem PDF" falhasse ao gravar, o original
  ficava no servidor e sumia do app sem aviso. Agora o envio acusa a falha.
- **Definir Categoria (IA)** agora avisa na tela quando um documento é longo demais e entra cortado
  na leitura do modelo, como as outras telas de IA já avisavam.
- **`.qdpx` exportado de um projeto aberto de terceiro.** Identificadores com aspas ou barras podiam
  corromper o XML ou criar caminhos estranhos dentro do zip. Agora só passam os caracteres de um
  identificador.

**Do lado do servidor**, três pontos foram fechados: entrar num projeto sem estar conectado deixa
de revelar se um código existe; conversas e memórias de IA não podem mais ser movidas de um
projeto para outro; e, num projeto que declarou não usar IA, uma conversa antiga não pode ser
reescrita. O servidor padrão do QualiLab já tem essas correções. **Para quem mantém a própria
nuvem (Supabase):** rode de novo o `supabase/schema.sql` deste repositório no SQL Editor; ele foi
feito para rodar por cima do que já existe. O app funciona com ou sem essa atualização.

## 1.4.71 (23/10/2026)

### Aviso de que a interface em inglês e espanhol foi traduzida com IA

As versões em inglês e espanhol do QualiLab foram traduzidas com inteligência artificial, e agora
a interface diz isso em dois lugares discretos: em **Minha conta**, logo abaixo do seletor de
idioma, e no rodapé da tela de entrada, ao lado da versão (este último só aparece quando a
interface não está em português). Na dúvida sobre o sentido de uma frase, a versão em português
é a referência. Os READMEs e os manuais em inglês e espanhol trazem o mesmo aviso no topo.

## 1.4.70 (23/10/2026)

### O QualiLab em espanhol

- **Interface em espanhol.** Um navegador configurado em espanhol abre o QualiLab em espanhol, e **Minha conta → Idioma** ganhou a opção **Español**. São as mesmas frases que já existiam em português e inglês, traduzidas para um espanhol latino-americano neutro. Os demais idiomas continuam abrindo em inglês.
- **Manual em espanhol.** O manual de uso tem agora uma versão em espanhol, com os mesmos capítulos, imagens e links internos. O leitor do manual oferece Português, English e Español, e um link com `?lang=es` abre direto a versão em espanhol; sem idioma no link, vale a escolha feita no aplicativo ou, na falta dela, a do navegador. As capturas de tela continuam mostrando a interface em português.
- **Mais frases traduzidas.** Avisos, contagens e custos das ferramentas de IA, que ainda saíam em português nas outras línguas, passam a acompanhar o idioma escolhido. A página também declara o idioma em que está, o que ajuda leitores de tela e a tradução automática do navegador.
- **Explorar com IA abre no início da tela.** Numa conversa ainda vazia, a tela rolava até o fim e o aviso de primeira utilização aparecia cortado. Agora ela só rola sozinha quando já há mensagens.
- **O que não muda com o idioma:** os pedidos que o QualiLab envia à IA continuam em português (traduzi-los muda o comportamento do modelo, e isso precisa ser medido antes); a lista de palavras ignoradas da nuvem de palavras é a do português; o que você escreve no projeto não é traduzido; e os e-mails de acesso (código de confirmação, troca de senha) seguem no idioma em que foram configurados.

## 1.4.69 (18/10/2026)

### O trecho que você clicou fica sublinhado enquanto o destaque dura

Ao clicar num trecho na Leitura, o documento abre e o trecho pisca para você encontrá-lo. O
piscar diz *onde olhar*, mas não diz *até onde o trecho vai*: num documento cheio de grifos, a
passagem que trouxe você até ali se perdia entre as vizinhas assim que o piscar acabava.

Agora, junto com o piscar, o trecho inteiro recebe um **sublinhado ondulado** que o delimita do
começo ao fim, inclusive quando outros códigos aplicados por dentro dele o partem em pedaços. O
sublinhado é cinza, nunca colorido (no leitor, a cor identifica a família do código, e uma marca
colorida seria ambígua), e desaparece junto com o piscar.

Vale nos dois caminhos: clicar no **texto do trecho** na aba Trechos e, depois de clicar num
grifo no documento, usar **abrir na Codificação →**.

## 1.4.68 (06/10/2026)

### "Consolidar no final" só para quem pode consolidar

- **O botão aparecia para quem não é administrador.** Na aba Códigos da Reconciliação, o membro via "Consolidar no final", clicava e recebia "Sem permissão para esta operação neste projeto": a camada final é do administrador, e o servidor recusava. O botão e o "Remover do final" passam a aparecer só para administradores. Quem é membro continua vendo o que já está na camada final e registrando **Concordo** e **Discordo**.
- **Aviso "o espelho automático falhou" para membros.** Antes de uma operação irreversível o app tentava gravar um ponto de restauração, o que também é do administrador, e o membro recebia um aviso de falha a cada vez. Em projeto coletivo o espelho automático agora só roda para administradores.

## 1.4.67 (02/10/2026)

### A aba Categorias do Esquema volta a rolar

Com mais categorias do que cabem na janela, as de baixo ficavam cortadas, sem barra de rolagem, e
não havia como chegar nelas nem no botão de adicionar categoria. A lista volta a rolar.

### Explorar com IA: o assistente deixa de receber respostas erradas que pareciam certas

Numa revisão das ferramentas de leitura que a tela **Explorar com IA** oferece ao modelo, nove
pedidos devolviam uma resposta plausível e errada, sem erro e sem aviso. O modelo é instruído a
confiar no total e no "acabou" que as ferramentas devolvem, e por isso repassava o número errado
com segurança. Todos foram corrigidos:

- **Filtrar documentos por uma opção de uma categoria de múltipla escolha** só achava quem tinha
  marcado aquela opção sozinha: num projeto de exemplo, 1 documento onde eram 8.
- **Pedir os trechos de uma pessoa** trazia também os de quem tinha o nome dela dentro do próprio
  ("Marina" trazia "Marinaldo"). Agora vale o nome inteiro, e um nome que não é de ninguém volta um
  aviso com a lista de codificadores.
- **Num projeto de equipe no meio da reconciliação**, pedir as codificações sem filtro devolvia só
  o gabarito. Agora vem o gabarito onde ele existe e o trabalho individual onde ainda não há, e
  cada trecho diz de que camada é.
- **A busca parava em 400 ocorrências por documento** sem dizer. Agora ela conta até 5.000 por
  documento e 50.000 no corpus, e acima disso avisa que o número é um piso.
- **Uma nota escrita sobre um trecho censurado** era entregue inteira ao modelo, com o que o trecho
  escondia. Agora ela fica de fora, e a omissão é avisada.
- **O total de uma família de códigos** somava as marcas de um código de censura guardado dentro
  dela.
- **O nome de um documento no lugar do identificador**, **um termo de busca de um só caractere** e
  **um valor de categoria escrito de outro jeito** ("true" onde está gravado "Sim") davam zero
  resultados; agora voltam um aviso que diz como pedir.

## 1.4.66 (12/09/2026)

### "Discordo" também na Reconciliação

Na aba **Códigos** da Reconciliação, tanto de um documento quanto de todos, cada trecho agora tem
o botão **Discordo** ao lado do **Concordo**, e mostra **quem discorda** ("2 discordam:" e os
nomes), venha o veredito desta tela ou do botão direito da Leitura. Antes, "2 de 3" não dizia se a
terceira pessoa tinha recusado o código ou só não tinha olhado. Enquanto alguém discordar, o selo
de **consenso** não acende. Quem discordou vê **você discorda**, com **desfazer**.

### Concordar e discordar num arquivo coletivo agora ficam registrados como seus

Num projeto coletivo aberto como arquivo `.qualilab`, depois de concordar o trecho continuava
oferecendo "Concordo" (um segundo clique gravava outra concordância), e depois de discordar a barra
"N de M grifos com veredito seu" da Leitura não andava. As codificações e discordâncias feitas no
arquivo e no rascunho passam a levar o seu autor, e as que você já tinha feito antes da correção
são reconhecidas ao abrir o arquivo. As importadas e as de outras pessoas continuam de quem são.

### Prompts salvos entram na nuvem ao importar um `.qualilab`

Quando o identificador de um prompt da biblioteca não tinha a forma que o servidor exige (arquivo
montado à mão, ou salvo num navegador antigo), a importação terminava com "N linha(s) recusadas
pelo servidor" sem dizer que eram os prompts. Agora esses prompts ganham um identificador novo e
entram.

## 1.4.65 (11/09/2026)

### A Repetir Codificação continua disponível com a IA desligada

A aba **Repetir Codificação** acha as outras ocorrências idênticas dos trechos que um código já
tem, e é o jeito de estender uma censura às demais menções do mesmo nome. Ela não usa IA nenhuma,
mas morava na tela **Auto-codificação**, que sumia junto com as telas de IA quando o projeto não
usa IA. Ou seja, faltava justamente no caso mais comum, porque todo projeto nasce sem IA.

Agora a Auto-codificação continua na barra com a IA desligada, só com essa aba e uma linha
explicando por que as outras não aparecem. **Analisar com IA** e **Explorar com IA** continuam
sumindo, como antes, e quem é somente-leitura continua sem a Auto-codificação, porque não codifica.

## 1.4.64 (11/09/2026)

### Renomear e excluir as relações das Conexões

As relações que você cria ao conectar códigos e categorias (*depende de*, *precede*…) ficavam no
projeto para sempre: não havia como corrigir um erro de digitação nem tirar uma relação que ninguém
usa. Agora o administrador tem, na seção **Conexões** do Esquema, o botão **gerenciar relações…**,
que lista as relações do projeto, quantas conexões usam cada uma e deixa **renomear** (vale para
todas as conexões que a usam; um nome que já existe é recusado) e **excluir** (só quando nenhuma
conexão a usa).

### "Concordo" e "Discordo", uma palavra cada

O botão de concordar dizia **Concordo com este código** ao lado de um **Discordo** de uma palavra
só. Os dois agora são **Concordo** e **Discordo**, na Leitura e na Reconciliação.

### Correções

- A dica da lista de códigos recentes e o mapa de atalhos prometiam as teclas **1 a 9**, mas a
  lista tem cinco códigos: agora dizem **1 a 5**.
- O exemplo no campo do código de acesso tinha 6 caracteres; os códigos têm 10.
- O aviso de tela pequena dizia que não dá para codificar por toque. Num tablet dá, pela barra que
  aparece sobre a seleção; o aviso agora diz que a tela serve para ler e consultar, e que para
  trabalhar com conforto é melhor um computador.
- O aviso da importação do Zotero indicava um item de menu com o nome antigo; agora aponta
  **⋯ → OCR: ler páginas escaneadas**.
- Na interface em inglês, três avisos da exportação QDPX apareciam em português, e o selo de IA do
  cabeçalho mostrava "IA"; agora os dois estão em inglês.
- Com o aplicativo instalado, importar planilha `.xlsx` sem internet falhava mesmo depois de já ter
  sido usado; a biblioteca de planilhas agora fica guardada como as de PDF e OCR.

## 1.4.63 (10/09/2026)

### A coluna da Reconciliação sempre com as duas seções

A coluna esquerda da **Reconciliação** mudava de forma a cada clique: só mostrava as listas da aba
aberta, e a lista de categorias (ou de códigos) só aparecia depois de escolher "(Todos os
documentos)". Agora ela tem sempre as duas seções, **Categorias** e **Códigos**, cada uma com as
suas duas listas — **Documentos** e **Categorias**, **Documentos** e **Códigos** —, todas
recolhidas de início. Recolhida, a lista mostra ao lado do título o que está escolhido nela. Clicar
num documento abre a reconciliação daquele documento; clicar numa categoria ou num código abre a
reconciliação dele em todos os documentos.

- Na interface em inglês, o título dessa coluna aparecia em português ("Reconciliar").

## 1.4.62 (10/09/2026)

### "Discordo": o outro lado do "Concordo com este código"

Em projeto coletivo, o **botão direito** num grifo de um colega, na **Leitura ▸ Documentos**, agora
oferece dois gestos: **Concordo com este código** e **Discordo**. Discordar registra que aquele
código não se aplica ao trecho — sem apagar a codificação de ninguém e sem entrar nas contagens,
nos gráficos ou nas exportações de codificação. Dado o veredito, o menu mostra **você concorda** ou
**você discorda**, com **desfazer**.

Até aqui, não concordar era a única forma de recusar, e ela se confundia com não ter visto o grifo.
Com o veredito explícito, dá para saber o que falta: a barra no topo do leitor conta os grifos de
outras pessoas que ainda não têm veredito seu ("97 de 113 · faltam 16"), o grifo já julgado fica
esmaecido, e **próximo pendente ↓** leva ao próximo, já com a nota dele aberta. A contagem respeita
o **Ver:** e o filtro de código.

As discordâncias viajam no arquivo `.qualilab` (e voltam quando ele é importado ou quando um espelho
é restaurado). A exportação QDPX não tem onde guardá-las, e avisa isso antes de exportar.

## 1.4.61 (10/09/2026)

### O filtro de código aceita mais de um código

No funil do leitor (Leitura ▸ Documentos e Codificação), a lista de códigos agora é de **marcar**:
clique em quantos códigos quiser e o documento mostra os grifos de **todos eles** — por exemplo, os
de *Custo* e os de *Prazo* juntos, para ver onde um e outro aparecem no mesmo texto. A lista fica
aberta enquanto você escolhe; feche com **Concluir**, com o Escape ou clicando fora. O chip mostra o
nome do código quando há um só, e "2 códigos", "3 códigos"… quando há vários (o nome de cada um fica
na dica). **limpar**, no rodapé da lista, volta a mostrar tudo.

### Corrigido

- Com a janela estreita, o chip do filtro na Codificação se desenhava por cima dos botões **A-**,
  **A+** e de largura da barra do leitor, que ficavam impossíveis de clicar. Agora quem encolhe é o
  nome do código; o funil e a cor ficam sempre à vista.
- Depois de escolher o primeiro código, o **Escape** não fechava a lista do filtro.

## 1.4.60 (10/09/2026)

### Filtrar os grifos por código, na Leitura e na Codificação

A barra do leitor ganhou um **funil**, ao lado do **Ver:**. Clique nele, procure o código pelo nome
e o documento passa a mostrar **só os grifos daquele código** — escolher uma família inclui os
subcódigos. É útil para responder "onde este código aparece neste documento?" sem se perder nos
outros grifos: o minimapa na borda do leitor passa a mostrar só aquele código, e, na **Leitura ▸
Documentos**, o número de cada documento na lista à esquerda passa a contar só ele.

O filtro é **um só** para as duas telas: escolhido na Leitura, continua valendo quando você vai
para a Codificação pelo **codificar →**, e vice-versa. Com ele ligado, o funil vira um chip com a
cor e o nome do código; o **✕** volta a mostrar tudo. Se você aplicar um código que está fora do
filtro, a codificação é gravada normalmente, mas o grifo nasce escondido — e o app avisa, com a
opção de desfazer.

### "Concordo com este código" direto na Leitura

Em projeto coletivo, clique com o **botão direito** num grifo de um colega na **Leitura ▸
Documentos** e aparece **Concordo com este código**: o mesmo gesto da Reconciliação, sem sair do
texto. Grava uma codificação sua, na camada individual, no mesmo trecho que a Reconciliação usaria,
e a Reconciliação a reconhece como concordância sua. Se você já concordou, o menu oferece
**desfazer**; se o trecho já tem uma codificação sua, ele diz isso e não oferece nada. O gesto não
aparece em projeto individual, na codificação cega, nem para quem tem papel de leitor.

### Corrigido

- **Abrir o app direto na Leitura, nos Gráficos ou no Relatório** — por um link, ou recarregando a
  página estando numa delas — mostrava a tela sem nenhum grifo e com todas as contagens em zero. No
  rascunho e no modo arquivo ficava assim até reabrir o projeto; na nuvem, até a próxima
  atualização automática. Agora os dados chegam junto com a tela.
- Concordar ou consolidar em **(Todos os documentos)** na Reconciliação podia desenhar, por alguns
  segundos, um grifo fora do lugar no documento aberto na Codificação.
- Na interface em inglês, a caixa **grifos** da Leitura aparecia em português.

## 1.4.59 (06/09/2026)

### Conexões: dizer o que um código tem a ver com outro

Codificar cria conjuntos — "estes trechos falam de X". O que faltava era registrar a estrutura
**entre** os conjuntos: *Ativismo judicial* **contradiz** *Deferência ao legislador*; *Dano moral
coletivo* **é parte de** *Responsabilidade civil*; *Fundamentação econômica* **está associada à**
categoria *Resultado do julgamento*.

Agora dá. No **Esquema ▸ Códigos**, com um código selecionado, apareceu a seção **Conexões**: uma
lista das ligações daquele código e um botão **+ conectar**. O mesmo está dentro do card de cada
categoria, em **Esquema ▸ Categorias**.

Cada conexão tem a **relação** (o tipo da seta), o **outro lado**, um **comentário** opcional ("por
que liguei estes dois"), o **seu nome** e — se você quiser — um **trecho como evidência**, escolhido
entre os que o código de origem já tem. A seta na lista se lê a partir do código que você está
vendo: `→` sai daqui, `←` chega aqui, `↔` vale nos dois sentidos, `·` não tem sentido definido.

**As relações são o vocabulário do seu estudo.** O projeto já encontra seis prontas — está
associado a, é parte de, é causa de, contradiz, é um(a), é propriedade de — e você cria as suas
(*depende de*, *precede*, *justifica*) escolhendo "nova relação…" no seletor. Renomear uma relação
vale para todas as conexões que a usam, porque ela é uma peça do projeto e não um texto solto
dentro de cada ligação.

**O que a conexão é, e o que ela não é.** Ela é uma **anotação**: o que você observa ou supõe, dito
com nome e autor. Ela **não mede nada** — quem mede associação nos seus dados continua sendo a
**Co-ocorrência** e o **Código × atributo**, nos Gráficos. As duas coisas convivem: a conexão diz o
que você sustenta; o gráfico diz o que o corpus mostra.

**Cuidados que o app toma por você.** Um código não se conecta a si mesmo; a mesma conexão não
entra duas vezes (e, quando a relação não tem sentido, A→B e B→A são a mesma afirmação); **códigos
de censura ficam fora** — eles marcam o que fica oculto, não são categoria de análise. Ao **excluir**
um código ou uma categoria, o aviso agora diz quantas conexões vão junto. Ao **mesclar** códigos, as
conexões passam para o código que fica, e o app avisa quando alguma foi descartada por virar
repetida.

### As conexões viajam nos arquivos

- No **`.qualilab`**, ida e volta sem perda — inclusive o comentário e a relação. Reimportar o mesmo
  arquivo não duplica nada.
- No **`.qdpx` (REFI-QDA)**, elas saem como `<Link>`, que é a forma normativa do padrão, com o
  comentário numa nota anexada. E, na entrada, o QualiLab passou a **ler** os `<Link>` de projetos
  do ATLAS.ti, que antes eram descartados sem uma palavra: agora o resumo da importação diz quantos
  entraram, quantos ficaram de fora por serem **conexões entre trechos** (que o QualiLab ainda não
  faz) e quantos apontavam para algo que não veio junto.
- Uma coisa **não** cabe no `.qdpx`: o trecho que você marcou como evidência de uma conexão. O
  padrão guarda a ligação, mas não tem onde apontar a passagem que a sustenta — o aviso de perda da
  exportação diz isso, e a âncora continua viajando no `.qualilab`.

### Para quem trabalha em equipe

Ler as conexões é de qualquer integrante. Criar e apagar segue a mesma permissão de **criar e
editar códigos**, na matriz de regras do projeto — então num estudo com o instrumento congelado
(o preset de painel de juízes) elas congelam junto. Renomear ou excluir uma **relação** é do
administrador, porque a mudança repropaga para o projeto inteiro.

> **Ainda não:** conectar dois **trechos** entre si (o "hyperlink" do ATLAS.ti) e o mapa visual da
> rede. O dado já nasce no formato que um mapa futuro vai desenhar; esta versão entrega a estrutura,
> não o desenho.

## 1.4.58 (06/09/2026)

### Excluir um documento agora apaga mesmo o PDF original

O QualiLab promete que o material sai quando você o exclui. Não estava saindo: o **arquivo PDF
original continuava no armazenamento da nuvem** depois de você excluir o documento, limpar o
conteúdo do projeto ou até excluir o projeto inteiro.

**Como isso passava despercebido.** A remoção do original era pedida *depois* de a linha do
documento ser apagada — e, nesse instante, as regras de acesso do arquivo já não reconhecem o
documento a que ele pertence. O pedido não tinha como funcionar, e o erro era descartado em
silêncio. O arquivo ficava lá, **sem ninguém conseguir lê-lo nem apagá-lo**: nem você, nem a
equipe, nem o próprio aplicativo. Medido em 06/09/2026 neste projeto: **350 dos 692 arquivos
guardados**, cerca de 122 MB, eram originais de documentos que já não existiam.

**O que muda.** O original é apagado **antes** da exclusão, que é o único momento em que isso
funciona, e vale nas três portas: excluir um documento, "Limpar conteúdo" e excluir o projeto —
esta última era a que mais deixava resto, porque a exclusão do projeto apaga as informações em
cascata e os arquivos não vinham junto.

Se a remoção do arquivo falhar de verdade, a exclusão **para e avisa**, em vez de seguir: uma vez
apagada a informação do documento não há como voltar atrás e remover o arquivo, enquanto a
exclusão do documento você pode simplesmente repetir. Projeto que nunca usou PDF continua
excluindo normalmente.

No modo rascunho havia a mesma falha em miniatura, sem armazenamento em jogo: o índice de páginas
do PDF ficava no navegador depois de o documento sair. Agora sai junto.

**Os arquivos que já ficaram para trás** são uma limpeza à parte, feita fora do aplicativo por
quem administra o servidor — esta versão impede que novos apareçam.

## 1.4.57 (06/09/2026)

### As telas de conjunto abrem muito mais rápido em projetos grandes

Esta parte saiu de um **teste de carga com treze codificadores ao mesmo tempo**, num projeto com
500 documentos e 15 mil codificações, com codificação cega e distribuição restritiva ligadas. Três
problemas apareceram só nessa escala:

- A leitura paginada pedia ao servidor a **contagem total em cada página**, e não só na primeira.
  Num projeto grande isso passava do tempo máximo de consulta e a tela de conjunto **falhava**.
- A paginação avançava por **deslocamento**, então cada página pedia ao banco que percorresse e
  descartasse tudo o que veio antes. Agora cada página começa onde a anterior parou.
- **Trocar entre duas telas de conjunto relia o projeto inteiro**, com os mesmos dados já
  carregados na memória.

**O efeito somado, medido:** abrir Leitura, Gráficos e Relatório em sequência levava cerca de **um
minuto e meio** de espera; passou a levar **cerca de 16 segundos**, quase todos na primeira tela —
depois dela, trocar de tela é imediato. E um erro de tempo esgotado no servidor, que antes chegava
como uma mensagem técnica incompreensível, agora explica o que houve e o que fazer.

No mesmo teste, o que **já estava bem** e continua: entrar no projeto leva menos de um segundo, e
trocar de documento com treze pessoas codificando ao mesmo tempo leva em torno de **0,3 segundo** —
a tela de codificar, onde se passa o dia, não sente a turma inteira.

### A leitura de planilhas saiu de uma versão com falhas conhecidas

O QualiLab lê `.xlsx` e `.xls` com a biblioteca SheetJS. A versão em uso era a **0.18.5**, que
carrega duas falhas publicadas pelo próprio fabricante — uma de *prototype pollution*
(CVE-2023-30533) e uma de expressão regular de custo explosivo (CVE-2024-22363), **as duas no
caminho que lê o arquivo**, ou seja, sobre a planilha que você escolhe. Era o item que a auditoria
da 1.4.56 apontou e que ficou de fora dela.

O motivo de ter ficado: **a versão corrigida não existe no repositório de pacotes que o app usava**
— o SheetJS parou de publicar lá depois da 0.18.5 e passou a distribuir só no próprio site. Ficar
onde estava era ficar na versão furada; a outra alternativa (uma republicação feita por terceiros)
acrescentaria mais um intermediário na cadeia, que é o oposto do que se quer. Agora a biblioteca vem
da **0.20.3, do fabricante**.

**Duas consequências que valem dizer.** A verificação de integridade ficou **mais forte**: esse
arquivo não puxa nenhum outro, então a assinatura confere a biblioteca inteira, e não só a primeira
camada como acontecia antes. E ele passou a ter **uma origem só**: a cópia de reserva foi retirada
de propósito, porque a única outra que existe é a versão vulnerável — cair nela numa falha de rede
desfaria a troca. Se o site do fabricante estiver fora do ar, a importação de planilha avisa que não
conseguiu carregar; **o `.csv` continua funcionando**, porque não usa essa biblioteca.

## 1.4.56 (06/09/2026)

Esta versão tem dois objetivos, e eles se encontram no mesmo lugar: **aguentar uma equipe grande
codificando ao mesmo tempo** e **fechar portas de segurança**. A maior parte dos achados veio de
uma auditoria independente de segurança e desempenho feita pelo **ChatGPT 5.6 Astra**, que leu o
código, o SQL e as dependências e reproduziu cada problema antes de relatá-lo.

### As telas de conjunto pararam de reler o corpus documento por documento

A Leitura, os Gráficos, a Reconciliação e o Relatório precisam das codificações e das respostas de
**todo** o projeto. Até aqui elas buscavam isso **duas vezes por documento**: num corpus de 500
decisões, mil idas ao servidor a cada atualização — e essas telas se atualizam sozinhas sempre que
qualquer pessoa da equipe grava alguma coisa. Agora são **duas consultas**, uma de cada tipo.

Junto disso, duas mudanças de ritmo. A releitura periódica existe como reserva, para o caso de um
aviso de mudança se perder no caminho, e estava relendo o projeto de minuto em minuto mesmo com
ninguém escrevendo nada: com a conexão ao vivo funcionando ela passou a ser rara, e se a conexão
cair ela volta a ser frequente, porque aí é a única sincronização que resta. E, com a equipe
escrevendo sem parar, as telas de conjunto esperam um pouco mais entre duas releituras completas —
a de codificar, onde se digita, continua na cadência curta.

Do lado do servidor, a checagem de permissão que roda **em cada linha lida** foi reescrita para
fazer uma consulta em vez de cinco. Num projeto real de cinco mil codificações, com codificação
cega e distribuição restritiva ligadas, ler o projeto inteiro passou de **1,4 segundo para
0,2 segundo**. A regra é exatamente a mesma: as duas formas foram executadas lado a lado, contando
linha por linha, em 36 combinações de papel e de configuração do estudo, sem uma única diferença.

**O que você percebe:** as telas de conjunto abrem e atualizam bem mais rápido em projetos
grandes, e o consumo de dados cai muito. Numa equipe grande, a diferença é de outra ordem.

### Listas longas podiam vir cortadas, sem erro e sem aviso

O servidor devolve no máximo mil linhas por consulta e **não avisa** quando corta — a resposta
chega como sucesso. Um documento muito codificado, o histórico de um projeto antigo ou o corpus de
uma turma passam disso. Agora toda leitura de lista continua até o fim.

**Por que importa:** contagem menor que a real, codificações que não aparecem, exportação
incompleta. E se o que ficasse de fora fosse uma marcação de **censura**, a máscara sairia
incompleta. Se você trabalha com um projeto grande, vale reconferir números que pareciam baixos.

### Um backup que falhou no meio parecia completo

Ao gerar um `.qualilab` (ou um espelho do projeto), uma falha de leitura era **engolida**: o
documento entrava com o texto e **sem nenhuma codificação**, e o arquivo era apresentado como
salvo com sucesso. No espelho isso é pior, porque ele é ponto de restauração — restaurar a partir
de um espelho incompleto substituiria o estado correto. Agora a exportação **falha e avisa** em vez
de gravar um arquivo pela metade.

### O trabalho pendente deixou de esperar por um gesto seu

Quando o servidor falha de forma temporária, o QualiLab guarda a alteração e tenta de novo sozinho.
Havia um caso em que ele **desistia de reagendar** e a fila ficava parada até você escrever outra
coisa ou recarregar a página — justamente quando a internet nunca caiu e quem falhou foi o servidor.

### Portas fechadas

- **O espelho do projeto** era baixável por qualquer membro. Ele contém o projeto inteiro num
  arquivo só: num estudo com codificação cega ou distribuição restritiva, isso entregava o que as
  telas recusam — inclusive o trabalho dos outros e o gabarito. Continua **visível na lista** para
  todo mundo; **baixar** passou a ser da coordenação.
- **A fila de trabalho pendente** era do navegador, não da sua conta. Num computador compartilhado,
  quem entrasse depois carregava as pendências de quem saiu e chegava a **ver na tela** um memo que
  não era seu. Agora cada conta (e cada nuvem) tem a sua, e sair descarta a da sessão sem jogar o
  trabalho fora.
- **Um codificador podia promover a própria codificação ao gabarito** por um caminho que não
  passava pela Reconciliação.
- **Uma atribuição de documento forjada** derrubava a distribuição restritiva de outro projeto.
- **Linhas do projeto podiam ser movidas para outro projeto** e apagadas de lá, levando junto o
  trabalho de todo mundo em cascata.
- **Um ciclo na hierarquia de códigos** (A dentro de B, B dentro de A) **congelava a aba** de
  qualquer pessoa que abrisse o projeto. Agora o servidor recusa criar o ciclo e as telas não
  travam nem com um arquivo que já venha com um.
- **Um convite de uso único** podia admitir duas pessoas se as duas o resgatassem ao mesmo tempo.
- **Uma função de gestão rodava sem sessão**, e outra aceitava quem não é mais do projeto.
- **Células de CSV começadas por `=`, `+`, `-` ou `@`** eram interpretadas como fórmula por quem
  abrisse o arquivo numa planilha. O conteúdo delas vem do corpus, ou seja, de material recebido de
  terceiros. Agora saem como texto — e a reimportação da planilha de categorias continua exata.

### Filtro por categoria mais rápido

Filtrar por categoria comparava todas as respostas do projeto, para cada documento e cada filtro.
Em corpus grande isso eram dezenas de milhões de comparações a cada clique.

### O que a auditoria apontou e ainda não foi feito

Fica registrado com todas as letras, porque metade de uma correção de segurança é dizer o que
falta: a biblioteca de leitura de planilhas está numa versão com falhas conhecidas (a corrigida só
existe fora do repositório de pacotes usado hoje, e trocar de origem é decisão à parte); uma
expressão de busca avançada propositalmente maliciosa ainda pode travar a aba; a leitura de
arquivos compactados não tem teto de expansão; e a função que fala com os provedores de IA valida o
endereço, mas não o endereço para o qual ele resolve. Nenhum desses depende de outra pessoa da sua
equipe — todos exigem um arquivo ou uma entrada que **você** forneça.

Exige as migrações de banco desta versão, já aplicadas no projeto público em 06/09/2026 (os blocos
estão no `supabase/schema.sql`).

## 1.4.55 (03/09/2026)

### O que cada papel pode fazer, decidido item a item na criação do projeto

Até aqui o QualiLab só distinguia **somente leitura** de **membro** por uma regra tudo-ou-nada, e o
resto do controle eram interruptores do projeto inteiro. E o projeto coletivo nascia **aberto**: as
decisões de acesso ficavam num card do hub que a coordenação abria depois, quando quem entrou pelo
convite já tinha visto o trabalho dos outros. O que alguém já viu não se desvê.

Agora, ao criar um projeto coletivo (e ao "Enviar para a nuvem"), o formulário pergunta o **tipo de
estudo** (equipe aberta, confiabilidade entre codificadores, dividir o corpus, painel de juízes) e
mostra uma **matriz** em duas partes. **Papéis**: para somente leitura e para membro, caixas de
marcar para comentar, codificar e responder categorias, adicionar documentos, criar e editar
códigos, editar o verbete dos códigos e usar os painéis de IA. **Desenho do estudo**: codificação
cega, distribuição restritiva e categorias como metadado do desenho, com o nome que têm na
literatura. O tipo de estudo só preenche a matriz; ela continua editável. O que é da administração
por construção fica recolhido embaixo. É o **servidor** que
aplica cada linha, não a tela. A mesma matriz fica no hub (**Distribuir documentos → O que cada papel
pode fazer**), e cada mudança entra no histórico do projeto. Sem mexer em nada, tudo continua como
antes: membro faz tudo, somente leitura lê e comenta.

**Os convites já vão com isso**: o e-mail do convite lista o que o papel convidado vai poder fazer
neste projeto, gerado da matriz; e, logo depois de criar um projeto coletivo, o hub abre com os
convites, para a pessoa não precisar procurar.

Exige a migração de banco desta versão, já aplicada no projeto público em 03/09/2026 (o bloco está no `supabase/schema.sql`).

## 1.4.54 (03/09/2026)

### Importar um `.qualilab` de equipe num projeto individual preservava só um codificador por trecho

Ao importar num rascunho ou projeto individual um arquivo exportado de projeto coletivo, o
QualiLab fundia numa linha só as codificações de **pessoas diferentes** no **mesmo trecho** com o
**mesmo código**, e juntava as notas analíticas delas num memo só, separadas por `---`, sem dizer
de quem era cada frase. O resumo ainda anunciava o número de codificações do arquivo, não o
gravado. Medido num projeto real de validação com três avaliadores: o arquivo trazia 3.211
codificações, o banner dizia 3.211 e o projeto ficava com 2.116. Nenhum erro, nenhum aviso.

Era justamente a observação de consenso ("os três marcaram o mesmo trecho") sendo apagada. Agora,
em projeto individual, **cada codificador da camada individual continua sendo uma codificação
própria**, com a sua nota; o gabarito só entra nos trechos que não têm codificação individual
(era o que a regra antiga existia para garantir, e continua garantido). O resumo passou a contar
o que **foi gravado** e a dizer quantas codificações do arquivo se fundiram, e por quê.

Projeto coletivo na nuvem não era afetado: lá cada codificação já entrava inteira.

### O gabarito das categorias sob codificação cega, por escolha do projeto

Sob codificação cega, o membro não via **nenhuma** categoria respondida no gabarito, porque a
regra que esconde o gabarito das codificações escondia também o das categorias. Está certo quando
a categoria é um veredito; está errado quando ela é fato do desenho do estudo (plataforma, perfil
sorteado, tema), e aí o codificador cego abria o documento sem saber de que material se tratava.

Nova opção em **Distribuir documentos → Como este projeto controla o acesso**, logo abaixo do
cego: **As categorias são metadado do desenho**. Ligada, o gabarito das categorias fica visível
aos membros mesmo sob cego. **Só as categorias**: o gabarito das codificações de trecho e a nota
de quem codificou continuam ocultos, sempre, e isso não é configurável. É o servidor que aplica.
A mudança entra no histórico do projeto, e o Relatório ganha um bloco **"Desenho do estudo"**
declarando a escolha nas três saídas, sem caixa para desligar.

Exige a migração de banco desta versão, já aplicada no projeto público em 03/09/2026 (o bloco está no `supabase/schema.sql`).

## 1.4.53 (03/09/2026)

### O verbete do código aparece na Codificação, ao lado da árvore

A definição de um código — o que conta, o que não conta, onde fica a fronteira — é escrita no
memo dele, e já podia ser lida na aba **▤ Memos** do painel direito. Só que ali ela nasce
recolhida, e abrir aquela aba tira a **árvore de códigos** da vista, que é exatamente o gesto de
quem está codificando: ler a delimitação e clicar no código.

Agora, ao selecionar um código na aba **✎ Codificar**, o verbete aparece logo abaixo dele, em
leitura, com as quebras de linha preservadas. Para **escrever**, a aba Memos continua sendo o
lugar — uma casa para editar, duas para consultar.

Com um trecho já selecionado no texto, clicar num código o **aplica** (é o que sempre fez), então
o verbete se consulta antes de selecionar o trecho.

### Categoria respondida só no gabarito não aparece mais como "sem valor"

Num projeto coletivo, o campo de cada categoria é sempre **a sua** resposta — e continua sendo.
Mas quando você ainda não respondeu e existe um valor no **gabarito**, a tela dizia "(sem valor)"
no seletor e "—" na linha recolhida, sobre uma categoria cujo valor ela conhecia e exibia logo
abaixo. Acontece em estudos cujas categorias são fato do desenho (a fonte do material, o perfil,
o tema sorteado) e vivem só no gabarito.

Agora a linha recolhida mostra esse valor em itálico, dizendo de onde ele veio; e o valor do
gabarito passou a aparecer também em **Ver: Minhas**, não só em "Individuais (todos)". O campo
continua vazio de propósito: preenchê-lo o deixaria com cara de respondido, e a primeira tecla
criaria em silêncio uma resposta sua diferente do gabarito.

### Agrupar documentos por categoria na tela de Codificação

O seletor de documento da Codificação oferecia ordenar, mas não **agrupar por categoria** — a
opção existia só nas telas que já carregam o projeto inteiro. Agora ela existe aqui também: ao
abrir o seletor, o QualiLab busca os valores das categorias (só eles) e monta as seções. Quem
nunca agrupa não paga nada por isso, porque a busca só acontece quando o seletor é aberto.

### Travar o verbete dos códigos (projetos coletivos na nuvem)

Nova opção em **Distribuir documentos ▸ Como este projeto controla o acesso**: enquanto ligada,
só a administração edita a definição dos códigos. **Ler continua livre para todo mundo.**

Ela existe para estudos de calibração e validação, em que o verbete é o instrumento: reescrito no
meio de uma rodada, as codificações feitas antes e as feitas depois deixam de ser comparáveis — e
nada na tela denuncia, porque as duas metades continuam parecendo a mesma tarefa. Quem aplica a
regra é o servidor, não a interface. Ligar e desligar fica registrado no histórico do projeto.
Quem hospeda o próprio Supabase precisa aplicar o `supabase/schema.sql` atualizado.

### Correções

- **O campo de memo abria vazio** quando o memo já existia e a lista chegava do servidor logo
  depois de a tela montar. O cabeçalho já mostrava "última edição: fulano" — sinal de que o texto
  tinha sido encontrado — e o campo ficava no espaço reservado. Pegava principalmente o **memo do
  projeto** na primeira abertura, que costuma ser onde mora o protocolo do estudo. Quem está
  digitando não é interrompido: o texto que chega nunca escreve por cima do que está sendo escrito.

## 1.4.52 (03/09/2026)

### Espelhos do projeto: um ponto de restauração antes do irreversível

Um **espelho** guarda o projeto inteiro num instante (documentos, categorias, códigos,
codificações, memos, conversas e memórias de IA), para **restaurar** depois. Fica em
**pílula do projeto ▸ Espelhos do projeto**.

- **Espelhar agora**, com um rótulo opcional, cria um espelho manual. Manuais ficam até você excluir.
- **Antes de limpar o conteúdo, excluir documento, código ou categoria, mesclar ou dividir código
  (no Esquema ou pela IA), editar o texto de um documento e antes de restaurar**, o QualiLab espelha
  sozinho, no máximo um automático a cada 10 minutos; ficam os 5 automáticos mais recentes.
- **O automático tem interruptor**, ligado por padrão, no mesmo cartão: cada espelho é uma cópia do
  texto e da análise, e com os 5 automáticos o projeto pode ocupar cerca de 1,5× o tamanho (no modo
  arquivo é o próprio `.qualilab` que cresce). Desligar é decisão do projeto e fica no histórico.
- **Restaurar** volta o projeto inteiro ao estado daquele instante. O estado atual é espelhado
  antes (dá para desfazer a própria restauração), e o histórico do projeto registra a
  restauração em vez de voltar atrás: **o histórico nunca é restaurado**.
- **O que o espelho não guarda**: os PDFs originais (o PDF de um documento excluído não volta;
  o texto e a análise voltam) e o histórico. A declaração sobre uso de IA, a equipe e a
  distribuição de documentos também não mudam ao restaurar.
- Onde mora: no rascunho, no armazenamento do navegador (fora do limite de 5 MB do rascunho);
  no modo arquivo, **dentro do próprio `.qualilab`** (o arquivo cresce com cada espelho); na nuvem,
  numa tabela e num bucket próprios, onde só administradores criam, restauram e excluem. Quem
  hospeda o próprio Supabase precisa aplicar o `supabase/schema.sql` atualizado.
- Um espelho não é backup externo: mora no mesmo lugar do projeto. Continue exportando o
  `.qualilab` para guardar uma cópia fora.

## 1.4.51 (02/09/2026)

### Histórico do projeto: a trilha de auditoria do processo

O QualiLab passa a **registrar as operações que alteram o projeto** e a mostrá-las numa lista,
em **Memos ▸ Histórico do projeto**. Cada linha é uma frase com data e autor: "Importou QDPX
(REFI-QDA): 16 documento(s), 90 código(s), 2332 codificação(ões)", "Mesclou "Prazo" em Demora:
41 codificação(ões) movida(s)", "Excluiu o documento X: 12 codificação(ões) apagada(s) junto",
"Aplicou em lote pela tela Sugerir Codificação: 8 item(ns)", "Consolidou 3 codificação(ões) na
camada final", "Exportou QDPX (REFI-QDA)". Entram: importações e mesclagens de arquivo, mesclagens
e divisões de código, exclusões (documento, código, categoria, limpar conteúdo), edição de texto
com reancoragem dos grifos, aplicações em lote (Repetir Codificação e as três telas de IA),
consolidações da Reconciliação, mudanças de tipo e configuração do projeto, entradas e saídas de
membros e mudanças de papel (na nuvem) e exportações.

- **O que ele NÃO é**, escrito no alto da própria tela: não desfaz nada, não guarda o conteúdo do
  que foi apagado (só nomes e contagens: nenhum trecho do corpus viaja nele) e não registra
  leitura nem navegação. A codificação aplicada uma a uma também não entra: ela já fica registrada
  na própria codificação, com autor e data.
- **Filtro por operação e busca por texto**: digite o nome de um código para ver o que já
  aconteceu com ele (as mesclagens, divisões e exclusões que o citam).
- **Exportar CSV** baixa a lista inteira, com a frase legível e o detalhe em JSON.
- **Viaja no `.qualilab`** e **sobrevive ao "Limpar conteúdo"**; reimportar o mesmo arquivo não
  duplica o histórico. O QDPX não tem onde guardá-lo, e o menu exportar ▾ avisa.
- **Na nuvem é só-acréscimo**: nem o administrador edita ou apaga uma linha pela API. Sob
  codificação cega, cada pesquisador vê os próprios eventos e os de equipe, e o administrador vê
  tudo. Entradas, saídas e mudanças de papel são gravadas pelo próprio servidor. Quem hospeda o
  próprio Supabase precisa aplicar o `supabase/schema.sql` atualizado.
- **No Relatório**, a caixa **"Incluir o histórico do processo"** (ligada por padrão) acrescenta
  às três saídas um resumo do que o histórico registra: quantas importações, mesclagens,
  exclusões, aplicações em lote, consolidações e exportações, e desde quando. Ele relata, não
  promete.
- O histórico começa no primeiro evento depois desta versão. O que aconteceu antes não foi
  gravado, e a primeira linha diz isso.

## 1.4.50 (01/09/2026)

### Convite com papel já definido

Até agora, quem entrava no projeto pelo código de acesso sempre nascia **pesquisador** — outro
papel exigia um segundo passo do administrador, depois que a pessoa já tinha entrado. Agora dá
para fixar o papel **antes**.

- Em **Projeto ▸ Convite com papel fixo**, o administrador escolhe o papel (administrador,
  pesquisador ou somente leitura) e gera um código próprio. Quem entrar com ele já recebe aquele
  papel, sem ajuste depois.
- **Opcionalmente, trave o convite a um e-mail**: só quem se cadastrar ou entrar com aquele
  e-mail consegue usar o código — os demais recebem a mesma mensagem de "código inválido" de
  sempre, para não revelar a quem o convite se destina.
- **O QualiLab não manda e-mail nenhum sozinho.** A entrega do código é sempre sua: copie e
  cole onde quiser, ou use "abrir e-mail", que só monta a mensagem e abre a **sua própria** caixa
  de saída — nada passa pelo servidor do QualiLab.
- Convites podem ser de uso único (o padrão) ou reutilizáveis, e ficam listados para revogar a
  qualquer momento.

O código de acesso do projeto continua funcionando exatamente como antes (entra como
pesquisador); o convite com papel é um caminho a mais, não uma troca.

## 1.4.49 (31/08/2026)

### Um papel de somente leitura, para quem lê e comenta

Um projeto na nuvem agora tem **três papéis**, e não dois. Além de administrador e pesquisador,
existe o **somente leitura** — pensado para o orientador, o parecerista, o membro do comitê de
ética, o colega a quem você pede uma segunda opinião.

- **Ele lê o projeto inteiro**: os documentos, o livro de códigos, as codificações da equipe, as
  categorias, os gráficos, a Reconciliação e o Relatório. As mesmas restrições que já existiam
  continuam valendo para ele: sob **codificação cega** ele vê só o que um pesquisador cego veria,
  e sob **distribuição** só os documentos atribuídos a ele.
- **Ele não muda material nenhum**: não codifica, não cria nem renomeia código, não responde
  categoria, não envia nem edita documento, não consolida gabarito, não importa.
- **Mas ele COMENTA**, e é isso que faz o papel valer: pode escrever **memos** — a nota de um
  trecho, a de um documento, a de um código e a memória do projeto. É por aí que a leitura dele
  volta para a equipe, dentro do projeto, em vez de num e-mail à parte.
- **As telas de IA somem para ele**, do mesmo jeito que somem para quem desativou a IA no
  projeto: elas existem para propor mudanças que ele não pode aplicar.
- **A configuração do estudo fica com quem coordena.** As instruções que a IA recebe, a postura
  de análise, os prompts salvos e as palavras ignoradas na nuvem são guardados como memos, mas
  não são comentário — são decisão de método, e o papel de leitura não mexe neles.

**Como atribuir:** em **Projeto ▸ Membros**, o administrador clica em "tornar somente leitura" na
linha da pessoa (e "devolver a codificação" para desfazer). Ela entra no projeto normalmente,
com o mesmo código de acesso. Um projeto nunca fica sem administrador: o botão recusa rebaixar o
último que existe.

Quem já usa o QualiLab **não é afetado**: ninguém muda de papel sozinho, e os projetos que já
existiam continuam com os mesmos administradores e pesquisadores de antes. As restrições são
impostas pelo **servidor**, não apenas escondidas na interface.

## 1.4.48 (31/08/2026)

### O QualiLab agora fala inglês

A interface inteira passou a existir em **português e inglês**. Não é uma tradução parcial:
todas as telas, as sub-abas, os menus, as mensagens de erro, as confirmações, os resumos de
importação, os avisos, os textos de ajuda e os modais estão nos dois idiomas.

- **O idioma vem do seu navegador, e você não precisa configurar nada**: navegador em português
  abre em português; qualquer outro idioma abre em inglês.
- **Para escolher o contrário, vá em "Minha conta"** — o seletor de idioma fica lá. Trocar
  recarrega a página. A escolha é sua e fica no seu navegador: ela **não viaja no projeto**, e
  dois pesquisadores da mesma equipe podem ler o MESMO projeto em idiomas diferentes.
- **Números e datas acompanham o idioma.** Em inglês, `1.234` deixa de aparecer como `1.234`
  (que ali significaria "um vírgula dois") e passa a `1,234`; as datas saem no formato local.
- **Os seus dados não mudam de idioma, e isso é de propósito.** O que você escreveu — nomes de
  documentos, de códigos e de categorias, os valores que preencheu, os seus memos — é material
  de pesquisa e sai exatamente como você o escreveu. As respostas "Sim/Não", "Não informado" e
  "Outros" agora têm rótulo traduzido na tela **sem mudar o que está gravado**, para que uma
  resposta preenchida em português e outra em inglês continuem sendo a MESMA resposta na
  comparação entre codificadores.
- **O apêndice de transparência (leitor ATI) acompanha a interface**: quem trabalha em inglês
  entrega um apêndice em inglês, com a declaração de uso de IA junto. A marca de trecho
  censurado (`[trecho censurado]`) **continua em português nos arquivos exportados**, para que
  o mesmo arquivo não mude de conteúdo conforme o navegador de quem o gerou.
- **Os pedidos que o QualiLab faz à IA continuam em português**, e portanto as respostas dela
  também. Traduzi-los muda o comportamento do modelo, e isso é uma decisão que precisa ser
  medida antes de tomada — não entrou nesta versão.

### Correções que vieram junto

- Na Leitura, a lista de documentos está à **esquerda** desde uma versão anterior, mas o texto
  do estado vazio ainda mandava procurá-la à direita.
- Em projetos importados de outras ferramentas, um trecho sem autor aparecia como "sem autor"
  numa tela e como "anônimo" nas outras — agora é uma grafia só, em todas.
## 1.4.47 (30/08/2026)

### Um convite visível para instalar o QualiLab como aplicativo

- A tela de entrada passou a mostrar uma faixa **"Instalar o QualiLab"**, com um botão que abre
  a janela de instalação do navegador. Até agora esse convite só existia num **ícone pequeno na
  barra de endereço**, que quase ninguém encontra — instalado, o QualiLab ganha janela própria,
  **abre sem internet** e o duplo clique num `.qualilab` passa a abrir nele.
- **No Windows, quem estiver no Chrome recebe "Instalar pelo Edge" em destaque** — e o link abre
  o Edge no mesmo endereço, mesmo você estando no Chrome. Instalar ali mesmo continua a um
  clique, em "Instalar aqui": funciona igual, só deixa o ícone dos arquivos `.qualilab` quebrado
  no Explorer (é limitação do Chrome, não do QualiLab). A escolha continua sua — o ícone pode não
  lhe importar.
- A faixa **só aparece quando instalar é possível de verdade**: some no Firefox e no Safari, que
  não instalam, e some assim que você instala. Ela não muda nada de onde os seus dados ficam.

## 1.4.46 (26/08/2026)

### O destaque do trecho agora acontece em duas fases: a frase, depois o trecho

- Ao pular para um trecho (da Leitura, da busca global, dos Gráficos), primeiro a **frase ou
  parágrafo inteira** pulsa uma vez, suave — é o que leva o olho à região certa da página —
  e então o **trecho exato** pisca duas vezes, mais forte, com o segundo pisco de propósito
  mais tardio, quando o olhar já assentou.
- O destaque continua neutro (escurece em fundo claro, clareia em fundo escuro) e some sozinho
  sem deixar rastro; quem usa "reduzir movimento" recebe só o véu parado sobre o trecho.

## 1.4.45 (26/08/2026)

### O app instalado passou a abrir offline desde a primeira visita

- **O que acontecia.** Instalar o QualiLab como aplicativo e abri-lo **sem rede** (ou com o
  endereço fora do ar) podia dar a página de erro do navegador — "não consigo chegar a esta
  página" — mesmo com o app prometendo funcionar offline. O truque: a cópia offline só era
  guardada quando a página era **recarregada** ao menos uma vez depois de instalada; quem
  instalava e usava direto, sem F5, ficava sem cópia nenhuma.
- **O que mudou.** A cópia do aplicativo é guardada **no momento da instalação**. O
  comportamento com rede não muda em nada: continua vindo sempre a versão mais nova.

## 1.4.44 (26/08/2026)

### O "pisca" que mostra o trecho ao chegar na Codificação ficou visível de verdade

- **O que acontecia.** Ao clicar num trecho (na Leitura, na busca global, nos Gráficos), o
  leitor rolava até ele e o destacava com um pisca — que quase ninguém via. Dois motivos: o
  pisca inteiro durava 0,6 segundo e acontecia **enquanto os olhos ainda estavam se achando**
  depois do salto da rolagem; e, no tema claro, o clarão branco deixava o trecho **igual à
  página** — um destaque que funciona sumindo.
- **O que mudou.** São **três piscos em 1,6 segundo**, com o último de propósito mais tarde
  (quando o olhar já assentou); e a cor do pisca **segue o fundo**: escurece no tema claro e
  no sepia, clareia no escuro. Continua neutro — cor com matiz se leria como cor de código.
- Quem usa "reduzir movimento" no sistema segue recebendo o destaque parado, sem piscar.

## 1.4.43 (26/08/2026)

### O banner falso "ResizeObserver loop..." parou de aparecer

- **O que acontecia.** De vez em quando (visto no app instalado como PWA, ao abrir ou
  redimensionar a janela) surgia a faixa vermelha *"Algo falhou de forma inesperada:
  ResizeObserver loop completed with undelivered notifications"* — sem que nada tivesse
  falhado de verdade.
- **De onde vinha.** Essa frase é um **aviso do navegador**, não um erro do QualiLab: ela
  aparece quando um componente que reage a mudança de tamanho (os Gráficos, por exemplo)
  ajusta o layout no mesmo instante em que é medido. O navegador a entrega pelo mesmo canal
  dos erros reais, e o QualiLab a exibia como se fosse um.
- **O que mudou.** O aviso passa a ser ignorado pelo detector de erros. Erros de verdade
  continuam virando banner, exatamente como antes.

## 1.4.42 (26/08/2026)

### PWA: trocar de tela deixou de abrir janelas do navegador

- **O que acontecia.** Com o QualiLab **instalado como aplicativo** (Edge recente), clicar nas
  abas do cabeçalho — Leitura, Memos, Gráficos… — abria uma **janela nova do navegador**, como
  se cada aba fosse um link para outro site. O app em aba normal do navegador nunca teve isso.
- **De onde vinha.** Não era do QualiLab: o Edge ganhou em 2026 um recurso que decide sozinho
  se uma navegação ligada a um aplicativo instalado fica no app ou vai para o navegador — e,
  sem instrução em contrário no manifesto do app, ele resolvia a dúvida abrindo janela nova.
- **O que mudou.** O manifesto do aplicativo agora declara essa instrução
  (`launch_handler: navigate-existing`): navegação do QualiLab fica **na janela que já está
  aberta**.
- **Se ainda acontecer com você.** O navegador só relê o manifesto de um app instalado de tempos
  em tempos. Para valer na hora: desinstale e reinstale o aplicativo. Alternativa sem reinstalar:
  `edge://apps` → QualiLab → Detalhes → desligue o **tratamento de links**.

## 1.4.41 (24/08/2026)

### Minha conta: o card de IA parou de ser uma parede de texto

- **O que acontecia.** O card **IA: sua chave e modelo** tinha mais explicação do que controle:
  cinco blocos de texto de ajuda empurravam o Provedor, a chave, o Modelo e o botão **Salvar**
  para baixo. Num modal isso quer dizer rolar para achar aquilo que você foi ali fazer.
- **O que mudou.** As explicações passaram a vir **recolhidas**, cada uma atrás de uma seta:
  *como isso funciona*, *como preencher*, *como escolher*, *Custo estimado (calculadora)* e
  *ajustes do modelo*. **Nada foi removido** — é um clique para abrir, e o texto é o mesmo.
- **O que continua à vista, de propósito.** Além dos controles, a frase que diz **para onde o seu
  material vai** — e ela muda conforme a sua configuração: com o Ollama local, que nada sai da sua
  máquina; com a sua chave, que a chamada não passa por servidor nenhum do QualiLab; sem chave,
  que ela passa por uma função no servidor deste projeto. Essa frase não fica atrás de clique.

## 1.4.40 (24/08/2026)

### Clicar num trecho na Leitura abre o documento, ali mesmo

- **O que acontecia.** Na **Leitura ▸ Trechos**, clicar num trecho levava você para a tela de
  **Codificação**. Ler um trecho no contexto em que ele foi feito é leitura, não codificação — e
  a troca de tela ainda arrastava junto o documento que estava aberto na Codificação.
- **O que mudou.** O clique passa a abrir o documento na sub-aba **Documentos**, na mesma tela,
  rolando até o trecho e destacando ele. A Codificação fica exatamente onde estava.
- **Como ir para a Codificação.** Continua existindo: clique num grifo do leitor e use o botão
  **abrir na Codificação →**.
- **O que ainda não funciona.** Com a caixa **grifos** desmarcada não há grifo para destacar,
  então o documento abre no topo, sem rolar até o trecho.

### O destaque do trecho ficou visível

- **O que acontecia.** Ao saltar para um trecho (daqui ou da **busca global**), o destaque era um
  anel azul que aparecia e desvanecia uma vez. Ele chegava no mesmo instante em que a página
  acabava de rolar, então quando o olho pousava no lugar já tinha passado.
- **O que mudou.** Agora ele **pisca duas vezes**, em branco translúcido sobre o trecho. Branco
  porque uma cor se confunde com a cor do próprio código; e como um véu por cima, o texto
  continua legível e a cor do código volta intacta quando o destaque acaba.
- Quem configurou o sistema para **menos movimento** recebe o destaque parado, sem piscar.

### Arquivos `.qualilab` no Windows: o tipo agora tem nome

- Com o app **instalado**, o Explorer passa a mostrar **Projeto QualiLab** como tipo do arquivo,
  em vez do genérico "Arquivo QUALILAB".
- **O ícone do arquivo ainda não.** Declaramos um ícone próprio para o tipo, como o padrão da web
  prevê, mas o Chrome no Windows não repassa esse ícone ao sistema hoje — o arquivo continua com
  a folha em branco. A declaração fica: no dia em que ele passar a repassar, o ícone aparece sem
  precisar de nova versão.

## 1.4.39 (24/08/2026)

### Categorias que se recolhem, na tela de Codificação

- Cada categoria do painel direito ganhou uma seta ao lado do nome: clicar no rótulo recolhe.
- **Por que isso ajuda.** A descrição de uma categoria é a *instrução de codificação* — quando
  ela é um verbete completo (definição, o que conta como cada valor, fronteiras, o que ignorar),
  duas ou três categorias seguidas empurram as demais para fora da vista, e achar a que falta
  responder vira rolagem.
- **Recolhida, a linha continua respondendo**: mostra o valor atual à direita, ou um traço quando
  ainda não há resposta. O texto inteiro aparece ao passar o mouse.
- **Todas começam abertas**, como sempre — recolher é escolha sua, e nada muda se você não mexer.
  O estado vale enquanto você está na tela; trocar de tela reabre tudo.

### Reconciliação: quem não é dono do projeto agora tem o que fazer na aba Categorias

- **O que acontecia.** Na aba **Códigos**, qualquer pesquisador podia agir — *Concordo com este
  código* registra uma codificação sua no trecho. Na aba **Categorias**, só o dono do projeto
  tinha ação (preencher o gabarito): os demais abriam a tela, viam a comparação de respostas e
  não tinham gesto nenhum.
- **O que mudou.** Cada categoria ganhou **Sua resposta**: você registra ou muda a sua ali mesmo,
  com as respostas da equipe lado a lado. É exatamente a resposta que você preencheria na tela de
  Codificação — **não mexe no gabarito**, que continua sendo consolidado pelo dono do projeto.
- Vale nos dois modos da aba: um documento por vez e **(Todos os documentos)**.
- **Uma ressalva honesta.** Ali você responde *vendo* a resposta dos outros, o que influencia. É o
  esperado numa tela de reconciliação, cujo objetivo é justamente convergir — e o botão *Concordo
  com este código* já funcionava assim. Quem precisa medir concordância sem essa influência usa a
  **codificação cega**, que esconde esta tela para os pesquisadores.
- **O que ainda não existe.** Um botão *Discordo* na aba Códigos. Hoje o app sabe registrar
  concordância (uma codificação sua no trecho) e não tem onde guardar uma discordância — então
  quem revisou e discordou fica indistinguível de quem ainda não olhou. Está desenhado para uma
  próxima versão.

## 1.4.38 (24/08/2026)

### Codificar ficou visível: a barra flutuante de seleção

Selecionou um trecho no leitor? Agora aparece uma **barra flutuante** colada à seleção, com os
seus códigos **recentes** em um clique e o botão **"aplicar código"** (o mesmo menu completo do
botão direito). O botão direito continua funcionando exatamente como antes — a barra é a porta
de entrada para quem chega, e o caminho para quem usa trackpad ou tablet. Junto:

- **Teclas 1 a 9**: com um trecho selecionado, aplicam um dos códigos recentes. A lista numerada
  aparece no painel Codificar, ao lado da árvore.
- **Minimapa do documento**: uma coluna fina na borda direita do leitor mostra ONDE estão os
  grifos (na cor de cada código) e as ocorrências da busca. Clique para ir. Em documento de
  dezenas de páginas, é navegação de verdade.
- **Toque (tablet)**: a seleção por toque agora também abre a barra flutuante.

### O app agora é instalável (PWA) e abre sem internet

- **Instalar como aplicativo**: o QualiLab ganhou manifesto e ícone próprios. No Chrome/Edge,
  use "Instalar QualiLab" na barra de endereço: ele vira uma janela própria, com ícone no menu
  iniciar/dock.
- **Abre offline**: depois da primeira visita, digitar o endereço sem internet abre o app
  normalmente (antes dava a página de erro do navegador). As bibliotecas de PDF/OCR/planilha
  também ficam guardadas depois do primeiro uso. Quando uma versão nova estiver disponível, a
  barra de status avisa e um clique atualiza.
- **Instalado, o duplo clique num `.qualilab` abre no QualiLab** (Chrome/Edge, com o app
  instalado), como um .docx abre no Word.
- **Os dados do rascunho ficaram mais seguros**: o app agora pede ao navegador armazenamento
  **persistente** para projetos locais com conteúdo (sem isso, o navegador pode limpar os dados
  sob pressão de disco, sem avisar).

### Paleta de comandos, atalhos com mapa e uma barra de status

- **Ctrl+K** abre a paleta de comandos: digite parte do nome de um documento, de uma tela ou de
  uma ação (baixar .qualilab, pesquisar em tudo) e vá direto. Num corpus de 100+ documentos, é
  mais rápido que qualquer menu.
- **?** mostra o mapa de atalhos de teclado — eles existiam (Ctrl+Z, Delete, setas nas árvores)
  e não havia onde descobri-los.
- **Barra de status** no rodapé: o "✓ salvo", a fila de envio da nuvem, o uso do armazenamento
  do rascunho e a versão saíram do cabeçalho para um rodapé fino, sempre no mesmo lugar. O
  cabeçalho ficou só com o que é navegação e identidade.
- Apagar um grifo agora mostra um aviso discreto com **desfazer** (8 segundos), em vez de exigir
  atenção a mais um diálogo.

### Cabeçalho reorganizado e dois nomes melhores

- As telas do cabeçalho estão **agrupadas por assunto** (codificar · ler e organizar · analisar ·
  publicar), com divisórias finas; a aba ativa é marcada por um sublinhado, não mais por um
  bloco cheio.
- **"Codificar Automaticamente" agora se chama "Auto-codificação"**, e **"MCP/RAG" agora se
  chama "Explorar com IA"**. As telas são as mesmas; só os nomes mudaram (o antigo era o rótulo
  mais comprido da barra, e MCP/RAG é sigla de infraestrutura que não dizia nada a quem chega).
- O **tema ganhou o modo "automático"** (segue o claro/escuro do sistema) e é o padrão para quem
  nunca escolheu; o botão alterna automático → claro → escuro.
- Clicar no logotipo não abre mais o GitHub numa aba nova (o link segue no rodapé da tela de
  entrada).

### Primeiros passos mais fáceis

- **Corpus de exemplo em um clique**: num projeto sem documentos, o botão "experimentar com um
  corpus de exemplo" carrega um projeto sintético pequeno para você ver grifos, gráficos e
  relatório funcionando antes de trazer o seu material.
- Um card discreto de **primeiros passos** (enviar documento → criar código → grifar) risca os
  itens conforme você avança e some quando termina (ou no ✕, para sempre).
- As telas vazias passaram a dizer **o que fazer** para deixarem de estar vazias, e as telas que
  cruzam o projeto inteiro mostram um "carregando" de verdade em vez de parecerem vazias
  enquanto a nuvem responde.
- A pílula do projeto ganhou, no hub, um card **"Onde ficam os dados deste projeto"**, com a
  resposta honesta por modo (arquivo, nuvem, rascunho).

### Leitura e aparência

- **Largura de leitura** virou o padrão do leitor (coluna de ~65 caracteres, a regra tipográfica
  clássica); o botão de largura devolve a coluna cheia, e a sua preferência salva continua
  valendo.
- Hifenização automática em português no leitor; a troca de tema do leitor ficou suave.
- **Gráficos**: opção "**texturas nas barras**" (hachuras) para distinguir cores parecidas —
  útil para daltonismo, e sai junto no SVG/PNG exportado. Contagens grandes agora usam ponto de
  milhar (2.332). A **nuvem de palavras** passou a usar a serifada do leitor.
- Impressão do Relatório com margens de página e um rodapé com projeto, versão e data.
- Ícones do cromo (tema, busca, ações do documento) viraram desenhos de traço únicos, iguais em
  qualquer sistema — antes eram caracteres de texto, que cada sistema desenha de um jeito.
- Tamanhos de letra, cantos e sombras foram postos numa escala única; os textos da interface
  respeitam o tamanho de fonte configurado no navegador; e os menores textos subiram para um
  piso legível.

## 1.4.37 (23/08/2026)

### Lista de documentos embaralhada em projeto da nuvem que veio de importação

- **O que acontecia.** Num projeto da **nuvem** criado por importação em lote (abrir um
  `.qualilab`, "enviar para a nuvem", importar `.qdpx`, planilha ou Taguette), a lista de
  documentos saía numa ordem que não era nem a de importação nem a alfabética. Aparecia com
  mais força na **Reconciliação ▸ Categorias ▸ "(Todos os documentos)"**, que percorre o corpus
  inteiro: com 80 documentos a lista podia começar no meio, e achar um exigia rolar tudo. Não
  havia erro na tela, e o problema não aparecia em projeto montado documento a documento — só
  nos importados.
- **Por quê.** Ao importar, o servidor grava os documentos em blocos, e todos os do mesmo bloco
  ficam com exatamente o mesmo horário de criação. Como a lista era ordenada por esse horário,
  os empatados saíam em ordem imprevisível — e ela podia até mudar de uma abertura para outra.
- **O que mudou.** Os dois modos "(Todos os documentos)" da Reconciliação (Categorias e Códigos)
  passaram a listar em **ordem alfabética**, com números lidos como número (`turno 2` antes de
  `turno 10`) — a mesma regra que a lista de documentos da tela de Leitura já usava. A ordem que
  vem do servidor também ficou estável, então a mesma tela não muda de ordem sozinha.
- **O que ainda não mudou.** Na nuvem, a opção **"ordem de importação"** do seletor da lista de
  documentos continua sem conseguir reproduzir a ordem original do arquivo importado, pelo mesmo
  motivo acima. Ordenar por nome funciona normalmente.

### Grifo sobreposto podia mudar de cor sozinho (nuvem)

- **O que acontecia.** Quando dois códigos marcam o mesmo trecho, o leitor pinta o trecho com a
  cor de um deles. Na nuvem, a lista de trechos de um documento chegava sem ordem definida, e a
  cor escolhida dependia dessa ordem — então o mesmo trecho podia aparecer com uma cor hoje e
  com a outra ao reabrir o documento, sem nada ter mudado no projeto. (Trecho censurado nunca foi
  afetado: ele tem prioridade sobre os demais.)
- **O que mudou.** Os trechos passam a chegar sempre na mesma ordem, então a cor de um trecho
  sobreposto fica estável. A lista de trechos que aparece ao transformar um código em família
  também deixou de mudar de ordem a cada vez que o diálogo é aberto.

### Não dava para responder as categorias vendo o trabalho de todos

- **O que acontecia.** Na Codificação de um projeto coletivo, o filtro **"Ver:"** começa em
  **"Individuais (todos)"**. Nesse estado os códigos funcionam normalmente — você vê os grifos de
  toda a equipe e continua marcando os seus. As **categorias**, na mesma tela e no mesmo filtro,
  ficavam bloqueadas: os botões de valor apareciam e não respondiam ao clique. Como esse é o
  filtro em que a tela abre, na prática era impossível preencher atributo nenhum sem descobrir
  sozinho que era preciso trocar o filtro para "Minhas". O aviso que explicava isso ficava no
  alto do painel e saía de vista assim que você rolava até uma categoria com descrição longa.
- **O que mudou.** Em "Individuais (todos)" o campo passou a ser **seu**: mostra e edita a sua
  resposta, como em "Minhas". Logo abaixo dele aparecem, **apenas para leitura**, as respostas
  dos outros pesquisadores e o gabarito, quando existirem — assim o filtro que promete mostrar
  o trabalho de todos passa a mostrá-lo também nas categorias, e não só nos grifos.
- **O que continua igual, de propósito.** Ver **"Final / gabarito"** ou a resposta de **outro
  pesquisador** segue somente leitura. O motivo é que o app grava sempre no seu nome: editar ali
  mudaria a **sua** resposta enquanto a tela mostra a de outra pessoa. O gabarito continua sendo
  consolidado na Reconciliação.

### A nota do trecho aparece ao passar o mouse, e a busca volta a destacar onde você está

- **Nota ao passar o mouse.** A nota analítica de um trecho só era alcançável por clique (pelo
  menu do botão direito, ou pelo ● na Leitura ▸ Trechos), então quem estava lendo não tinha como
  saber que ela existia. Agora ela aparece na etiqueta que surge ao passar o mouse sobre o
  trecho, abaixo do código e do autor a que pertence. Notas longas são encurtadas.
- **A etiqueta ficou legível.** Ela juntava todas as codificações do trecho numa linha só, o que
  com três códigos de nome longo já saia ilegível. Agora é uma linha por codificação. Quando a
  codificação não tem autor registrado, aparece "sem autor" em vez de um campo vazio.
- **Busca do leitor.** A ocorrência em que você está voltou a ficar destacada. A busca achava e
  navegava normalmente, mas todas as ocorrências ficavam com a mesma aparência, então não dava
  para ver em qual delas você estava.

### Clicar num gráfico abria a Leitura na aba errada

- **O que acontecia.** Nos **Gráficos**, clicar numa barra ou numa célula (Frequência, Cobertura,
  Co-ocorrência e Código × atributo) leva à Leitura para mostrar os trechos daquele código. Ela
  abria na sub-aba **Documentos**, que mostra o documento inteiro — e o código em que você clicou
  simplesmente não aparecia. Era preciso trocar de sub-aba à mão, sem nada indicar isso.
- **O que mudou.** O clique passa a abrir direto na sub-aba **Trechos**, com o código (e, na
  co-ocorrência, o par) já selecionados, e o filtro de categorias do gráfico continua viajando
  junto.

### Clicar num trecho da Leitura abria o documento errado

- **O que acontecia.** Na **Leitura ▸ Trechos**, clicar num trecho deveria abrir a Codificação
  naquele documento, rolando até o trecho. Em vez disso abria o documento que **já estava
  aberto**, e o trecho nunca era alcançado. O mesmo valia para o botão **"codificar →"** da
  Leitura ▸ Documentos e para o salto da **busca global**: sempre que a navegação precisava
  trocar de tela **e** de documento ao mesmo tempo, o documento não trocava.
- **Por quê.** O endereço da página (o que aparece depois do `#`) guarda a tela e o documento.
  Ao trocar de tela, o app gravava nesse endereço o documento **anterior**, e em seguida lia o
  próprio endereço de volta — desfazendo a troca que o clique tinha acabado de fazer.
- **O que mudou.** A troca de tela e de documento passou a ser gravada de uma vez só, e o app
  deixou de tratar como ordem sua a mudança de endereço que ele mesmo acabou de fazer. Continuam
  funcionando normalmente o botão **voltar** do navegador e abrir um link colado.

## 1.4.36 (22/08/2026)

### Reconciliação de categorias: a mesma resposta deixou de aparecer como divergência

- **O que acontecia.** Numa categoria do tipo **Caixa de Seleção**, o app guarda os valores
  marcados num campo só, na ordem em que você clicou. A Reconciliação comparava esse campo como
  texto puro, então `T1 | T3` e `T3 | T1` — a **mesma** resposta — apareciam como respostas
  diferentes. Ninguém via erro nenhum: parecia divergência legítima entre codificadores,
  justamente na categoria de múltipla marcação, que é onde comparar equipe mais importa.
- **O que mudou.** A comparação passou a ser por conjunto de valores marcados: a ordem não conta
  mais. Isso vale também para o que já estava gravado — arquivos antigos e projetos vindos de
  outra ferramenta. E as respostas novas passam a ser gravadas sempre na ordem da lista de
  opções, para a tela mostrar sempre a mesma coisa.

### A Reconciliação passou a dizer se os codificadores concordam ENTRE SI

- **O que acontecia.** A única pergunta que a tela sabia fazer era "esta resposta é igual ao
  gabarito?". Num projeto recém-importado, em que ninguém consolidou gabarito ainda, isso pintava
  **todo mundo de ✗ vermelho** — a tela acusava desacordo onde não havia nada com o que comparar.
- **O que mudou.** Enquanto não há gabarito, cada categoria (e cada documento, no modo "todos os
  documentos") diz se os codificadores **concordam** ou **divergem** entre si, e com quantos
  valores distintos. O marcador de cada resposta fica neutro (·) em vez de vermelho. Resposta em
  branco não conta como divergência: não responder não é discordar.

### Quem só responde categorias agora aparece no "Ver:"

- A lista de codificadores saía apenas das codificações de trecho, então um pesquisador que
  preenche atributos do documento sem grifar nada simplesmente não existia para o app: não
  aparecia no seletor "Ver:" nem era nomeado na Reconciliação.

## 1.4.35 (22/08/2026)

### Correção de segurança: abrir um `.qualilab` de terceiro não expõe mais a sua sessão

- **O que acontecia.** Cada trecho codificado tem um identificador interno. Ao montar o
  **Relatório ▸ Interativo ATI**, o app colava esse identificador dentro da página que ele gera
  sem tratá-lo como texto. Num arquivo preparado de má-fé, esse campo podia trazer instruções em
  vez de um identificador — e elas passavam a rodar dentro da prévia, com os mesmos poderes da aba
  do QualiLab: alcance à **sua chave de IA** guardada no navegador e à **sua sessão da nuvem**. A
  mesma página é a que o botão "Exportar HTML" entrega, então o arquivo hostil também fabricava um
  relatório hostil para quem o recebesse.

- **A quem isso alcançava.** Só a quem abrisse um `.qualilab` recebido de outra pessoa **e**
  entrasse na aba Relatório. Arquivo produzido pelo próprio QualiLab nunca teve esse conteúdo, e
  nada no seu projeto foi alterado por esta correção.

- **O que mudou, e são duas barreiras independentes.** O identificador passou a ser tratado como
  texto, então a instrução nunca chega a existir na página — e é essa metade que protege também o
  **HTML exportado**, que roda fora do QualiLab e onde não há mais nada a socorrer. Além dela, a
  prévia do relatório passou a rodar **isolada** da página do app: o clique no grifo e o filtro da
  legenda continuam funcionando, mas sem alcance ao que está fora dela.

- **Se você abriu arquivos de origem desconhecida**, vale trocar a chave de IA em *Minha Conta* —
  era a informação sensível ao alcance. A recomendação é de prudência: não há indício de que isso
  tenha ocorrido.

- Achado numa inspeção de segurança do código, e preso por um teste que reproduz o ataque e
  confirma que ele falha.

## 1.4.34 (19/08/2026)

### Na Reconciliação, agora dá para dizer "concordo", e não só "aceito no gabarito"

- **Concordo com este código.** Cada grupo da aba Códigos ganhou um botão que registra que **você**
  também aplicaria aquele código àquele trecho. Ele cria uma codificação sua na sua camada
  individual e **não** encosta no gabarito. Até agora a tela só oferecia consolidar no gabarito, que
  é ato de **administrador**: para quem apenas codifica, a Reconciliação era uma tela de leitura com
  um botão que o servidor recusava. O placar do grupo sobe na hora ("2 de 3" vira "3 de 3 ·
  consenso"), e um **desfazer** ao lado remove a concordância.

- **Concordar não se confunde com codificar.** A codificação criada pelo botão fica marcada como
  concordância, porque concordar aqui é decidir **vendo a resposta dos outros** — útil para fechar a
  reconciliação, mas não é a mesma evidência que duas pessoas chegando ao mesmo trecho de forma
  independente. É essa distinção que faz o **desfazer** apagar só a concordância e nunca o trabalho
  que você fez lendo o documento: se o trecho já tem uma codificação sua, o card diz "codificação
  sua" e não oferece o botão.

- **Codificação sugerida por IA passou a ficar registrada como tal.** Quando você aprova uma
  sugestão em "Sugerir Codificação", a linha guardada agora diz que nasceu de uma sugestão de
  modelo. Antes ela ficava idêntica a uma codificação feita à mão, e a informação existia só na
  conversa salva. Nada muda no que você vê ou faz; muda o que o seu projeto consegue dizer sobre si
  mesmo depois. A aba "Repetir Codificação" **não** entra nessa conta, porque não passa por modelo
  nenhum: ela procura ocorrências idênticas de um texto.

- Essa marca **viaja no `.qualilab`** (exportar e reimportar preserva) e, na nuvem, **não pode ser
  reescrita** depois que a linha é criada.

### Codificar trechos direto de uma planilha

Quem organiza o material numa planilha — uma linha por documento (uma lei, um acórdão, uma
entrevista) e uma coluna por tema, com o excerto copiado na célula — agora traz isso para dentro do
QualiLab de uma vez, em **importar ▾ → planilha (.csv / .xlsx → codificar trechos)**. É o terceiro
caminho de planilha, e o único que **codifica**: o primeiro cria documentos, o segundo preenche
categorias, este marca trechos.

Cada linha aponta um documento que **já existe** (casado pelo nome, como o de categorias), e cada
coluna que você marcar com um código vira um trecho **localizado dentro do texto daquele documento**
e codificado ali. Não é preciso reformatar a planilha para "uma linha por trecho".

- **O trecho é procurado no texto e ancorado no lugar certo** — não entra como citação solta. É o
  mesmo mecanismo de localização que já traz os trechos de um `.qdpx` e o que a IA sugere, com a
  mesma tolerância a hifenização e a OCR imperfeito.
- **Trecho que não bate com o texto fica de fora e é listado**, com a linha e a coluna: um resumo
  escrito por você em vez da citação literal, ou um erro de digitação, não é chutado para um lugar
  aproximado. O resto da planilha entra normalmente.
- **A tela mostra o que vai acontecer antes de gravar**: quantas linhas casaram um documento,
  quantos trechos serão codificados, quais códigos serão criados e quais linhas não encontraram
  documento nenhum.
- **Coluna sem código correspondente pode criar um código novo**, usando o título da coluna como
  nome.
- **Reimportar a mesma planilha não duplica.** Um trecho que já está codificado com aquele código
  naquele lugar é reconhecido e pulado — então dá para acrescentar linhas e importar de novo.
- Em projeto **coletivo**, você escolhe se está gravando no **gabarito da equipe** (administrador)
  ou na **sua camada**.

O passo a passo está no [manual](https://luizpf42.github.io/QualiLab/manual.html).

> **Precisa fazer alguma coisa?** Se você usa a nuvem do QualiLab (o modo padrão), **não**: a
> atualização do banco já foi aplicada. Se você aponta o app para um **Supabase próprio**, rode o
> `supabase/schema.sql` deste repositório novamente no SQL Editor do seu projeto — ele é
> idempotente, rodar de novo não causa efeito colateral. Em rascunho e em arquivo `.qualilab` não há
> banco nenhum, e nada muda.

## 1.4.33 (17/08/2026)

**Os atributos dos seus documentos deixaram de sumir na importação de `.qdpx`.**

- **Atributo gravado no próprio documento agora é lido.** O formato REFI-QDA aceita que o valor de
  um atributo (tipo, ano, tribunal, situação) fique em **dois lugares** do arquivo: colado no
  documento, ou dentro de um "caso" que aponta para ele. O QualiLab só lia o segundo — e é o
  primeiro que o **QualCoder** usa. Quem importava de lá via os nomes dos seus atributos
  aparecerem na tela de categorias e **todos os campos em branco**, sem nenhum aviso de que os
  valores estavam no arquivo. Agora as duas formas entram, inclusive em documentos PDF.

- **Categoria que chega vazia é dita no resumo da importação, pelo nome.** Se o arquivo declara um
  atributo e nenhum documento recebe valor, a mensagem ao fim da importação nomeia a categoria e
  sugere conferir na ferramenta de origem. Pode ser normal — você pode ter criado o atributo e
  nunca o preenchido —, mas antes esse caso era **silencioso**, e era assim que uma perda de dados
  passava por importação bem-sucedida.

- **Quando os dois lugares discordam, vale o que está no documento.** O valor colado no documento
  fala dele; o do "caso" fala de um agrupamento que pode reunir vários documentos. Antes vencia,
  sem critério nenhum, o que o arquivo listasse por último.

## 1.4.32 (16/08/2026)

### Você decide se o seu projeto usa IA, e isso passa a ser dito no relatório

**Todo projeto novo pergunta, e nasce sem IA.** Ao criar um projeto — na nuvem, em arquivo ou como
rascunho — o QualiLab pergunta se os recursos de IA devem ficar disponíveis. Nenhuma opção vem
marcada, e a resposta padrão é não ativar. Dá para mudar quando quiser, em **Projeto → Recursos de
IA**, ou clicando no selo que fica no cabeçalho, entre a pílula do projeto e o seu nome.

São três escolhas, e a do meio existe para pesquisa coletiva: **Ativados** (todo mundo), **Só para
administradores** (os pesquisadores não têm as telas de IA; a coordenação continua com elas) e
**Desativados** (ninguém, você inclusive).

Com a IA desativada, as telas de IA somem, junto com a configuração que só serve a elas (o Memo
para a IA e os Prompts salvos). O que **fica** é o registro do que já houve: as conversas salvas e
a memória do projeto continuam onde estavam. Conversa de IA também não entra num projeto que a
desativou, nem por importação — o resumo diz quantas ficaram de fora, e por quê.

**A decisão acompanha o projeto.** Ela vai dentro do `.qualilab`: salvar como arquivo, reabrir
depois ou enviar para a nuvem preserva o que você escolheu. Importar material de um projeto sem IA
para dentro de um projeto com IA ativa **não** muda a sua configuração, mas o resumo avisa que
aquele material vinha de um projeto assim.

**Nova declaração no Relatório**, ligada por padrão, na caixa *"incluir informações sobre uso de
IA"* (ao lado da de revisão cega). Ela sai nas três saídas — Relatório Padrão, Relatório Interativo
e Web Annotation — e diz **o que o projeto registra**, nunca uma promessa: se os recursos
estiveram disponíveis, e quantas conversas e memórias existem. Um projeto que ativou a IA e nunca
a usou não é descrito como tendo usado; um que nunca ativou diz exatamente isso, sem data.

> **O que isto não é, e está escrito na tela também:** não é um bloqueio técnico. Qualquer pessoa
> pode copiar um trecho para outra ferramenta, e o QualiLab não tem como impedir. O que muda é que
> o trabalho **em massa** deixa de caber dentro do aplicativo — e é o volume que desloca a
> concordância entre codificadores, não uma consulta avulsa. Quem desativa a IA não deve ler
> "100% manual" como prova de coisa alguma.

### Nova tela: MCP/RAG, em que a IA busca o material sozinha (experimental)

Nas outras telas de IA **você monta o recorte** antes de perguntar: escolhe documentos, códigos,
escopo, e a IA recebe aquilo pronto. Nesta é o contrário — você pergunta, e a IA **procura o
material**, pedindo o que precisa por meio de ferramentas de leitura (ler um documento, buscar um
termo, listar os trechos de um código, ver os memos). **Cada pedido aparece na tela**, com a
ferramenta, os argumentos e um resumo do que voltou.

Isso muda o tipo de pergunta que cabe: dá para perguntar sobre o corpus inteiro sem saber de
antemão onde está a resposta. *"Que documentos falam de prazo, e como o tema aparece em cada um?"*

Todas as ferramentas são de **leitura**: nenhuma cria, altera ou apaga nada. A censura vale como
em todo lugar, e a tela mostra o que de fato foi pedido — se a resposta afirmar algo que nenhuma
leitura sustenta, a lista de chamadas denuncia. Precisa da sua chave, e consome mais que as outras
telas, porque cada pergunta vira várias idas ao provedor.

> **Ela é experimental, e o app diz isso nela.** Funciona e não altera nada, mas é a superfície
> mais nova do QualiLab: o formato das respostas e o conjunto de ferramentas ainda podem mudar
> entre versões. Não a use como o único registro de uma análise — o que quiser guardar, guarde em
> memo ou no relatório. Está documentada na seção 17.6 do manual.

## 1.4.31 (16/08/2026)

### O editor de categorias agora tem um "Salvar" — e não grava mais sozinho

**Leia esta seção antes de editar uma categoria.** O cartão onde você define uma categoria (nome,
tipo, descrição, valores) não tinha nenhum botão: o **nome** e a **descrição** eram gravados a
cada tecla digitada. Não havia como saber se tinha salvado, e um esbarrão no campo já mudava o
esquema do projeto — sendo que a descrição é a instrução de codificação que a sua equipe segue e
que entra no prompt das telas de IA.

Esses dois campos passaram a ser um **rascunho**: só vão para o projeto quando você clicar em
**Salvar**, no canto inferior do cartão. Enquanto houver algo por salvar, o botão fica em
destaque e aparece um **descartar** ao lado, que devolve os campos ao que está gravado; sem nada
pendente, ele mostra **"Salvo ✓"**.

O que você escreveu não se perde ao trocar de tela e voltar. E quando o painel "Gerenciar esquema
de categorias" está recolhido, um aviso no título dele diz que há alteração não salva. O resto do
cartão — o tipo, os valores, as caixas "Não informado" e "Outros" — continua valendo na hora,
porque são cliques que você desfaz clicando de novo.

### O cartão de categoria ficou legível no painel lateral

Na aba **Codificação**, dentro de "Gerenciar esquema de categorias", o campo do **nome** dividia a
linha com o seletor de tipo e sobrava para ele menos de um terço da largura: cabiam poucas letras
e o nome da categoria ficava cortado. Agora, quando o painel é estreito, o nome ocupa a linha
inteira e o tipo desce para a linha seguinte. Na tela larga nada muda.

### Os botões de salvar ganharam cor

Em vários lugares o botão que **grava** o que você acabou de escrever tinha a mesma aparência dos
botões comuns ao lado. Ganharam destaque: **Salvar** o nome de um código (no painel de cores),
**Salvar** o nome de exibição e o nome de um projeto em *Minha conta*, e **Renomear** o projeto no
painel do projeto.

### Saiu a opção de cor "cinza" dos códigos

A cor de uma família de código podia ser **cinza**, e quase ninguém usava — além de disputar a
leitura com o **preto**, que marca censura. O botão saiu; continuam o anel de matiz, a saturação,
o preto e a "cor automática". **Códigos que já estavam em cinza continuam cinza**: para trocar,
use "cor automática" e depois escolha a cor que quiser.

## 1.4.30 (16/08/2026)

Esta versão corrige três defeitos da importação de `.qdpx` do **ATLAS.ti**. Como na 1.4.28, os
três eram silenciosos: o material entrava, nada dava erro, e o resultado parecia uma propriedade
da sua pesquisa.

### Trechos do ATLAS.ti chegavam cortados no meio da palavra

Parte dos trechos entrava com o texto interrompido depois de 70 caracteres, muitas vezes no meio
de uma palavra. Eles não pareciam defeituosos: a citação estava lá, só que pela metade — e, ao
contrário de um trecho que o QualiLab não conseguiu localizar, esses não recebiam marca nenhuma.

O texto completo estava dentro do arquivo o tempo todo. O ATLAS.ti guarda a citação de duas
formas, e o QualiLab estava lendo o **rótulo de prévia**, que é curto por natureza, em vez da
citação. Num projeto real de 119 documentos, os trechos afetados ganharam em média **474
caracteres** a mais.

Quando o arquivo de origem realmente não traz a citação inteira — o que acontece com marcações
feitas por retângulo sobre a página —, o trecho continua entrando pelo rótulo curto, mas o resumo
da importação passa a **avisar**, dizendo quantos são e em quantos caracteres o programa de
origem cortou. Antes eles passavam calados.

### As notas do ATLAS.ti agora ficam no código que elas explicam

O ATLAS.ti registra quais notas explicam quais códigos. Essa ligação era ignorada, e todas as
notas chegavam empilhadas num **único memo do projeto** — num caso real, 24 notas somando 28 mil
caracteres num texto só, que ninguém lê. Agora cada uma vai para o memo do código a que o arquivo
a amarra, que é onde você procura quando a dúvida aparece. Notas sem dono continuam no memo do
projeto.

Quando a mesma nota explica mais de um código, ela é **copiada** em todos eles, com uma linha
dizendo com quais outros ela é compartilhada.

### O resumo da importação contava memos que o projeto não recebia

A mensagem ao fim da importação anunciava mais memos do que de fato entravam — num caso real, 159
anunciados contra 94 no projeto —, porque contava antes de descartar as repetições. Agora o número
é o que você encontra no projeto.

E quando um trecho não pode ser localizado no texto, a **nota analítica** dele cai junto. Isso
sempre aconteceu, mas em silêncio; o resumo agora diz quantas notas foram nesse mesmo saco.

**Se você importou um `.qdpx` do ATLAS.ti antes desta versão, refaça a importação — inclusive se
já refez por causa da 1.4.28.** As citações completas e as notas nos códigos só chegam numa
importação nova. E, como importar **acrescenta** ao que já existe, não repita a importação por
cima do projeto atual: crie um projeto novo, ou use "Limpar conteúdo" no painel do projeto antes.
O seu `.qdpx` está intacto — o problema sempre foi a leitura, nunca o arquivo.

## 1.4.29 (16/08/2026)

### As fontes do QualiLab nunca carregaram — agora carregam, e sem chamar ninguém

A folha de estilo pedia três fontes ao Google (Newsreader para a leitura, Inter para a interface,
JetBrains Mono para os números), e essa linha estava numa posição em que o navegador simplesmente
a ignora. Resultado: desde a primeira versão o app rodava com as fontes de reserva do seu sistema,
sem nada avisar. Se a sua tela parecia certa, é porque o seu computador já tinha alguma delas
instalada.

Agora as três **viajam dentro do arquivo**. Duas consequências, e a segunda é a que importa:

- o texto passa a ser exibido na tipografia que a ferramenta escolheu, em qualquer computador —
  o leitor, em especial, deixa de cair no Georgia;
- o QualiLab **não pede nada ao Google**, nem a nenhum outro servidor, para se desenhar. Pôr a
  linha "no lugar certo" teria custado três requisições a cada abertura, entregando o seu IP —
  inclusive no modo arquivo, onde a promessa é que nada saia da sua máquina. Ele continua abrindo
  sem falar com ninguém.

O arquivo ficou cerca de 190 KB maior por causa disso. Os ícones da interface continuam vindo do
sistema, como antes.

### O custo estimado da IA em "Definir Categoria" era muito menor que o real

O número de tokens e o custo mostrados no ⚙ Configurar Prompt contavam **só a última chamada** da
rodada. Antes dela, a tela dispara uma chamada por caso de treino, e cada uma leva o **documento
inteiro** — que é justamente o que domina o gasto. Com doze casos e documentos de 20 mil
caracteres, o valor anunciado era cerca de 85 vezes menor que o cobrado; com acórdãos longos, mais
de 300.

O que mudou:

- a estimativa agora soma **todas** as chamadas da rodada, e a nota ao lado diz quantas são e por
  que a localização é a parte cara. A barra continua medindo a maior chamada — é ela que decide se
  o material vai ser cortado —, e isso passou a estar escrito;
- o **teste nos documentos guardados**, que é outro clique e outra rodada de chamadas, ganhou
  estimativa própria: até aqui ele não aparecia em número nenhum;
- a mesma correção conserta a **avaliação cega** da aba Sugerir Categorização, cuja estimativa
  parava de crescer depois de certo tamanho de corpus.

Nenhuma tela ficou mais cara: o que mudou é o que se anuncia antes de gastar.

### Reimportar o mesmo projeto não empilha mais as conversas e as memórias de IA

Trocar o corpus de um projeto ("Limpar conteúdo" e importar de novo) duplicava as conversas salvas
e o diário de insights a cada vez — três importações, três cópias de cada. Documentos, códigos e
trechos nunca tiveram esse problema; essas duas coleções são as únicas que sobrevivem de propósito
ao "Limpar conteúdo", para que o conhecimento do estudo não morra junto com o corpus antigo.

Agora o que já está no projeto não entra de novo, e o resumo da importação diz quantas conversas e
memórias foram reconhecidas como repetidas — em vez de anunciar como gravado o que veio no
arquivo.

## 1.4.28 (14/08/2026)

Esta versão corrige quatro defeitos de importação e devolve o PDF original. Os quatro tinham a
mesma característica: **nenhum deles dava erro**. O material entrava, a tela mostrava números, e
o resultado parecia uma propriedade da sua pesquisa. Se você importou de alguma dessas
ferramentas, vale ler a seção correspondente até o fim — algumas pedem uma reimportação.

### Importação do ATLAS.ti: cada trecho entrava duas vezes, e uma das cópias vinha cortada

Quem importava um `.qdpx` do ATLAS.ti com documentos em PDF recebia o projeto **dobrado**. Cada
trecho codificado aparecia duas vezes: uma com a citação inteira e outra com o texto cortado no
meio de uma palavra. Na tela isso aparecia como um par quase idêntico, e a *Reconciliação* pedia
para escolher entre duas versões do mesmo trecho, como se dois codificadores tivessem discordado.

A causa está no arquivo, não no seu trabalho: o ATLAS.ti descreve cada citação de PDF duas vezes,
uma pela posição na página e outra pela posição no texto, e o QualiLab estava importando as duas
como se fossem trechos diferentes. A cópia extra saía cortada porque o rótulo curto que o
ATLAS.ti guarda ali tem no máximo 70 caracteres, e era dele que o texto estava sendo tirado.

Num projeto real de 119 documentos, o mesmo arquivo produzia **9.563 trechos; agora produz
4.971** — quase o dobro do que havia. Como a codificação é o que alimenta os *Gráficos*,
frequência, cobertura, nuvem de palavras e a matriz de co-ocorrência estavam todas medindo esse
excesso.

Agora cada citação entra uma vez, com o texto inteiro, e o fim da importação diz quantas vinham
descritas duas vezes no arquivo.

**Se você importou um `.qdpx` do ATLAS.ti antes desta versão, refaça a importação — mas não por
cima do projeto atual.** Importar **acrescenta** ao que já existe, então repetir a importação no
mesmo projeto somaria uma terceira cópia em vez de consertar. Crie um projeto novo e importe
nele, ou use "Limpar conteúdo" no painel do projeto antes de importar de novo. O seu `.qdpx`
está intacto: nada se perdeu nele, o problema era só a leitura.

### Importação do Taguette: o texto vinha com marcação e os grifos caíam no lugar errado

Quem importava um projeto do Taguette (`.sqlite3`) recebia duas coisas quebradas, e nenhuma delas
avisava nada.

O documento chegava com o código HTML à mostra — o leitor exibia `<p><b>CÂMARA DOS
DEPUTADOS</b></p>` no lugar do texto. E **todos os trechos codificados ficavam ancorados fora do
lugar**: o Taguette conta a posição dos grifos de um jeito diferente do QualiLab, e essa
diferença não era traduzida. O desvio não era de um caractere: ele cresce ao longo do documento,
então o trecho aparecia grifado a parágrafos de distância de onde deveria. Num projeto real de 45
documentos, nenhum dos 278 trechos estava no lugar certo.

Agora o texto entra limpo e cada trecho ancora onde você o marcou no Taguette. A mensagem do fim
da importação também passou a dizer o que não coube: grifos que estavam sem nenhuma tag (no
QualiLab todo trecho precisa de um código) e trechos cujo texto não confere com o documento.

Se importou antes desta versão, **reimporte** (num projeto novo, ou depois de "Limpar
conteúdo"): a codificação antiga está deslocada, e hoje não existe uma migração que a reancore no
lugar certo.

### Importação do Zotero: referências duplicadas trocavam de PDF

Se a sua biblioteca do Zotero tinha duas entradas para a mesma referência — algo comum, e por
isso o próprio Zotero tem a ferramenta "Itens duplicados" —, uma delas era importada com **o
texto do outro artigo**, embaixo do título, da referência e do memo corretos. Nada avisava.

Agora cada referência entra com o PDF dela. Se você importou do Zotero antes desta versão e a sua
coleção tinha duplicatas, vale conferir esses documentos: o texto pode não ser o da referência
que está no memo.

### Trechos do ATLAS.ti que iam parar em outra página

Quando o mesmo texto aparece mais de uma vez num documento — comum em projeto de lei, com o texto
da ementa repetido no corpo do artigo —, o QualiLab colocava o trecho na **primeira** ocorrência,
mesmo que o ATLAS.ti dissesse que ele estava em outra página.

O trecho continuava com o texto certo, o código certo e a nota certa: só ficava no lugar errado do
documento. É o tipo de erro que não se percebe lendo o trecho, e que só aparece ao voltar ao
documento para ver o contexto — que é justamente o que se faz ao escrever.

Num projeto real de 2.658 citações, **17 estavam em outra página**, espalhadas por 15 dos 119
documentos. Em um deles, a expressão "terrorismo ambiental" foi para a página 1 enquanto o
ATLAS.ti a marca na página 2 — e ela aparece seis vezes naquele documento.

O ATLAS.ti sempre disse em que página cada trecho está; o QualiLab é que não usava essa
informação. Agora usa: a busca começa pela página indicada e só depois olha o resto do documento.

O fim da importação também passou a contar as **citações que estavam sem nenhum código**. No
ATLAS.ti é legítimo marcar um trecho e classificá-lo depois; aqui todo trecho precisa de um
código, então essas não entram — e antes sumiam sem aparecer em lugar nenhum. No projeto real
eram 213, 8% das marcações.

### O PDF original agora fica ao importar um `.qdpx`

Um `.qdpx` traz os PDFs dentro dele, e o QualiLab estava jogando fora todos. O texto entrava e o
documento original desaparecia — em um projeto real, nos 119 documentos.

Com isso, três coisas simplesmente não funcionavam em nada que tivesse vindo de um `.qdpx`:

- **🗎 ver original**, para conferir o trecho na página como ela é
- **o número da página** ("p. 12") nos trechos da *Leitura*, no *Relatório*, na coluna do CSV e
  na exportação de anotações
- **⋯ → ler com OCR**, justamente onde mais falta: PDF escaneado entra sem texto, e o OCR é o que
  resolve — mas ele precisa do original, que tinha sido descartado

Agora o original é guardado, junto com o índice de páginas que o QualiLab já havia calculado
durante a importação. Isso também conserta a ida e volta do próprio QualiLab: exportar um projeto
com PDFs em `.qdpx` e reimportá-lo perdia todos eles.

**Na nuvem o QualiLab pergunta antes**, uma vez por projeto, porque ali o arquivo original passa
a ser acessível ao operador do servidor e aos outros membros — é a mesma pergunta que já aparece
ao enviar um PDF pelo "＋ enviar". Em rascunho ou arquivo, o PDF não sai da sua máquina. O fim da
importação diz quantos originais foram guardados.

Quem já importou antes desta versão e quer os originais precisa reimportar, com o mesmo cuidado
das seções acima: projeto novo, ou "Limpar conteúdo" antes.

### Reconciliação: em projeto importado ela dizia que havia um codificador só

A tela de *Reconciliação* existe para comparar o trabalho de pesquisadores diferentes. Em
qualquer projeto que tenha vindo de uma importação (`.qdpx`, `.qualilab` de outra pessoa,
Taguette, `.qdc`), ela mostrava **"1 de 1" em todos os grupos**, com um nome só ao lado de cada
trecho — mesmo com cinco pesquisadores no arquivo, e a borda de consenso nunca acendia.

A informação de quem codificou o quê nunca se perdeu: ela estava gravada e aparece corretamente
em outras telas, como o filtro "Ver:". Era a *Reconciliação* que estava olhando para o campo
errado.

Agora ela conta as pessoas certas, mostra o nome de cada uma nos trechos e volta a marcar
consenso quando todos concordam. **Nenhum dado precisa ser reimportado por causa disto**: é só
abrir a tela de novo.

O botão "Consolidar tudo feito por mim" continua contando só o que foi codificado nesta conta, e
por isso segue mostrando "(0)" num projeto que veio inteiro de uma importação. Isso é de
propósito: codificação importada não é sua, ainda que traga o seu nome. Para consolidar o que
veio no arquivo, use "Consolidar tudo", que diz no aviso que vai consolidar o trabalho de todos
os codificadores.

## 1.4.27 (14/08/2026)

### O código de confirmação do cadastro é aceito com o tamanho que tiver

Ao criar uma conta, o QualiLab pede o código que chega por e-mail. Esse código é gerado pelo
servidor, e o **número de dígitos dele é uma configuração do servidor**, não do aplicativo: pode
ser seis, pode ser mais. A tela supunha que eram sempre seis, e o estrago disso era silencioso.

Com um código mais longo, o campo **descartava os números que passassem do sexto, sem avisar**.
Como o botão "Confirmar e entrar" acendia assim que o sexto número entrava, parecia que faltava
só clicar — e a mensagem de erro que vinha depois ainda mandava conferir "os 6 dígitos", ou
seja, culpava você por um código que tinha digitado certo. Quem esbarrava nisso não tinha como
terminar o cadastro. Colar o código também podia falhar: se ele viesse com espaços no meio
(`294 709 20`), o campo cortava junto com os espaços e sobravam cinco números, com o botão
desabilitado e nenhuma explicação.

Agora a tela aceita o código do e-mail **com o tamanho que ele tiver**, ignora espaços colados
junto e só habilita o botão quando o que você digitou puder ser um código. Vale nos dois lugares
que pedem o código: a tela de cadastro e o passo de confirmação dentro de *Enviar para a nuvem*.

Se você tinha um cadastro parado nesse ponto, peça um código novo e digite todos os números
dele. Nada precisa ser refeito: as contas que ficaram pendentes continuam válidas.

## 1.4.26 (14/08/2026)

### A aba "Organizar Códigos" voltou a abrir

Desde a 1.4.22, abrir *Codificar Automaticamente ▸ Organizar Códigos* num projeto que já tem
trechos codificados derrubava a tela: no lugar do painel aparecia a faixa vermelha "Algo falhou
de forma inesperada". Não havia contorno, porque a falha acontecia ao montar a aba, antes de
qualquer botão. Nada se perdeu — a aba simplesmente não abria — e as outras quatro abas de
Codificar Automaticamente nunca foram afetadas.

A causa entrou junto com a correção de censura da 1.4.22, que passou a conferir cada citação
contra o texto do documento antes de mascará-la. Nesta aba o texto do documento não chegava à
conferência. A conferência continua valendo, e a amostra de trechos que a aba envia à IA sai
como sempre: mascarada onde há censura, inteira onde não há.

## 1.4.25 (13/08/2026)

### O QDPX passou a dizer três coisas que o padrão manda dizer

Uma leitura da especificação REFI-QDA (a mesma que define o `.qdpx` e o `.qdc`) encontrou três
pontos em que o arquivo exportado estava certo, válido, e mesmo assim calado. Nenhum deles
quebrava nada aqui: o efeito aparecia **na outra ferramenta**, ou na volta.

- **Família vira pasta de verdade.** No QualiLab, código com subcódigos agrupa e não recebe
  trechos. O padrão tem exatamente esse conceito, e ele viaja num atributo que o QualiLab
  escrevia sempre igual, então todas as famílias chegavam ao ATLAS.ti, ao MAXQDA e ao QualCoder
  como códigos comuns, prontas para receber trecho. Agora saem marcadas como pasta. (Se uma
  família tiver trecho próprio, coisa que só acontece com projeto vindo de fora, ela continua
  saindo como código: marcá-la como pasta produziria um arquivo internamente contraditório, que
  algumas ferramentas recusam inteiro.)

- **A marca de censura vai e volta.** Até agora o `.qdpx` levava os trechos censurados (ele é
  formato de trabalho e sai completo, isso não mudou), mas perdia a informação de *quais códigos
  são de censura*: reimportando o arquivo aqui, o trabalho de marcação tinha que ser refeito à
  mão. A marca agora viaja num conjunto de códigos, que é o mecanismo que o padrão oferece para
  isso, e a importação a restaura e diz quantos códigos voltaram marcados. Ferramenta que não
  preserva conjunto de códigos perde a marca, nunca o trecho.

- **O memo do projeto deixa de ficar solto.** Ele já saía no pacote, mas sem nada declarando a
  quem pertencia. Agora vai ancorado no projeto.

### O aviso de perda aparece na hora de exportar

O padrão pede que o software avise no momento da exportação quando o formato não carrega tudo,
"com o máximo de detalhe possível". O aviso que existia no menu era sobre privacidade (a censura
sai em claro), não sobre perda. Agora, ao exportar um `.qdpx`, o QualiLab lista o que fica para
trás **naquele projeto**: as codificações individuais quando já existe gabarito, as respostas de
categoria preenchidas por mais de uma pessoa, e as categorias de caixa de seleção (que viram
texto único, porque o formato não tem múltipla escolha). Projeto que não tem nenhuma dessas
situações não vê aviso nenhum. O `.qualilab` continua preservando os três casos.

### Também

O README passou a declarar, como o padrão pede, a que partes dele o QualiLab reivindica
conformidade: as duas, projeto (`.qdpx`) e livro de códigos (`.qdc`).

## 1.4.24 (11/08/2026)

### Definir Categoria: "Não informado" deixa de ser tratado como resposta suspeita

No **Definir Categoria**, antes de escrever o verbete a IA faz uma passada que procura, em cada
caso de treino, o trecho do documento que sustenta a resposta que você deu. Para um documento
respondido **"Não informado"** essa pergunta não tem resposta possível: a evidência ali é
justamente a *ausência* de trecho. A IA dizia isso corretamente, e o app então listava o caso em
**"Casos sem nada no texto que sustente a resposta"**, cuja explicação sugere engano de
preenchimento, resposta vinda de fora do documento ou extração ruim do texto. Nenhuma das três
era o caso, e você aparecia errado onde tinha acertado.

Agora esses documentos não vão para a passada de localização (o que também poupa uma chamada
paga por caso) e o cartão volta a listar só o que promete: resposta afirmativa sem respaldo no
texto. Eles **continuam** no material da indução, e com um papel próprio: são os casos negativos,
os que ensinam a regra a dizer *quando* marcar "Não informado" — a fronteira entre "o documento
não traz a informação" e "eu não encontrei". Antes eles chegavam à indução rotulados como
suspeitos, e era exatamente esse critério que o verbete tendia a não escrever.

Resposta de múltipla escolha que combina "Não informado" com algum outro valor segue indo para a
localização normalmente: ali ainda há o que procurar.

## 1.4.23 (11/08/2026)

### A tela de entrada diz que a nuvem padrão é lida por quem a mantém

Sob o cartão **Entrar na nuvem** agora aparece **"Dados visíveis para o desenvolvedor"**, com link
para o repositório do projeto. Quem sobe material para a nuvem padrão do QualiLab está confiando
esse material a quem administra aquele servidor, e isso precisava estar na tela onde a escolha é
feita, não só no manual. O aviso **não** aparece quando você conectou o seu próprio Supabase: ali
a frase seria falsa.

### Erro de servidor sem mensagem deixa de virar um símbolo sem sentido

Quando o servidor recusava uma operação sem dizer por quê, a tela mostrava `{}`. Aconteceu de
verdade no cadastro: duas falhas completamente diferentes do envio de e-mail chegaram como esse
mesmo símbolo, sem indicar se o problema era da sua conta ou do servidor. Agora aparece uma frase
que diz o que se sabe, que a ação não foi concluída e a quem recorrer.

## 1.4.22 (09/08/2026)

### A censura passa a falhar fechada quando perde a âncora

Uma revisão adversarial da 1.4.21 encontrou dois caminhos em que a censura podia deixar escapar
parte do conteúdo marcado, e os dois foram fechados:

- **Censura cuja posição gravada não corresponde mais ao texto** (por exemplo, o documento mudou
  por baixo da marcação sem o remapeamento acontecer): antes a máscara era aplicada na posição
  antiga e podia deixar visível parte do trecho sensível. Agora, quando o QualiLab detecta que
  uma censura não bate mais com o texto, ele **mascara o documento inteiro** nas superfícies que
  mascaram (prompt da IA, leitor de transparência, JSON W3C) e diz por quê — é barulhento de propósito: reaplique a censura naquele documento
  para voltar ao normal. O trabalho no leitor não é afetado.
- **Citação sem âncora válida**: um trecho codificado que perdeu a posição no texto podia sair
  com a citação gravada **crua** no JSON W3C, mesmo cobrindo conteúdo censurado. Agora a
  citação sem âncora sai como rótulo de censura.

### A avaliação às cegas fica cega de verdade

O prompt do modo cego (Sugerir Categorização e o teste da definição no Definir Categoria) não
leva mais a **memória do projeto** nem os **memos injetados**: são campos livres que podem
conter respostas humanas — inclusive memórias propostas pela própria IA numa rodada que viu os
valores preenchidos. O ⚙ Configurar Prompt mostra as duas seções como omitidas, com o motivo.

### Rodada de indução malsucedida não devolve documentos ao sorteio

No Definir Categoria, os documentos de treino passam a ser registrados como "já vistos" no
momento em que são **enviados**, e não só quando a indução termina bem. Antes, uma rodada em
que o modelo recusava a ferramenta de saída (ou uma falha no fim) deixava aqueles documentos
voltarem como **guardados** da rodada seguinte — e o placar media a definição em casos que já
tinham entrado num prompt dela.

## 1.4.21 (09/08/2026)

### A definição da categoria virou um verbete, e agora cabe escrevê-lo

O campo de descrição de uma categoria era de **uma linha só**, e a quebra de linha sumia na
exibição. Agora ele é um campo que cresce, e o texto aparece como você escreveu — no painel de
atributos, no Esquema e na Reconciliação.

Não é detalhe de conforto: esse campo é a **instrução de codificação**. É o mesmo texto que o
codificador humano lê e que a IA recebe no prompt. Uma definição só governando os dois.

### Avaliação às cegas: saber se a sua definição funciona

Na aba **Sugerir Categorização** há uma caixa nova, *Avaliação às cegas*.

No modo de sempre, a IA vê as respostas que você já preencheu e devolve só as diferenças. É
ótimo para completar corpus — e não serve para medir, porque o avaliador está vendo o seu
gabarito antes de responder.

Marcando a caixa, ela recebe **só o documento**, responde todas as categorias marcadas, e a
comparação é feita depois, aqui. Você recebe um **placar de concordância** com o seu gabarito,
separado por categoria. As divergências continuam disponíveis para aprovar uma a uma, só que
agora vindas de uma segunda opinião que não estava ancorada na sua.

O placar conta apenas os pares em que **os dois** responderam: onde a IA não respondeu não vira
erro, e onde você ainda não tinha respondido não entra na conta (vira sugestão de preenchimento).
Cada documento vira uma conversa separada, para que todos sejam avaliados nas mesmas condições —
por isso este modo custa mais que o normal, e a estimativa aparece no botão *Configurar Prompt*.

### Definir Categoria: escrever a instrução a partir do que você já respondeu

Aba nova em **Codificar Automaticamente**. Se você já respondeu uma categoria em algumas dezenas
de documentos, o critério que você aplicou está nessas respostas — o que falta é escrevê-lo.

A IA lê uma amostra **equilibrada** dos documentos já respondidos (com 90 "Não" e 10 "Sim", uma
amostra ao acaso ensinaria "quase sempre Não"), procura em cada um a passagem que sustenta a sua
resposta, e propõe o texto da definição, que você edita antes de aplicar.

Junto vêm três coisas que costumam valer mais que o texto: **os casos em que a regra proposta
discordaria de você** (ou a sua codificação está inconsistente ali, ou existe um critério que
você aplica sem ter percebido), **os pontos que os seus exemplos não decidem**, e **os documentos
em que nada no texto sustentava a resposta dada**.

Um punhado de documentos fica **separado desde o início** e não é mostrado à IA. Com um clique
você testa a definição neles e vê em quantos ela reproduziu a sua resposta; um botão refaz a
proposta incluindo os casos em que errou. Testar nos mesmos documentos que escreveram a regra
não diria nada — seria dar o gabarito antes da prova.

Requer chave própria de IA (**Minha conta**). Nada é gravado sem você clicar em aplicar, e o
teste roda sobre o texto que está no campo, não sobre o que está salvo.

### O endereço acompanha a tela: link para compartilhar, e o "voltar" funciona

O endereço da página passou a registrar a **tela**, o **documento aberto** e a **sub-aba**. Dá
para copiar o link e mandar a um colega, que abre no mesmo lugar, e o botão *voltar* do navegador
faz o que se espera dele.

## 1.4.20 (07/08/2026)

### Sugerir Categorização: filtrar os documentos que ainda não têm a categoria

Ao pedir à IA que preencha categorias, o trabalho de verdade está nos documentos em que o campo
ainda está **vazio** — mas a lista mostrava os documentos todos, e achar quais faltavam era
conferir um a um na aba Codificação.

Agora, ao lado de "todos" e "limpar", há **"sem valor (N)"**: um clique seleciona apenas os
documentos em que ao menos uma das categorias marcadas está vazia. Cada linha da lista também
diz quantas faltam ali, ou "completo" quando não falta nenhuma.

Por isso as **categorias agora vêm antes dos documentos** no painel: é a escolha delas que
define o que conta como "sem valor". Enquanto nenhuma estiver marcada, o botão fica desligado.

## 1.4.19 (06/08/2026)

### Confirmar o cadastro agora é um código digitado, não um link clicado

Quem criava conta com e-mail institucional podia receber **"link inválido ou expirado"** ao
clicar no e-mail de confirmação, mesmo tendo acabado de recebê-lo e sem ter clicado antes.

O motivo não estava no QualiLab. Servidores de e-mail corporativos (o da FGV, entre eles)
passam cada mensagem por um antivírus que **abre os links sozinho** para verificar se são
seguros. O link de confirmação só vale uma vez: quando a pessoa clicava, o antivírus já o
tinha gasto. A conta ficava confirmada, mas ela via um erro e não entrava.

Agora o e-mail traz um **código de 6 dígitos** em vez de um link. Você cria a conta, o
QualiLab abre uma tela pedindo o código, você digita e entra na hora. Um verificador
automático não tem como digitar um código, então o problema não se repete. A tela também
tem **"Reenviar código"**, para o caso de a mensagem demorar ou se perder.

Isso vale para os dois lugares onde se cria conta: a tela de acesso e o "Enviar para a
nuvem". Neste último, confirmar a conta deixou de descartar o envio pela metade — você
digita o código e segue de onde parou.

Se você guardou um e-mail de confirmação antigo, com link, ele continua funcionando.

## 1.4.18 (06/08/2026)

### O QualiLab abre sem internet

Sem conexão, abrir o QualiLab dava **tela em branco** — nem o aplicativo, nem uma mensagem
dizendo o que houve. O motivo: três bibliotecas pequenas, de que o app precisa antes de
desenhar qualquer coisa, eram buscadas na internet logo no começo. Sem elas, nada acontecia.

Agora elas vêm dentro do próprio arquivo. Sem conexão, a tela inicial aparece normalmente e
você pode criar um projeto em arquivo, abrir um `.qualilab` que já tenha ou usar o rascunho —
com um aviso de que o servidor não respondeu, em vez do vazio. Se você salvou a página no seu
computador, ela passa a funcionar de verdade offline.

Continuam exigindo internet, e avisam quando não conseguem: entrar na nuvem e as funções que
carregam bibliotecas maiores sob demanda — abrir PDF, Word e planilhas, reconhecer texto em
imagem (OCR) e a busca por sentido.

## 1.4.17 (06/08/2026)

Nada muda no aplicativo publicado aqui. Esta versão corrige a leitura assistida do corpus por um
agente, que é uma superfície do QualiLab **fora** deste app (ela vive no repositório do
assistente). O número sobe assim mesmo para que a versão mostrada no cabeçalho corresponda à
fonte de onde este arquivo foi gerado — se você estiver relatando um problema, é esse número que
identifica o build que o seu navegador carregou.

## 1.4.16 (06/08/2026)

### Categorias de número e de Sim/Não

Até agora, "número de páginas", "idade" e "valor da causa" só podiam ser **Texto Aberto**: o app
não ordenava por eles, e ao exportar chegavam ao MAXQDA e ao NVivo como texto — lá também sem
ordenar. Um "tem voto vencido?" virava uma lista de duas opções.

Agora há dois tipos novos no esquema de categorias:

- **Número** — campo numérico. Escreva como se escreve em português (`12,5`, `1.234`); o app guarda
  a forma canônica. O que não for número **não é aceito** (o campo fica vermelho e diz por quê) —
  é isso que mantém a categoria inteira valendo como número.
- **Sim/Não** — dois botões. Funciona como filtro e como eixo nos Gráficos, igual às outras
  categorias fechadas.

Os dois aceitam **"Não informado"**, como os demais tipos.

Na aba **Documentos** da Leitura dá para agrupar por uma categoria numérica, e as seções saem em
ordem de valor (9 antes de 10, e não o contrário).

### O tipo das categorias agora atravessa a exportação

Na exportação **QDPX**, número, Sim/Não e data saem **tipados** (Integer/Float, Boolean, Date) e
chegam ordenáveis nas outras ferramentas — antes tudo saía como texto. Uma ressalva importante:
isso só vale quando **todos** os valores daquela categoria cabem no tipo. Basta um "Não informado",
ou uma data sem o dia, para a categoria inteira voltar a sair como texto; um pacote com valor fora
do tipo declarado é recusado inteiro por importadores mais estritos, e perder o tipo é melhor do
que entregar um arquivo que não abre.

Na **importação**, o tipo declarado pela ferramenta de origem passou a ser respeitado. Antes, um
atributo numérico do NVivo com valores 1, 2 e 3 virava uma lista fechada de três opções, sem aviso.

### Também nesta versão

- Ao importar planilha ou atualizar categorias por planilha, a célula que não corresponde ao tipo
  escolhido é apontada na prévia ("número", "sim/não") em vez de entrar como texto.
- O **Sugerir Categorização** com IA passa a validar o valor contra o tipo: uma sugestão como
  "cerca de 40" não é mais aplicável a uma categoria numérica.

## 1.4.15 (06/08/2026)

### Grupos de documentos do ATLAS.ti chegam ao importar um `.qdpx`

Um projeto exportado do ATLAS.ti traz os **grupos de documentos** (e os de códigos) numa parte do
arquivo que o QualiLab ignorava. Eles sumiam sem aviso: quem importava um corpus organizado em
"Governo Lula I", "EIXO ENERGIA" e "Acordos sobre vistos" recebia os documentos soltos, e nada na
tela dizia que aquela organização tinha ficado para trás.

Agora **cada grupo de documentos vira valor de uma categoria** do tipo Caixa de Seleção, então um
documento que está em três grupos aparece com os três. Isso liga de graça o *agrupar por
categoria* na tela de Leitura e o filtro dos Gráficos. Se o grupo tiver o nome no formato
`Categoria::Valor` (que é como o ATLAS.ti batiza os grupos nascidos de uma categoria do QualiLab),
a categoria original é reconstruída com o nome dela: ida e volta sem perda.

**Grupo de códigos continua não virando família**, porque aqui a família é definida pela
hierarquia do próprio código (um código tem um pai só), e um grupo é uma lista solta em que o
mesmo código pode estar em vários. A diferença é que agora o resumo do import **diz pelo nome**
quais grupos de códigos ficaram de fora, em vez de silenciar.

## 1.4.14 (06/08/2026)

### Preencher categorias no Excel e trazer de volta

O CSV de **atributos por documento** (menu *exportar*) agora tem caminho de volta: preencha as
colunas na planilha e reimporte por **importar ▾ → planilha (.csv / .xlsx → atualizar categorias)**.
É o mesmo arquivo na ida e na volta — não há formato novo para aprender.

Serve para o que a tela faz mal: responder o mesmo atributo em 200 documentos. Na planilha isso é
arrastar uma coluna; no app, 200 cliques.

Antes de gravar, o QualiLab mostra **exatamente o que vai mudar**: quantas respostas serão
preenchidas, quantas alteradas (com o valor atual ao lado do novo), quantas já estão iguais, e
quais linhas não corresponderam a nenhum documento. Nada é aplicado antes de você aprovar.

Como ele se comporta, para você não ter surpresa:

- **Cada linha casa com o documento de mesmo nome.** Nome que não existe no projeto, ou que
  aparece em dois documentos, é ignorado e listado — o QualiLab não escolhe por você.
- **Nenhum documento é criado, renomeado ou excluído.** Para criar documentos a partir de uma
  planilha, o caminho continua sendo o outro item do menu.
- **Célula em branco não apaga nada**, porque o arquivo exportado vem em branco no que nunca foi
  preenchido. Há uma opção para quem quer mesmo esvaziar respostas.
- **Valor que ainda não está na lista de opções é acrescentado à categoria**, e a tela diz quais
  são antes — é onde você percebe um erro de digitação.
- **Coluna que não é uma categoria (como `n_trechos`) nasce ignorada**, e qualquer coluna pode
  virar uma categoria nova, escolhendo o tipo.

Em projeto coletivo, você escolhe se está preenchendo o **gabarito da equipe** (administrador) ou
a **sua resposta**.

Também nesta versão: botão desabilitado agora *parece* desabilitado (antes o "Aplicar" ficava
sólido mesmo quando não havia nada a aplicar).

## 1.4.13 (05/08/2026)

### Trecho codificado por várias pessoas deixa de ir repetido para a IA

Em pesquisa coletiva, é normal que o mesmo trecho seja marcado com o mesmo código por dois ou três
codificadores — e mais uma vez pelo gabarito, quando a equipe reconcilia. Isso são várias
codificações, mas **um pedaço de texto só**.

Na tela **Sugerir Codificação**, a lista de "trechos já codificados" que ia no prompt repetia a
mesma citação uma vez por codificador. Num projeto de três pessoas, essa parte do material saía
com o triplo do tamanho, sem acrescentar nada: você pagava por texto repetido e gastava com ele a
capacidade do modelo.

Agora cada pedaço de texto aparece **uma vez**. Dois códigos diferentes no mesmo trecho continuam
sendo duas entradas (são duas decisões de análise), e dois trechos com o mesmo texto em posições
diferentes continuam separados (são duas ocorrências).

A tela **Analisar com IA** e a amostra do **Organizar Códigos** já faziam isso; o que muda é que
agora as três telas — e a lista de trechos da **Leitura** — usam exatamente a mesma regra.

## 1.4.12 (05/08/2026)

### As telas de IA aceitam muito mais material

Até agora, cada documento entrava na análise por no máximo **dez páginas**, e o total de tudo que
você selecionasse não passava de **trinta e três**. O que excedia era cortado, com aviso na tela —
mas cortado.

Dois problemas nisso. O primeiro é o tamanho: um acórdão de sessenta páginas entrava pela sexta
parte. O segundo é pior, e era invisível: **o corte pega o começo do documento**, e num acórdão o
começo é o relatório, quem pediu o quê. A parte que decide fica no fim. Ou seja, o corte jogava
fora justamente o pedaço que responde à maior parte das perguntas, e errava sempre para o mesmo
lado.

Agora cada documento pode entrar com até **cerca de 130 páginas**, e o total chega a **200**. Um
documento longo cabe inteiro; uma seleção de vários cabe sem picotar.

Vale nas quatro telas de IA: Analisar com IA, Sugerir Codificação, Sugerir Categorização e
Organizar Códigos.

### O que isso custa

Material maior custa mais, e quem paga é você (a chave é sua). A estimativa continua aparecendo
**antes** de enviar, no ⚙ Configurar Prompt — vale olhar antes de mandar duzentas páginas. Os
avisos de corte continuam lá para quando o novo limite for atingido.

Um aviso honesto: cada modelo tem uma capacidade máxima própria, menor nos modelos locais
(Ollama) e nos mais antigos. Se você mandar material demais para um modelo pequeno, o erro virá
do provedor, não do QualiLab. Em caso de dúvida, selecione menos documentos.

## 1.4.11 (04/08/2026)

### Colunas da planilha podem virar o memo do documento

Planilha de pesquisa quase sempre tem uma coluna que não é dado nem atributo: "Observações",
"Parecer", "Resumo do caso" — o que **você** anotou sobre aquela linha. Até agora ela só podia
virar categoria, e texto longo em campo de categoria fica ilegível.

No modal de mapeamento há um papel novo: **Memo do documento**. Marque **uma ou várias** colunas.
Com várias, o memo é **costurado**: um bloco por coluna, na ordem em que elas aparecem na
planilha, separados por linha em branco — do mesmo jeito que a importação do Zotero monta o memo
com a referência, o resumo e as notas.

Cada bloco é identificado pelo **título da coluna** (numa planilha, o cabeçalho é a única coisa
que diz o que aquele texto é). Dá para desligar isso numa caixa de seleção, e o modal mostra uma
**prévia** do memo que vai sair, montada com a primeira linha preenchida — a costura fica visível
antes de importar, não depois.

Célula vazia não vira bloco vazio nem título órfão, e linha sem nenhuma das colunas preenchida
simplesmente não ganha memo. O resumo do import diz quantos memos entraram.

O memo cai na aba **Memos**, em **Documentos**, e é editável como qualquer outro.

## 1.4.10 (04/08/2026)

### Importar uma coleção do Zotero

Quem organiza a bibliografia no Zotero levava o corpus para o QualiLab um PDF de cada vez, e
redigitava autor, ano e periódico como categoria. Agora a coleção inteira entra de uma vez.

No Zotero: clique com o botão direito na coleção → **Exportar coleção…** → formato **Zotero RDF**,
com **Exportar arquivos** marcado. Ele cria uma pasta. No QualiLab, em **importar ▾ → pasta do
Zotero**, escolha essa pasta.

Cada referência com PDF anexado vira um **documento**, com o texto extraído do PDF do mesmo jeito
que no `＋ enviar`: "ver original", o número da página nos trechos e o OCR de páginas escaneadas
funcionam normalmente.

Você escolhe quais metadados viram **categorias** (autor, ano, periódico, idioma, tipo). A
**referência completa, o resumo e as notas** que você escreveu no Zotero vão para o **memo do
documento**, não para uma categoria: são texto seu *sobre* a fonte, e resumo em campo de categoria
fica ilegível.

O **ano** vira uma categoria de **Data**, então a aba **Tempo** dos Gráficos passa a funcionar.
Quando a data da referência é ambígua (`11/13/2014` pode ser 13 de novembro ou 11 de dezembro), o
QualiLab guarda **só o ano** em vez de chutar o dia.

O que fica de fora é dito pelo nome, antes e depois de importar: referência sem PDF, snapshot de
página web e notas avulsas sem referência. **Não vêm códigos nem trechos codificados** — uma
biblioteca de referências não tem isso, e as marcações feitas no leitor de PDF do Zotero não saem
na exportação dele.

## 1.4.9 (03/08/2026)

### Melhorias internas de produção do código do app

Nada muda na tela. Esta versão marca uma mudança na forma como o QualiLab é produzido: o
aplicativo publicado aqui passou a ser gerado e numerado de forma independente das ferramentas
que rodam dentro de assistentes de IA. Na prática, o que você usa fica mais previsível — cada
versão publicada aqui traz só o que diz respeito a este aplicativo.

## 1.4.8 (03/08/2026)

### O nome do documento não escorre mais por cima dos botões

Na tela **Codificação**, com a janela estreita (ou o painel da direita bem largo), o nome de um
documento longo passava por cima do "＋ enviar" e do "pesquisar": as letras ficavam sobrepostas
aos botões e a barra virava um borrão. Agora o nome é cortado com "…" quando não cabe, e os
botões continuam legíveis e clicáveis. O nome completo segue no tooltip e na lista que abre ao
clicar nele.

## 1.4.7 (01/08/2026)

### A nuvem cair não faz mais você perder trabalho

Antes, se o servidor não respondesse na hora de salvar, o QualiLab mostrava um aviso vermelho e a
alteração simplesmente não acontecia: cabia a você perceber, lembrar o que estava fazendo e refazer.
Numa conversa longa da tela **Analisar com IA**, isso custava a análise inteira.

Agora, quando a nuvem falha por um motivo passageiro (conexão caiu, servidor fora do ar, tempo
esgotado), a alteração **fica guardada neste navegador e continua aparecendo na tela**. Ela sobe
sozinha assim que a nuvem responder, e o cabeçalho mostra quantas estão aguardando — clique ali
para tentar na hora. Você pode continuar trabalhando normalmente enquanto isso, e **fechar a aba
não perde a fila**: ela volta quando você reabrir o projeto.

Vale para o trabalho do dia a dia: codificações, respostas de categoria, notas (memos), conversas
salvas da IA e o diário de memórias. Mudanças estruturais — criar ou excluir documento, mexer no
esquema de códigos, gestão do projeto e importações — continuam avisando na hora se falharem: numa
pesquisa coletiva, reaplicar esse tipo de mudança minutos depois produziria um estado que ninguém
pediu.

Se a nuvem **recusar** uma alteração de vez (por exemplo, o seu papel no projeto mudou, ou outra
pessoa excluiu o que você estava anotando), ela não some calada: aparece um aviso dizendo o que foi
recusado, com atalho para baixar um `.qualilab` antes de refazer.

Por consequência, o indicador `offline` do cabeçalho parou de dizer "alterações não estão sendo
salvas" — não é mais verdade.

## 1.4.6 (01/08/2026)

### A aba "Visualização" agora se chama "Leitura"

"Visualização" é o nome que a área costuma dar a gráfico, e gráfico é o que a aba ao lado faz. Com
o modo Documentos (abaixo), esta virou de fato a tela de **reler o que já foi codificado** — no
material ou no esquema. Nada mudou de lugar além do nome.

### Navegador de documentos

Até aqui, a única porta para o corpus era a lista suspensa no alto do leitor: todos os documentos,
na ordem em que foram importados, sem busca. Num `.qdpx` essa ordem é a das entradas dentro do
pacote — na prática, aleatória. Com 200 documentos, achar um era rolar a lista até dar sorte.

No lugar dela, um **navegador de documentos**, que aparece em dois lugares.

**No leitor (aba Codificação)**, o nome do documento virou um botão que abre a lista com:

- **filtro por nome**, ignorando acento e maiúscula;
- **ordenação** por nome (agora o padrão) ou pela ordem de importação;
- **agrupamento** por uma categoria — o efeito de "pastas", usando o metadado que você já
  preencheu, sem inventar estrutura nova;
- o **⚠︎** dos documentos com extração provavelmente ruim, com o motivo no repouso do mouse;
- teclado: **↑ ↓** percorrem, **Enter** abre, **Esc** fecha.

A escolha de ordenar e agrupar fica guardada no navegador e vale para os próximos projetos.

### A Visualização agora tem dois modos de leitura

A tela ganhou sub-abas, como os Gráficos: **▤ Documentos** e **✎ Trechos**.

**Trechos** é a Visualização de sempre: escolha um código e leia os trechos dele em todo o projeto.

**Documentos** é nova, e é o que faltava: o **documento inteiro**, com os grifos no contexto em que
foram feitos — a mesma leitura que o Relatório Interativo entrega ao avaliador, agora disponível
enquanto você trabalha. Passando o mouse num grifo você vê o código e quem o aplicou; clicando,
abre uma faixa com o caminho do código, a camada e a nota analítica, e um atalho para o trecho na
Codificação. A caixa **grifos** desliga todos de uma vez, quando você quer ler o texto limpo.

À esquerda, no mesmo lugar em que as outras telas põem a navegação, fica a lista do corpus, com o
mesmo filtrar/ordenar/agrupar do leitor mais o **número de trechos** de cada documento — o que a
torna também um mapa do que ainda não foi codificado. Agrupada por uma categoria, ela é o primeiro
esboço de **pastas**.

### Corrigido: a contagem de trechos não batia com o que a tela mostrava

Em pesquisa coletiva, um trecho consolidado costuma ter três marcas: a de cada codificador e a do
gabarito. O cabeçalho dizia **"6 trechos"** onde a tela mostrava **2 cards** — e o subtotal ao lado
de cada documento dizia 1 e 1, ou seja, o total não era nem a soma dos próprios subtotais.

Agora a pílula conta **pedaços de texto** (o que você vê) e, quando há mais de uma marca sobre o
mesmo pedaço, a outra conta aparece ao lado: **"2 trechos · 6 codificações"**. As duas respondem a
perguntas diferentes e as duas são úteis — a segunda é a que a árvore de códigos à esquerda e os
Gráficos usam, e o repouso do mouse explica isso em cada lugar.

O filtro **Ver:** (de quem são os grifos) fica na barra das sub-abas e vale para os dois modos, e a
seção **Categorias** do painel da esquerda passou a vir recolhida, para a árvore de códigos aparecer
sem rolagem.

A tela abre em **Documentos**, e o documento que aparece ali é o mesmo que você tem aberto na
Codificação, para ir e voltar sem perder o lugar. Clicar numa barra dos Gráficos continua levando
direto para os **Trechos** daquele código.

## 1.4.5 (29/07/2026)

### Corrigido: a IA cortava material sem avisar

Quando o que você seleciona passa do tamanho que a IA lê de uma vez, o QualiLab corta o excedente.
São dois cortes, e os dois eram silenciosos em algum lugar do app. O único registro ia dentro do
texto enviado, ou seja, quem ficava sabendo era a IA, não você: material saía da análise sem que
nada na tela indicasse, e o resultado parecia completo.

**Corte da seleção inteira** (o limite é ~33 páginas somando tudo). A tela **Analisar com IA** já
avisava; as três telas de IA do **Codificar Automaticamente** cortavam caladas. Agora as três
avisam, dizendo o que ficou de fora:

- **Sugerir Codificação** e **Sugerir Categorização**: quantos documentos do fim da lista não
  entram (e por isso não vão receber sugestão nenhuma);
- **Organizar Códigos**: que a amostra de trechos foi cortada, ou que ela ficou toda de fora
  porque a lista de códigos sozinha já ocupa o limite. A lista de códigos vai sempre inteira.

**Corte de cada documento** (o limite é ~10 páginas por documento). Este era silencioso nas
**quatro** telas de IA, Analisar inclusive: um documento de 60 páginas entrava pela sexta parte e
nada dizia. Agora as quatro avisam quantos documentos da sua seleção entraram só pelo começo. Se
precisa da análise de um documento longo inteiro, o caminho é dividi-lo em documentos menores.

Junto com isso, o texto enviado à IA passou a marcar onde o documento foi cortado. Sem a marca, o
documento simplesmente terminava no meio de uma frase, e a IA podia ler isso como lacuna do seu
corpus (chegando a criticar uma ausência que era corte nosso).

O comportamento do corte não mudou: o que mudou é você ficar sabendo.

## 1.4.4 (29/07/2026)

### Corrigido: a nota de trecho vazava na codificação cega (leia se você usa esse modo)

Em projeto com **codificação cega**, o QualiLab escondia de você as codificações dos outros
pesquisadores, como prometido, mas **entregava as notas analíticas delas**. Na aba **Memos**, a
seção "Trechos anotados" listava essas notas com o rótulo "(trecho removido)" e mostrava o começo
do texto como prévia; clicando, a nota inteira abria. Ou seja: você não via o grifo do colega, mas
podia ler o raciocínio dele, que é justamente o que a codificação cega existe para impedir.

Agora a nota de trecho segue **exatamente** a visibilidade do trecho: se você não pode ver o
grifo, não vê nem lê a nota dele, e o servidor recusa gravá-la. Vale para o **gabarito** também,
que já ficava fora da vista no modo cego.

**Isso é uma correção no servidor**, então vale para todo mundo assim que a página é recarregada,
sem depender da versão que o navegador tem em cache. Se você usou codificação cega até aqui,
considere que as notas de trecho podem ter sido vistas por quem não devia.

### Anotar o trecho de outro pesquisador, direto no leitor

Em pesquisa coletiva, "Anotar trecho" no menu do botão direito só aparecia nos grifos **seus**.
Mas a nota de trecho é **compartilhada** e sempre foi editável por qualquer membro pela aba
**Memos**: o menu escondia o caminho, não protegia a nota. Agora ela aparece para qualquer grifo
que você possa ver, com o nome de quem grifou (ou "gabarito"), que é onde a observação costuma
nascer: lendo. Remover o grifo de outra pessoa continua sendo do autor ou de um administrador.

## 1.4.3 (29/07/2026)

### Reorganizar o esquema não descobre mais trecho censurado

Marcar uma família como censura já valia para os subcódigos criados depois dela. Faltava o
caminho da **reorganização**: mover ou agrupar um código para dentro de uma família de censura
deixava esse código **descoberto**, e ainda por cima **pintado de preto** (a cor que a censura
usa). Ele parecia censurado sem estar, e os trechos dele continuavam indo para a IA e saindo
inteiros no Relatório e nos exports de transparência.

Agora, ao mover códigos para dentro de uma família de censura:

- eles (e os subcódigos deles) **passam a ser censura junto**, como já acontecia na criação;
- o QualiLab avisa **antes**, dizendo quantos códigos e quantos trechos passam a ser mascarados;
- em pesquisa coletiva, isso é **alteração de censura**, então só administradores fazem. Quem
  não é administrador recebe uma explicação, não um erro.

Na direção oposta, tirar um código de censura de dentro da família **não desmarca** a censura
(desmarcar continua sendo um ato explícito, na caixa do código) e ele **não perde mais a cor
preta** ao adotar a cor do novo pai.

### A mesclagem avisa quando muda o alcance da censura

Mesclar um código de censura em um código normal move os trechos dele para fora da censura: eles
voltam a ir para a IA e a aparecer inteiros nos relatórios. Isso acontecia em silêncio. Agora o
QualiLab avisa quantos trechos deixam de ser mascarados e pede confirmação. No sentido inverso
(mesclar em um código de censura), avisa quantos passam a ser mascarados.

## 1.4.2 (29/07/2026)

### O QDPX agora leva uma citação por trecho, não uma por código

Quando você aplica **dois códigos ao mesmo trecho**, o arquivo QDPX chegava ao ATLAS.ti (ou ao
MAXQDA, ou ao NVivo) como **duas citações idênticas sobrepostas** — o mesmo texto duplicado na
lista, atrapalhando a leitura e a contagem. Agora vai **uma citação com os dois códigos**, que é
como essas ferramentas representam isso.

O agrupamento é **deliberadamente conservador**, em dois casos:

- Quando o mesmo trecho foi codificado por **pessoas diferentes**, as citações continuam separadas,
  uma por codificador. O QualCoder lê o nome do codificador da citação, não de cada código dentro
  dela; juntar as duas faria o trabalho de um aparecer como sendo do outro, sem aviso.
- Quando **dois códigos do mesmo trecho têm nota analítica própria**, também ficam separados. O
  formato só reserva um espaço de comentário por citação — e o MAXQDA ainda corta esse comentário
  em 511 caracteres ao importar.

Em ambos, preferimos a citação repetida a uma autoria trocada ou a uma nota cortada.

### A nota analítica do trecho volta quando você reimporta um QDPX

A nota que você escreve num grifo ("Anotar trecho") já era gravada no QDPX, mas **era descartada na
importação**: exportar e reimportar perdia todas elas em silêncio. Agora voltam inteiras, cada uma
presa ao trecho certo.

### Correção: projeto sem categorias gerava um QDPX que alguns programas recusam

Um projeto que nunca definiu categorias exportava um arquivo com uma seção de atributos vazia, o
que torna o QDPX inválido perante o padrão REFI-QDA — importadores mais rigorosos podiam recusar o
arquivo inteiro. A seção vazia deixou de ser escrita. Vale também para projetos sem códigos e sem
documentos.

## 1.4.1 (28/07/2026)

### "Limpar conteúdo" não apaga mais a configuração do seu estudo

No **rascunho** e no **modo arquivo**, limpar o conteúdo do projeto levava junto coisas que não
são material: as suas instruções à IA, a postura de análise, o "Memo para a IA", a biblioteca de
prompts salvos e a lista de palavras ignoradas da nuvem. Quem só queria trocar o corpus perdia
decisões de método, sem aviso. **Na nuvem isso já funcionava certo** — agora os três modos se
comportam igual.

O que "Limpar conteúdo" apaga continua sendo o material: documentos, códigos, codificações,
categorias e as notas presas a eles (nota de documento, definição de código, nota de trecho —
o alvo delas deixa de existir). Sobrevivem: o memo do projeto, toda a configuração de IA, os
prompts salvos, a lista de palavras ignoradas e o histórico de IA (conversas e memórias).

## 1.4.0 (28/07/2026)

### Você escolhe quais palavras ficam de fora da nuvem

A nuvem de palavras (aba **Gráficos ▸ Nuvem**) já descartava as palavras funcionais do português
(*que*, *para*, *com*...), mas isso não resolvia o problema real de quem trabalha com entrevistas:
a nuvem enchia de **"entrevistado", "pesquisador", "moderador"** e dos nomes dos falantes, e não
havia saída.

Agora há uma lista de **palavras ignoradas**, no painel à esquerda:

- **Clique numa palavra da nuvem para tirá-la dali.** É o caminho mais rápido, e desfaz-se com um
  clique no ✕ da palavra na lista.
- **Termine com `*` para pegar as variações**: `entrevistad*` cobre *entrevistado*, *entrevistada*
  e *entrevistados* de uma vez (a nuvem não faz lematização; o português flexiona demais para uma
  lista literal dar conta).
- **A lista pertence ao projeto**: viaja no `.qualilab`, e numa pesquisa coletiva vale para a
  equipe toda, como o restante das decisões de método.
- **Dá para desligar a lista padrão do português** ("Usar a lista padrão"), para corpus em outro
  idioma ou para quando você quer justamente ver as palavras funcionais.

Nada disso altera as suas codificações: a lista muda só o que a nuvem conta e desenha.

## 1.3.0 (28/07/2026)

### A sua chave de IA agora fala direto com o provedor

Quando você usa a **sua própria chave** (o caso normal), o navegador passou a chamar o provedor
de IA **diretamente**. O material da análise **não passa mais por nenhum servidor do QualiLab**.

Isso muda uma frase importante do manual: nos modos **arquivo** e **rascunho**, o conteúdo não
passa pelo servidor de outra pessoa — e agora isso vale **também quando você usa a IA**. O que
continua igual é a outra ponta: o **provedor que você escolher** vê o material enviado, e é
nele que mora a decisão de confiança.

Dois efeitos práticos:

- **Análises longas deixam de estourar tempo.** O caminho antigo tinha um limite de ~150 segundos
  por chamada (era o "Erro 546" em material grande com modelo lento). Esse teto não existe mais.
- **O card de IA em Minha conta diz por onde a sua chamada vai** — direto ao provedor, à sua
  máquina (Ollama) ou, no caso abaixo, pela função do servidor.

**Duas exceções, e a segunda é a única em que algo passa pelo servidor deste projeto.** O
**Ollama local** continua indo direto para a sua máquina, sem internet. E um endpoint
*Personalizado*/*Azure* que **não libere chamadas de navegador** (uma regra de quem serve a API,
chamada CORS) faz a chamada ser refeita pela função no servidor, como antes — o card em Minha
conta avisa quando esse é o seu caso. Nos demais provedores isso nunca acontece: se a chamada
direta falhar, você vê o erro, e não um desvio silencioso.

**Trocar de provedor não carrega mais a chave antiga.** Chave, modelo e URL base pertencem a um
provedor; ao trocar, os campos vêm limpos. **Voltar ao provedor que está salvo repõe a
configuração dele**, então dar uma olhada nos outros e voltar não perde nada. E se você colar uma
chave com cara de outro provedor, o card avisa na hora (só avisa: nada fica bloqueado).

Antes, a chave ficava no campo ao trocar de provedor e era fácil salvá-la sob o provedor errado —
o erro só aparecia depois, como uma recusa do provedor na hora de usar a IA.

Detalhe menor: com o Gemini, as telas que pedem uma resposta em formato estrito agora usam o
modo de saída estruturada nativo do provedor, o que reduz respostas fora de formato.

## 1.2.1 (27/07/2026)

- A dica do painel de Códigos ainda descrevia o modelo antigo ("família no topo... o código novo
  entra como filho do código selecionado"). Agora explica a regra em vigor: código com subcódigos
  vira família, ela não recebe trechos e o número dela soma os filhos.
- **Capturas do manual regeradas** — as telas mudaram bastante na 1.2.0 e as imagens ainda
  mostravam a versão anterior.

## 1.2.0 (27/07/2026)

### Uma regra nova para códigos: ou agrupa, ou recebe trechos

Um código que tem subcódigos passa a ser uma **família**: ele organiza e **não recebe trechos**.
Quem não tem subcódigos recebe trechos, esteja no topo (Hierarquia 0) ou dentro de uma família.

Antes era possível ter as duas coisas no mesmo código, e isso tornava toda contagem ambígua —
quando a família mostrava um número, não dava para saber se eram os trechos dela, os dos filhos,
ou a soma. É a mesma separação que o ATLAS.ti e o QualCoder fazem, por argumento metodológico.
A explicação completa está no manual, em **Conceitos ▸ Código e família**.

**Você não precisa decidir nada na frente.** Crie códigos à vontade; a família aparece quando
você decide subdividir. No instante em que um código ganha o primeiro subcódigo:

- se ele **não tinha trechos**, nada acontece além de virar família;
- se **tinha**, o QualiLab pergunta ali mesmo para onde eles vão. Você marca trecho a trecho, ou
  manda todos para um subcódigo de pendência (`«Nome» (geral)`) e resolve depois. Nada é movido
  sem você ver, e a nota de cada trecho é preservada.

**Seus projetos existentes não mudam de comportamento** ao abrir esta versão. Um código que já
tinha subcódigos e trechos ao mesmo tempo continua com tudo no lugar; ele só aparece como família
(quadradinho vazado) e deixa de aceitar trechos novos até você resolver a divisão.

### Novo: dividir um código em subcódigos

Em **Esquema ▸ Códigos**, selecione um código com trechos e clique em **⑃ Dividir em subcódigos**.
Abre uma tela com os subcódigos novos e uma tabela de trecho por linha: marque para onde vai cada
um. Um trecho pode ir para mais de um subcódigo. As **teclas 1 a 9** marcam a coluna na linha em
foco e as setas percorrem as linhas, o que torna viável distribuir dezenas de trechos. Há a opção
**mutuamente exclusivo**, para quem calcula concordância entre codificadores. É ação de
administrador, porque move codificação de todos.

### Aplicar código ficou mais rápido

O menu do botão direito no leitor ganhou:

- **campo de busca** com foco automático, que filtra pelo caminho inteiro ("riscos" acha
  "Riscos ▸ Confidencialidade do cliente") e **ignora acento** (digite "alucinacao");
- **teclado**: as setas movem e **Enter aplica**;
- **Recentes**: os três últimos códigos usados na sessão, no topo — codificação é repetitiva;
- um **✓** nos códigos que já estão naquele trecho, para não duplicar sem perceber.

### Contagem da família

O número ao lado de uma família passa a incluir os subcódigos (o tooltip avisa). Sem isso ela
mostraria sempre zero, já que família não tem trechos próprios.

### Corrigido
- No **Mapa**, o código criado pelo menu do botão direito nasce **onde você clicou**. Antes ia
  para uma vaga fixa da grade, que num projeto com muitos códigos caía fora da área visível — e
  parecia que o código não tinha sido criado.
- Um botão azul dentro de menu suspenso **sumia ao passar o mouse** (texto branco sobre fundo
  claro).
- Mesclar códigos preserva o **id** de cada codificação. Na prática: a nota do trecho sobrevive
  sempre, e a data em que o trecho foi codificado deixa de ser trocada pela data da mesclagem.

## 1.1.1 (26/07/2026)

### Corrigido (leia se você usa código de censura)
- **Subcódigo criado dentro de uma família de censura agora nasce censurado.** Antes ele nascia
  **fora** da censura, e ainda por cima já **pintado de preto**, herdado da família: parecia
  protegido e não estava, então aquele trecho ia em claro para a IA e para o Relatório
  Interativo e a Web Annotation. A caixa "Código de censura" só alcançava os subcódigos que
  **já existiam** no momento em que você a marcou. Se você criou subcódigos assim antes desta
  versão, o remédio é desmarcar e marcar de novo a caixa da família: a marcação desce para
  todos os subcódigos. A herança vale só para **proteger**: mover um código para fora nunca
  desmarca a censura sozinho, isso continua sendo uma decisão explícita de quem administra.
- Falta ainda o caso vizinho: **agrupar** um código que já existe sob uma família de censura
  também não o marca. Enquanto isso, marque a censura depois de agrupar.

## 1.1.0 (26/07/2026)

### Mudou (leia se você exporta QDPX)
- **A exportação QDPX voltou a sair completa, com os trechos censurados em claro.** Na versão
  anterior ela mascarava a censura, e isso estava errado por dois motivos. O QDPX é o formato
  pelo qual você leva o **seu próprio** material para o ATLAS.ti, o MAXQDA ou o NVivo e traz de
  volta: mascarar ali apagava o texto original de forma **irreversível** naquele caminho. Pior,
  a exportação **descartava as codificações de censura**, então quem migrava chegava na outra
  ferramenta com o código de censura vazio, justamente onde precisava continuar protegendo o
  material. A regra agora é clara: os formatos de **trabalho e migração** (`.qualilab`, QDPX,
  QDC, CSV, JSON) saem **completos**; as saídas de **transparência** (Relatório Interativo e
  Web Annotation) e o que vai para a **IA** continuam mascarando. O menu **exportar** passou a
  dizer isso na hora, com um aviso em destaque quando o projeto usa código de censura.

### Adicionado
- **Repetir Codificação: uma aba nova que não usa IA.** Ela pega os trechos que um código **já
  tem** e mostra as outras ocorrências **idênticas** deles no projeto inteiro, com o texto em
  volta, para você aprovar uma a uma. Serve a qualquer código, e resolve um problema concreto da
  censura: marcar um nome num parágrafo não protege as outras cinco menções, e nada na tela
  mostrava isso. Não precisa de chave de IA, não manda nada para fora e funciona offline. Ela
  encontra texto **idêntico**, não variante: "Banca Exemplo" não acha "a banca", e para essas o
  caminho continua sendo **pesquisar +**, onde o julgamento é seu.
- Por causa dessa aba, a tela **Codificar com IA** passou a se chamar **Codificar
  Automaticamente**: das quatro abas, três usam IA e uma não. Em uma instalação com a IA
  desligada, a tela continua existindo, só com a aba que funciona sem ela.
- **Manual: como publicar sem vazar o que a censura não alcança** (seção 12.4). A censura protege
  o que você marcou **dentro do texto**, e não toca em **título do documento**, **valores de
  categoria** e **memos**, que viajam em toda saída. O manual agora explica o fluxo recomendado:
  trabalhe no projeto de laboratório e publique de uma **cópia limpa**. Inclui o conselho mais
  barato de todos, que é nomear os documentos sem identificação (`ENT-01`) desde o começo.

### Corrigido
- **Depois de aplicar codificações sugeridas, o leitor mostrava os grifos antigos.** A mensagem
  dizia "confira no leitor" e o leitor exibia o estado anterior até você trocar de documento ou
  recarregar a página, o que fazia parecer que nada havia sido gravado (estava, sim). Valia para
  as sugestões de IA, para a mesclagem de códigos no Esquema e para o preenchimento de
  categorias.
- Nos resultados da nova aba, o texto em volta do trecho não é mais cortado no meio de uma
  palavra.

## 1.0.1 (26/07/2026)

### Corrigido
- **Importar um projeto grande na nuvem enchia a tela de erros de conexão.** Ao importar um
  pacote com milhares de trechos codificados, a sincronização ao vivo tentava recarregar o
  projeto **a cada linha gravada**: centenas de recargas ao mesmo tempo, até o navegador
  recusar novas conexões. A tela se enchia de "Falha de conexão" e o import parecia ter
  quebrado (embora os dados estivessem entrando). Agora as atualizações são agrupadas: uma
  recarga de cada vez, e nenhuma enquanto uma importação está em andamento. Quem importa
  sozinho não vê diferença; quem trabalha em equipe continua recebendo as alterações dos
  colegas, com um pequeno atraso de segundos.
- **Aviso de falha de conexão dizia que "a alteração NÃO foi salva" mesmo quando não havia
  alteração nenhuma** (por exemplo ao entrar na conta ou ao abrir uma tela). A frase agora
  diz apenas que a ação não foi concluída.

## 1.0.0 (26/07/2026)

Primeira versão marcada. O app já era usado antes disto; a numeração começa agora para que
pesquisador e autor consigam falar da mesma versão.

### Adicionado
- **Recuperação de senha.** "Esqueci minha senha" no acesso pela nuvem: link por e-mail, tela
  para criar a senha nova, tratamento de link vencido. Antes, quem esquecesse a senha ficava
  **sem acesso ao próprio projeto**, sem saída.
- **Aviso de tela pequena.** Em telas estreitas o app diz com franqueza que dá para ler e
  consultar, mas não para codificar (aplicar código depende do menu de botão direito, que não
  existe no toque).
- **Versão visível** no cabeçalho e na tela de entrada.
- **Pré-visualização de link** (`description`/Open Graph): compartilhar o endereço no WhatsApp
  ou por e-mail agora mostra um cartão com nome e descrição, em vez de vir vazio.

### Melhorado
- Mensagens de erro de conta mais claras: sessão inválida/expirada agora explica o que fazer
  ("peça um novo link"), em vez de mostrar o erro técnico de JWT; senha repetida e excesso de
  tentativas também ganharam texto próprio.
- Título da página corrigido.

### Interno (não muda o uso)
- **CI nos dois repositórios**: a cada mudança, verificação automática das invariantes do
  arquivo (aspas curvas em atributo, `</script>` literal, BOM), da sintaxe do JavaScript, dos
  testes de funções puras e do boot real num navegador. O app é um arquivo único sem etapa de
  compilação. Antes disto, nada impedia que um erro de digitação virasse tela branca para
  todos os usuários do site publicado.

### Polimento de texto e de superfície (26/07/2026)
- **Travessões fora do texto que você lê.** Toda a interface, o README e o manual foram reescritos
  sem travessão (em-dash), frase por frase.
- **Painéis laterais padronizados.** Eram sete larguras diferentes e só uma tela permitia
  redimensionar. Agora são três medidas (navegação, painel de trabalho, configuração de IA) e
  **todas as divisas podem ser arrastadas**, com duplo clique para voltar ao padrão e setas do
  teclado. A largura que você escolher vale em todas as telas do mesmo tipo e sobrevive ao
  recarregamento.
- **Botões consistentes.** Ações de diálogo e de confirmação agora começam com maiúscula
  (`Salvar`, `Cancelar`, `Excluir projeto`); o cabeçalho e os controles inline seguem discretos, em
  minúscula. As faixas de aviso passaram a ser dispensadas pelo `✕`, como as demais.
- **Vocabulário uniforme para ações destrutivas:** *Remover* tira algo de onde está (um código de um
  trecho, uma pessoa do projeto), *Excluir* faz o item deixar de existir, *Limpar* esvazia sem
  destruir. "Apagar" e "deletar" saíram dos botões.
