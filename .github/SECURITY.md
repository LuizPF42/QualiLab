# Política de segurança

O QualiLab lida com material de pesquisa que costuma ser sensível: entrevistas, processos, prontuários, documentos sob sigilo. Esta política diz **como relatar** um problema de segurança, **o que está no escopo**, e — igualmente importante — **o que o software deliberadamente não protege**, para que ninguém confie em uma garantia que não existe.

> [!IMPORTANT]
> **Não houve auditoria de segurança independente.** O QualiLab é um projeto em desenvolvimento ativo, distribuído sob licença MIT, sem garantia de qualquer tipo. Passou apenas por revisões adversariais de desempenho e segurança realizadas por modelos de IA (Claude Opus 5.6, Kimi K3.1 Pro, ChatGPT 6.3 Astra e Gemini Carbon).

**A responsabilidade pelo tratamento dos dados é inteiramente do pesquisador.** Trabalhando com dados pessoais, sigilosos ou protegidos (LGPD, aprovação de comitê de ética, segredo de justiça, dados de saúde), cabe a você anonimizar, obter consentimento e escolher o modo adequado. **Para material sensível, use o modo Arquivo local, offline, e não o coloque na nuvem.**

---

## Como relatar

**Use o canal privado do GitHub:** aba **Security** do repositório → **Report a vulnerability**. O relato fica visível apenas para você e para o mantenedor, e permite discutir a correção antes de qualquer divulgação.

**Por favor, não abra uma *issue* pública** para relatar vulnerabilidade. *Issue* é o canal certo para bug comum; para falha de segurança ela expõe o problema a todos antes que exista correção.

Um bom relato traz: o que acontece, como reproduzir (passo a passo, ou um projeto de exemplo com dado sintético), qual o impacto na prática, e a versão do QualiLab (barra de status no rodapé do aplicativo ou tela de entrada).

**Não envie dado de pesquisa real para demonstrar uma falha.** Reproduza com material sintético. Se a falha só aparecer com um arquivo específico, descreva a característica dele em vez de anexá-lo.

## O que esperar

Mantenedor único, sem financiamento e sem equipe de plantão: não há SLA. O compromisso é de melhor esforço, e explícito quanto ao que se pode esperar:

- **Confirmação de recebimento**: em até 7 dias.
- **Avaliação inicial** (é vulnerabilidade? qual o alcance?): em até 30 dias.
- **Correção**: sem prazo garantido. Quando a falha expuser dado de pesquisa, ela entra à frente de qualquer outro trabalho.
- **Crédito**: quem relatar é creditado no `CHANGELOG.md`, salvo pedido em contrário.

Se o relato não tiver resposta em 30 dias, entenda como falha do canal e não como desinteresse: reabra pelo mesmo caminho.

## Versões cobertas

A política cobre apenas a **versão publicada mais recente**. O projeto não mantém versões anteriores em paralelo nem aplica correções retroativas. Se você usa uma cópia baixada do `index.html`, baixe a versão atualizada. Recarregar o arquivo local não o atualiza.

---

## Escopo

### Está no escopo

