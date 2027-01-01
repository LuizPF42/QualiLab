# Política de privacidade do QualiLab

**Última atualização: 22 de dezembro de 2026.**

O QualiLab é uma ferramenta de análise qualitativa que roda inteiramente no seu navegador.
Esta política descreve o que acontece com os seus dados em cada modo de uso, quem mais pode
vê-los e o que a ferramenta não faz.

A regra geral é simples: **o QualiLab não tem servidor próprio de aplicação**. O programa é um
único arquivo que o seu navegador baixa e executa. Para onde vão os seus dados depende de onde
você escolheu guardá-los, e essa escolha é sua, em cada projeto.

---

## 1. Os três modos, e o que muda entre eles

### Rascunho (neste computador) e Arquivo `.qualilab`

Os dados ficam na sua máquina — no armazenamento local do navegador ou num arquivo que você
escolhe onde salvar. **Nada do seu projeto é enviado a lugar nenhum.** Nestes modos o QualiLab
não faz nenhuma requisição externa ao abrir: nem para contar que foi aberto, nem para buscar
fontes ou configuração. A única exceção automática é a contagem anônima feita ao **criar** um
projeto em arquivo, que você desliga na própria tela (seção 3).

Exceções, todas iniciadas por você: usar uma tela de inteligência artificial (seção 4) e
carregar recursos sob demanda de redes de distribuição de conteúdo (seção 3).

### Nuvem do seu grupo (Supabase próprio)

Os dados vão para um servidor Supabase **que o seu grupo cria e controla**, numa conta de
alguém do grupo. Quem administra essa conta vê os dados. O autor do QualiLab **não tem acesso**
a essa nuvem e não recebe cópia de nada que esteja nela.

### Antiga nuvem pública (o app não a oferece mais)

Antes da versão 2.0.0, o app oferecia uma nuvem mantida pelo autor do QualiLab, para quem queria
experimentar o trabalho em grupo sem montar um servidor. **Desde a versão 2.0.0 o app não
oferece mais esse caminho.** Os dados que alguém já tenha guardado ali continuam naquele banco
de dados, que o autor administra, e **são tecnicamente acessíveis a ele**: não há criptografia
ponta a ponta, e o conteúdo fica legível pelo administrador do servidor. Para pedir a exclusão
desses dados, escreva para o contato no fim desta política.

---

## 2. O que é coletado, quando você usa uma nuvem

Só há coleta nos modos de nuvem. Nela ficam guardados:

**Da sua conta**
- Endereço de e-mail;
- Senha, guardada apenas como hash pelo serviço de autenticação (Supabase/GoTrue), nunca em
  texto legível;
- O nome de exibição que você digitar — pode ser um papel ("Codificadora 1"), não precisa ser
  o seu nome;
- Data de criação da conta e registros de acesso mantidos pelo serviço de autenticação.

Se você entrar com a conta Google, o QualiLab pede **apenas** as permissões `openid` e `email`.
Recebe o seu endereço de e-mail e nada mais: nem foto, nem nome, nem contatos, nem acesso a
qualquer serviço do Google.

**Do seu trabalho de pesquisa**
- Os documentos que você importar e o texto deles;
- Codificações, categorias, memos, conexões, discordâncias e o histórico do projeto;
- Conversas e memórias de inteligência artificial que você escolher salvar;
- Os espelhos (cópias de segurança do projeto) que forem criados;
- Os PDFs originais, **se e somente se** você marcar a opção de enviá-los.

**Da sua saída de um projeto**
- Se você sair de um projeto ou for removido dele: a sua conta, o papel que tinha e a data. O banco
  usa isso para que um convite antigo não reabra a porta, ninguém consegue ler esse registro pelo
  app, e ele é apagado junto com o projeto.

O conteúdo da sua pesquisa é o que você mesmo colocou ali. O QualiLab não examina, classifica
nem indexa esse conteúdo para nenhuma finalidade própria.

---

## 3. O que o QualiLab não faz