- **Execução de conteúdo de terceiros** (XSS e afins) a partir de material importado. O app renderiza documentos, memos, nomes de código e relatórios vindos de arquivos que o pesquisador recebeu de outras pessoas (`.qdpx`, `.qualilab`, `.qdc`, planilha, Zotero RDF, `.docx`, `.pdf`).
- **Falha de isolamento entre projetos ou entre membros** no modo nuvem: qualquer caminho que devolva a um usuário dado de projeto do qual ele não participa, ou que fure as permissões de administrador, membro ou somente leitura. A autoridade é o servidor (RLS do Postgres), não a interface.
- **Falha da distribuição de documentos ou da codificação cega**: material ou codificação alheia chegando a quem o estudo determinou que não deve vê-los.
- **Falha da máscara de censura.** Relate a exposição de texto marcado em uma saída que deveria ocultá-lo. Isso inclui o Relatório Padrão, o Relatório Interativo (ATI), a exportação W3C, as Peças prontas, o Quadro de evidências, a ação *Copiar como citação* e as ferramentas de IA e de leitura por assistente. Em *Analisar com IA*, há uma exceção quando o pesquisador inclui explicitamente o conteúdo censurado.
- **Exposição de notas analíticas.** Se um trecho se sobrepõe a uma faixa censurada, sua nota deve ficar fora do ATI, do W3C, do Quadro de evidências e do material enviado a modelos de IA.
- **Servidor MCP de leitura do [QualiLab-plugin](https://github.com/LuizPF42/QualiLab-plugin)**. Relate leituras fora do arquivo ou da pasta configurados, gravações indevidas e falhas de censura. Sem caminho configurado, o servidor procura arquivos `.qualilab` nas pastas `QualiLab` de Documentos e do diretório pessoal, sem percorrer subpastas. O acesso independente de um assistente ao sistema de arquivos não passa pela máscara do servidor.
- **Vazamento da chave de IA (BYOK) ou do material enviado.** Relate o envio a um destino diferente dos descritos abaixo, o registro indevido da chave ou a exposição a outros usuários.
- **Contagem de uso.** Relate o envio da contagem de arquivos depois de desmarcar a opção ou a inclusão de conteúdo do projeto, nomes de arquivos ou identificadores pessoais no evento de contagem.
- **Arquivo malformado ou hostil** que trave o navegador, corrompa o projeto aberto ou escape do processamento pretendido.
- **Qualquer coisa que grave, apague ou altere dado sem ação do pesquisador.**

### Não está no escopo (é assim por decisão, e está documentado)

- **O QualiLab não anonimiza.** Ele não detecta nome, CPF, dado de saúde ou qualquer informação sensível. A censura mascara **apenas** os trechos que o pesquisador marcou à mão. Material não marcado que apareça em qualquer saída não é falha do software.
- **O que continua visível sob codificação cega.** As marcas de censura de todos, com autor, aparecem nos documentos a que a pessoa tem acesso, porque é delas que a máscara das saídas é feita. O gabarito das categorias também aparece se o projeto as declarar metadado do desenho.
- **Exportações de trabalho e intercâmbio.** Ao usar o menu *Exportar*, os arquivos `.qualilab`, JSON, CSV de dados do projeto e QDPX preservam o conteúdo sem máscara. O QDC exporta o livro de códigos, inclusive os verbetes. Revise esses arquivos antes de compartilhá-los. A tabela CSV do Quadro de evidências segue a regra de censura do quadro. Consulte [o que a censura mascara](https://qualilab.app/manual-pt#censura-saidas).
- **A chave pública do Supabase** identifica a nuvem do grupo e pode ser compartilhada. Sua presença na configuração não é uma falha. O acesso aos dados depende das políticas de segurança por linha (RLS). A exposição de uma chave secreta deve ser relatada.
- **Uso de IA.** Com chave pessoal, o navegador normalmente chama o provedor escolhido pelo pesquisador. Para Azure e endpoints personalizados, se a conexão direta falhar por erro de rede, inclusive CORS, o aplicativo pode tentar novamente pela função `ai-ask` da nuvem configurada. Sem nuvem configurada não há segunda tentativa: o aplicativo mostra o erro e nada mais é enviado. Quando a função é usada, ela recorre à chave pessoal apenas para autorizar o envio do material ao provedor, **sem salvá-la no banco de dados nem registrá-la em logs**. Chamadas com ferramentas não usam essa alternativa. Uma chave compartilhada no servidor só funciona numa cópia própria do aplicativo configurada para isso, e só para os domínios de e-mail que quem mantém o servidor autorizou; nesse caso, a função processa o pedido com a chave do servidor.
- **Criação de arquivos.** O app publicado conta por padrão as criações de arquivos quando há conexão. O evento contém apenas o tipo de criação. Desmarque **Contar a criação deste projeto** antes de criar o arquivo para desativar o envio. O navegador lembra a preferência. Abrir ou reabrir arquivos, usar o rascunho e entrar em uma nuvem não geram esse evento.
- **Criação de nuvens.** O serviço que cria automaticamente a nuvem do grupo conta as criações concluídas. Essa contagem faz parte do serviço. A configuração manual no Supabase não passa por ele. As contagens guardam apenas totais diários. Separadamente, o Supabase registra o endereço IP das requisições por alguns dias.
- **Limites do provedor de nuvem** (cota, disponibilidade, retenção do Supabase) e vulnerabilidades das bibliotecas de terceiros: relate-as ao projeto de origem. Se houver caminho de exploração **através** do QualiLab, aí sim é relato para cá.
- **Ataque que exige acesso físico à máquina, ou o navegador do pesquisador já comprometido.** O app roda no navegador dele; nesse cenário não há o que defender.
- Falta de cabeçalho de segurança no GitHub Pages, ausência de rate limit em recurso público, e relatos gerados por varredura automática sem impacto demonstrado.

---

## O que o projeto verifica hoje

As verificações abaixo fazem parte do desenvolvimento e não substituem uma auditoria independente.

- **Regras de acesso do banco testadas como contrato** — as políticas de RLS, os papéis, a distribuição de documentos e a codificação cega são exercitados por testes pgTAP executados no repositório de desenvolvimento sobre o [esquema publicado](../supabase/schema.sql), incluindo o caso em que a nota analítica de um trecho alheio não pode ser servida sob codificação cega.
- **Censura coberta por testes de propriedade e de âncora**, e falhando para o lado seguro: quando a âncora de um trecho não confere com o documento, a saída mascara o documento inteiro em vez de arriscar mascarar o lugar errado.
- **Dependências de CDN fixadas por hash** (Subresource Integrity, via import map), com verificação automatizada. Duas ressalvas honestas: o hash cobre o módulo de topo, e o *worker* do PDF, o WebAssembly do SQLite, os arquivos do OCR (*worker*, WebAssembly e idiomas) e o modelo da busca semântica não são alcançados por esse mecanismo.
- **Integração contínua** a cada mudança: verificação de sintaxe, testes de unidade e suítes que dirigem a interface real em navegador.

## Divulgação

Falha corrigida é anunciada no [`CHANGELOG.md`](../CHANGELOG.md), em linguagem de usuário, dizendo o que estava exposto e o que fazer. Quando o impacto for sobre dados de pesquisa já produzidos, o aviso diz isso com todas as letras, mesmo que seja constrangedor.