- **Uma contagem dos projetos em arquivo criados, que você pode desligar.** Ao criar um projeto
  em arquivo (o botão **Novo arquivo**), o QualiLab avisa um servidor do projeto de que um
  projeto foi criado, e o servidor soma 1 ao total daquele dia. O aviso não leva o nome do
  arquivo, conteúdo nenhum, o idioma, a versão nem nenhum identificador seu ou do navegador, e
  vai sem cookie. A caixa **Contar a criação deste projeto**, marcada de fábrica sob o botão,
  desliga a contagem neste navegador, e a escolha fica guardada. Abrir ou reabrir um arquivo e o
  rascunho não são contados. As nuvens de grupo criadas pelo assistente são contadas de outro
  jeito, pela própria função que as cria (seção 5). Sem internet, nada é enviado. Como em qualquer site, o provedor desse
  servidor (Supabase) registra o endereço IP do pedido nos registros de acesso dele por alguns
  dias; a contagem em si guarda só o total. A finalidade é uma só: saber quantos projetos são
  criados, para mostrar que a ferramenta é usada.
- **Fora isso, não há telemetria, análise de uso, rastreamento nem métricas.** Não existe no
  código nenhuma chamada a serviços de analytics, e nenhum outro evento de uso é enviado a lugar
  nenhum.
- **Não há cookies de terceiros, pixels, anúncios nem perfis de usuário.**
- **Nenhum dado é vendido, alugado ou compartilhado para marketing**, em nenhuma circunstância.
- Não há perfilamento automatizado nem decisão automatizada sobre você.

Alguns terceiros veem dados técnicos pelo simples fato de o programa ser servido pela internet,
como em qualquer site:

- **Cloudflare**, que serve o programa no endereço oficial, `qualilab.app`, e **GitHub Pages**,
  que mantém no endereço antigo (`luizpf42.github.io/QualiLab`) só uma página que leva ao novo,
  registram os acessos conforme as políticas de cada um (inclui endereço IP e identificação do
  navegador). Se você ainda tem um rascunho guardado no endereço antigo, essa página o transforma
  em arquivo no seu próprio navegador: nada é enviado;
- **Redes de distribuição de conteúdo** (`cdn.jsdelivr.net`, `esm.sh`, `cdn.sheetjs.com`), de
  onde o navegador busca bibliotecas quando você usa um recurso que precisa delas — ler PDF,
  reconhecer texto em imagem, abrir planilha, compactar arquivo. Elas veem o endereço IP de
  quem busca. Nenhum dado da sua pesquisa é enviado a elas.
- **Hugging Face** (`huggingface.co`, que entrega os arquivos por endereços em `hf.co`), de onde
  o navegador baixa o modelo da busca semântica quando você a usa. Ele vê o endereço IP de quem
  baixa. O modelo roda depois no seu navegador: nenhum texto da sua pesquisa é enviado ao
  Hugging Face.

As fontes tipográficas vêm embutidas no próprio arquivo, de propósito, justamente para que o
modo arquivo não dispare nenhuma requisição externa.

---

## 4. Inteligência artificial: a chave é sua, e o caminho é direto

Os recursos de IA são **opcionais, desligados por padrão em cada projeto novo**, e funcionam
com a sua própria chave de acesso ao provedor que você escolher.

- **A chave fica apenas no seu navegador** (no armazenamento local). Ela não é enviada ao autor
  do QualiLab, não vai para a nuvem e não é guardada no projeto.
- **O seu navegador fala diretamente com o provedor escolhido** (Anthropic, OpenAI, Google,
  Ollama local, OpenRouter ou um endereço seu). O material enviado é o que a tela mostra antes
  de enviar, e você pode inspecionar o texto exato no botão de configurar o prompt.
- O que você mandar ao provedor passa a ser regido **pela política de privacidade dele**. Essa
  escolha é sua, e a ferramenta mostra qual provedor e qual modelo estão ativos.
- **Uma exceção, declarada:** se você configurar um endereço "personalizado" ou Azure que não
  aceite conexão direta do navegador, e estiver com uma nuvem de grupo conectada, a requisição
  pode passar por uma função intermediária dessa nuvem (`ai-ask`), apenas para contornar essa
  restrição técnica. Nesse caso, e só nesse, a sua chave e o material daquela requisição
  transitam pelo servidor do seu grupo. Sem nuvem conectada não há segunda tentativa. Provedores
  de catálogo nunca usam esse caminho.
- Busca semântica e reconhecimento de texto em imagem (OCR) rodam **inteiramente no seu
  navegador**, sem enviar texto da sua pesquisa a ninguém. O que vem de fora é só o programa
  que faz esse trabalho: o modelo da busca semântica, baixado do Hugging Face, e os dados do
  OCR, baixados de uma rede de distribuição de conteúdo (seção 3).

Quem coordena um projeto pode **desligar a IA para todo o projeto**, e essa decisão viaja junto
com o arquivo do projeto.

### Censura de trechos

O QualiLab permite marcar trechos como sensíveis; eles saem mascarados dos relatórios de
transparência e do que é enviado a modelos de IA. **Isso não é anonimização automática**: a
ferramenta mascara o que você marcou, e nada além disso. A decisão sobre o que precisa ser
protegido continua sendo sua.

---

## 5. Criar a nuvem do seu grupo

Se você usar o assistente que cria a nuvem do grupo automaticamente, uma função intermediária
mantida pelo autor recebe, durante alguns segundos, a autorização necessária para criar o
projeto **na sua própria conta Supabase**. Essa função:

- executa apenas uma lista fechada de operações, nomeada na tela;
- **não guarda** a autorização nem chaves secretas;
- **conta** quantas nuvens criou: ao terminar de criar uma, soma 1 ao total daquele dia, sem
  guardar nome, endereço, organização ou qualquer dado de quem criou. Não há caixa para desligar
  essa contagem porque a criação passa pela função de qualquer jeito, e a tela de entrada diz
  isso. Quem cria a nuvem pelo caminho manual não passa pela função e não é contado;
- nunca recebe o conteúdo da sua pesquisa.

A mesma função, nas mesmas condições, atende **Atualizar o servidor** e **Reativar a nuvem**, quando
você pede. E, quando a nuvem do grupo não responde, o app faz ao site do Supabase um pedido vazio, só
para saber se a falta é de internet ou se a nuvem está pausada.

Se você der um **nome curto** à sua nuvem, ficam registrados apenas o endereço dela e a chave
pública — exatamente os dois dados que já estariam no link que você passa à sua equipe. Nenhum
dado pessoal e nenhum conteúdo de pesquisa.

Na antiga nuvem pública, o envio de e-mails de confirmação e recuperação de senha é feito por um
serviço de entrega de e-mail contratado, que processa o endereço de destino para entregar a
mensagem.

---

## 6. Seus direitos, e como exercê-los

**Portabilidade** está embutida na ferramenta: a qualquer momento você exporta o projeto
inteiro num arquivo `.qualilab`, ou nos formatos abertos REFI-QDA (`.qdpx`), CSV e JSON. O
arquivo é seu e abre em outra instalação do QualiLab.

**Acesso e correção**: todo o conteúdo é visível e editável dentro da própria ferramenta.

**Exclusão**: você pode excluir documentos, limpar o conteúdo de um projeto e, se for
administrador, excluir o projeto inteiro — o que apaga os dados correspondentes no servidor.
**A interface não oferece hoje a exclusão da própria conta.** Para apagar a sua conta da nuvem
pública, peça pelo canal de contato abaixo.

Se os seus dados estiverem na nuvem do seu grupo, quem administra aquele servidor é quem pode
atendê-lo: o autor do QualiLab não tem acesso a ela.

---

## 7. Menores de idade

O QualiLab é uma ferramenta de pesquisa acadêmica e não é dirigido a menores de 13 anos. Não há
coleta intencional de dados de crianças.

---

## 8. Mudanças nesta política

Alterações serão publicadas nesta mesma página, com a data no topo. Mudanças relevantes no que
a ferramenta faz com os dados são anunciadas também no registro de alterações do projeto.

---

## 9. Contato

QualiLab é um projeto acadêmico pessoal, de código aberto, sem vínculo de responsabilidade
institucional.

- Questões gerais e relatos: <https://github.com/LuizPF42/QualiLab/issues>
- Pedidos sobre dados pessoais (incluindo exclusão de conta): <contato@qualilab.app>

O código-fonte é público e pode ser auditado: <https://github.com/LuizPF42/QualiLab>.
