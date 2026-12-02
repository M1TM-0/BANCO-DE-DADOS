# Capítulo 4 — O Modelo Entidade-Relacionamento Estendido (EER)

### Introdução e contexto do capítulo
- Os conceitos de modelagem ER do Capítulo 3 são suficientes para **aplicações tradicionais** (processamento de dados no comércio e na indústria). Desde o final da década de 1970, projetistas tentam criar esquemas mais **precisos**, importante para aplicações mais novas: **CAD/CAM** (*computer-aided design/computer-aided manufacturing* — projeto e fabricação auxiliados por computador), telecomunicações, sistemas de software complexos e **GIS** (*geographic information systems* — sistemas de informações geográficas).
- Esses bancos de dados têm requisitos mais complexos, o que levou ao desenvolvimento de conceitos de **modelagem semântica de dados**, incorporados a modelos conceituais como o ER — chegando ao **modelo ER estendido (EER)**. Muitos desses conceitos também foram desenvolvidos de forma independente em áreas relacionadas: **representação do conhecimento (RC)** da inteligência artificial e **modelagem de objeto** da engenharia de software.
- Estrutura do capítulo: 4.1 relacionamentos de classe/subclasse e herança de tipo; 4.2 especialização e generalização; 4.3 restrições sobre especialização/generalização; 4.4 modelagem de tipos UNIÃO com categorias; 4.5 exemplo de esquema UNIVERSIDADE em EER + definições formais; 4.6 notação UML para especialização/generalização (continuação da Seção 3.8); 4.7 conceitos de abstração de dados, RC e ontologia; 4.8 resumo.
- Usa-se **objeto** e **entidade** com o mesmo significado neste capítulo, pois muitos desses conceitos são comuns em modelos orientados a objeto.
- O Capítulo 4 deve ser considerado uma **continuação do Capítulo 3**; se desejada apenas introdução básica ao ER, pode ser omitido (ou pular as seções 4.4 a 4.8).

### 4.1 Subclasses, superclasses e herança
- O modelo EER inclui **todos** os conceitos de modelagem do modelo ER (Capítulo 3), mais os conceitos de **subclasse** e **superclasse**, os relacionados **especialização** e **generalização** (Seções 4.2/4.3), e o conceito de **categoria** ou **tipo de união** (Seção 4.4), usado para representar uma coleção de entidades que é a **união** de objetos de tipos de entidade diferentes. Associado a esses conceitos está o mecanismo de **herança de atributo e relacionamento**.
- Não existe terminologia-padrão para esses conceitos; o livro usa a terminologia mais comum (terminologia alternativa em notas de rodapé). Os diagramas de esquema resultantes são chamados de **diagramas ER estendidos**, ou **diagramas EER**.
- **Subtipo ou subclasse**: um tipo de entidade em geral tem diversos subagrupamentos/subtipos de suas entidades que são significativos e precisam ser representados explicitamente por causa de seu significado para a aplicação. Ex.: entidades de FUNCIONARIO podem ser distinguidas em SECRETARIA, ENGENHEIRO, GERENTE, TECNICO, FUNCIONARIO_MENSAL, FUNCIONARIO_HORISTA. O conjunto de entidades em cada subagrupamento é um **subconjunto** das entidades de FUNCIONARIO — cada entidade membro de um subagrupamento também é um funcionário. Chamamos cada subagrupamento de **subclasse** (ou **subtipo**) do tipo de entidade FUNCIONARIO, e FUNCIONARIO é chamado **superclasse** (ou **supertipo**) para cada uma dessas subclasses.
- Chamamos o relacionamento entre uma superclasse e qualquer uma de suas subclasses de **relacionamento superclasse/subclasse** (ou supertipo/subtipo, ou simplesmente classe/subclasse). Também chamado de **relacionamento É_UM [IS-A]** (dizemos que SECRETARIA **é uma** FUNCIONARIO).
- Uma entidade-membro da subclasse representa a **mesma entidade do mundo real** que algum membro da superclasse (ex.: SECRETARIA 'Joana Logano' também é a FUNCIONARIO 'Joana Logano') — mas, ao implementar no SGBD, pode-se representar o membro da subclasse como um objeto/registro distinto, relacionado pelo atributo-chave à entidade de superclasse (ver Seção 9.2).
- Uma entidade **não pode existir** no banco de dados apenas por ser membro de uma subclasse; ela também precisa ser membro da superclasse. Uma entidade pode ser incluída, opcionalmente, em **qualquer número** de subclasses (ex.: um funcionário assalariado que também é engenheiro pertence a ENGENHEIRO e FUNCIONARIO_MENSAL simultaneamente). Porém, não é necessário que toda entidade da superclasse seja membro de alguma subclasse.
- **Dois motivos principais** para usar relacionamentos de classe/subclasse e especializações:
  1. Certos atributos podem se aplicar a algumas, mas não a todas as entidades da superclasse — a subclasse agrupa as entidades às quais esses atributos se aplicam (ex.: SECRETARIA tem `Velocidade_digitacao`; ENGENHEIRO tem `Tipo_engenheiro`; ambas compartilham os demais atributos herdados de FUNCIONARIO).
  2. Alguns tipos de relacionamento podem participar apenas de entidades membros da subclasse (ex.: se só FUNCIONARIOS_HORISTAS podem pertencer a um sindicato, cria-se a subclasse FUNCIONARIO_HORISTA relacionada a SINDICATO via `PERTENCE_A`).
- Um relacionamento superclasse/subclasse **assemelha-se a um relacionamento 1:1 no nível de instância** (Figura 3.12) — mas a diferença principal é que em um 1:1 duas entidades **distintas** são relacionadas, enquanto no relacionamento superclasse/subclasse a entidade da subclasse é a **mesma** entidade da superclasse, desempenhando um **papel especializado**.

**Herança de tipo**
- Conceito importante associado a subclasses (subtipos). O **tipo** de uma entidade é definido pelos atributos que ela possui e os tipos de relacionamento de que participa. Como uma entidade na subclasse representa a mesma entidade do mundo real que na superclasse, ela precisa possuir valores para seus atributos específicos, **bem como** valores de seus atributos como membro da superclasse.
- Dizemos que uma entidade membro de uma subclasse **herda** todos os atributos da entidade como membro da superclasse. A entidade também herda todos os relacionamentos de que a superclasse participa.
- Uma subclasse, com seus próprios atributos específicos (locais) e relacionamentos, mais tudo que herda da superclasse, **pode ser considerada um tipo de entidade por si própria**.

### 4.2 Especialização e generalização

**4.2.1 Especialização**
- **Especialização**: processo de definir um **conjunto de subclasses** de um tipo de entidade. Esse tipo de entidade é chamado **superclasse da especialização**. O conjunto de subclasses é definido com base em alguma **característica distinta** das entidades na superclasse (ex.: {SECRETARIA, ENGENHEIRO, TECNICO} distingue pelo *tipo de cargo*; {FUNCIONARIO_MENSAL, FUNCIONARIO_HORISTA} distingue pelo *método de pagamento* — podem existir **várias especializações** do mesmo tipo de entidade, baseadas em características distintas).
- Notação diagramática (Figura 4.1): subclasses conectadas por linhas a um **círculo** que representa a especialização, conectado por sua vez à superclasse. O **símbolo de subconjunto** (⊂) em cada linha que conecta uma subclasse ao círculo indica a direção do relacionamento superclasse/subclasse.
- Atributos que se aplicam apenas a entidades de uma subclasse em particular (ex.: `Velocidade_digitacao` de SECRETARIA) são chamados **atributos específicos (ou locais)** da subclasse. Uma subclasse também pode participar de **tipos de relacionamento específicos** (ex.: FUNCIONARIO_HORISTA participando de `PERTENCE_A`).
- Uma especialização também pode consistir em uma **única subclasse** (ex.: {GERENTE}) — nesse caso, **não se usa** a notação de círculo.

**4.2.2 Generalização**
- **Generalização**: processo **inverso** — suprimimos as diferenças entre vários tipos de entidade, identificamos suas características comuns e as **generalizamos** em uma única superclasse da qual os tipos originais são subclasses especiais. Ex.: CARRO e CAMINHAO (com vários atributos comuns) generalizados no tipo de entidade VEICULO (Figura 4.3).
- Generalização pode ser vista como funcionalmente o **inverso** do processo de especialização (podemos ver {CARRO, CAMINHAO} como especialização de VEICULO, ou VEICULO como generalização de CARRO e CAMINHAO). Existe notação diagramática alternativa com **setas** para distinguir generalização (seta para a superclasse) de especialização (setas para as subclasses) — o livro **não usa** essa notação, pois a escolha de qual processo seguir costuma ser **subjetiva**.
- Uma superclasse ou subclasse representa uma coleção de entidades do **mesmo tipo** e, portanto, também descreve um tipo de entidade — por isso superclasses e subclasses são mostradas em **retângulos** nos diagramas EER, como os tipos de entidade.


### 4.3 Restrições e características das hierarquias de especialização e generalização

**4.3.1 Restrições sobre especialização e generalização**
- Pode haver **várias especializações** definidas no mesmo tipo de entidade (superclasse). Uma especialização também pode consistir em uma única subclasse (sem notação de círculo).
- **Subclasses definidas por predicado (ou por condição)**: quando se pode determinar exatamente quais entidades pertencerão a cada subclasse colocando uma condição sobre o valor de algum atributo da superclasse. Ex.: `Tipo_emprego = 'Secretaria'` é o **predicado de definição** da subclasse SECRETARIA — escrito ao lado da linha que conecta a subclasse ao círculo.
- **Especialização definida por atributo**: quando **todas** as subclasses de uma especialização têm sua condição de membro baseada no **mesmo atributo** da superclasse; esse atributo é chamado **atributo de definição** da especialização (chamado **discriminador** em terminologia UML). Indicada escrevendo o nome do atributo de definição próximo ao arco que vai do círculo à superclasse.
- **Subclasse definida pelo usuário**: quando não há condição para determinar os membros — a condição de membro é especificada individualmente para cada entidade pelo usuário (não por condição avaliável automaticamente).
- **Restrição de disjunção (ou desconexão)**: especifica que as subclasses da especialização precisam ser **disjuntas** — uma entidade pode ser membro de **no máximo uma** das subclasses. Uma especialização definida por atributo **implica** disjunção (se o atributo for de valor único). Notação: **d** dentro do círculo (de *disjoint*).
- Se as subclasses **não** forem restringidas a ser disjuntas, seus conjuntos podem ser **sobrepostos** (*overlapping*) — a mesma entidade do mundo real pode ser membro de mais de uma subclasse. Esse é o caso **padrão**, indicado por um **o** dentro do círculo (de *overlapping*).
- **Restrição de completude (ou totalidade)**: pode ser **total** ou **parcial**.
  - **Especialização total**: **toda** entidade da superclasse precisa ser membro de **pelo menos uma** subclasse — mostrada com **linha dupla** conectando a superclasse ao círculo.
  - **Especialização parcial**: permite que uma entidade não pertença a nenhuma das subclasses — mostrada com **linha simples**.
- Disjunção e completude são **restrições independentes**, logo existem **quatro combinações possíveis**:
  - Disjunção, total.
  - Disjunção, parcial.
  - Sobreposição, total.
  - Sobreposição, parcial.
- A restrição correta é determinada pelo significado do mundo real. Em geral, uma superclasse identificada pelo processo de **generalização** costuma ser **total**, pois é *derivada das* subclasses.

**4.3.2 Hierarquias e reticulado da especialização e generalização**
- A própria subclasse pode ter mais subclasses especificadas nela, formando uma **hierarquia** ou um **reticulado** de especializações.
- **Hierarquia de especialização**: restrição de que cada subclasse participa **como subclasse** em **apenas um** relacionamento de classe/subclasse — cada subclasse tem apenas **um pai**, resultando em uma **estrutura de árvore**.
- **Reticulado de especialização**: uma subclasse pode ser subclasse em **mais de um** relacionamento de classe/subclasse (ex.: Figura 4.6, ENGENHEIRO é subclasse de FUNCIONARIO e também superclasse de GERENTE_ENGENHEIRO).
- Em uma hierarquia/reticulado, uma subclasse herda atributos não só de sua superclasse direta, mas de **todas** as superclasses predecessoras, até a **raiz** da hierarquia, se necessário. Uma entidade pode existir em vários **nós folha** da hierarquia — um **nó folha** é uma classe que **não tem subclasses próprias**.
- **Subclasse compartilhada**: subclasse com **mais de uma** superclasse (ex.: GERENTE_ENGENHEIRO, subclasse de ENGENHEIRO, GERENTE e FUNCIONARIO_MENSAL simultaneamente). Leva ao conceito de **herança múltipla** — a subclasse compartilhada herda diretamente atributos e relacionamentos de múltiplas superclasses. A existência de pelo menos uma subclasse compartilhada leva a um **reticulado** (e portanto à herança múltipla); sem subclasse compartilhada, teríamos apenas **herança simples**.
- **Regra importante da herança múltipla**: se um atributo (ou relacionamento) originado na **mesma superclasse** for herdado mais de uma vez por caminhos diferentes no reticulado, ele deve ser incluído **apenas uma vez** na subclasse compartilhada (ex.: ALUNO_COLABORADOR herda os atributos de PESSOA apenas uma vez, mesmo chegando por FUNCIONARIO e por ALUNO).
- Alguns modelos/linguagens são limitados à **herança simples** e não permitem herança múltipla (subclasses compartilhadas); alguns modelos também não permitem que uma entidade tenha tipos múltiplos, sendo membro de apenas **uma classe folha** — nesses casos é necessário criar subclasses adicionais como nós-folha para cobrir todas as combinações possíveis (ex.: uma especialização sobreposta {F, E, A} exigiria **7 subclasses**: F, E, A, F_E, F_A, E_A, F_E_A).
- Os mesmos conceitos de hierarquia/reticulado se aplicam igualmente à **generalização** (podemos falar de hierarquias de generalização e reticulados de generalização).

**4.3.3 Utilizando especialização e generalização no refinamento de esquemas conceituais**
- **Especialização**: processo **top-down** (refinamento conceitual de cima para baixo) — o projetista começa com um tipo de entidade e define subclasses por especialização sucessiva, repetidamente definindo agrupamentos mais específicos.
- **Generalização**: processo **bottom-up** (síntese conceitual de baixo para cima) — o projetista primeiro descobre tipos de entidade mais específicos e depois os generaliza sucessivamente em superclasses.
- O projeto final de hierarquias/reticulados resultante de qualquer um dos processos pode ser **idêntico**; a única diferença está na ordem em que as construções foram criadas. Na prática, é provável que se use uma **combinação** dos dois processos.
- A noção de representar dados/conhecimento usando hierarquias e reticulados de superclasse/subclasse é muito comum em **sistemas baseados em conhecimento** e **sistemas especialistas** (combinam BD com IA); esquemas de representação do conhecimento baseados em **quadro (frame)** são muito semelhantes a hierarquias de classes. A especialização também é comum em metodologias de projeto de engenharia de software baseadas no paradigma **orientado a objeto**.

### 4.4 Modelagem dos tipos UNIÃO usando categorias
- Às vezes é necessário representar uma coleção de entidades a partir de **diferentes tipos de entidade**. Nesse caso, a subclasse representará uma coleção que é um **subconjunto da união** de entidades de tipos distintos — chamamos essa subclasse de **tipo de união** ou **categoria**.
- Exemplo clássico: PESSOA, BANCO e EMPRESA podem, todos, desempenhar o papel de **proprietário** de um veículo. Cria-se a categoria **PROPRIETARIO**, subclasse da **união** dos três conjuntos de entidades.
- Notação diagramática (Figura 4.8): superclasses conectadas a um círculo com o símbolo **∪** (operação de união de conjuntos); um arco com símbolo de subconjunto conecta o círculo à categoria (subclasse).
- **Diferença crucial entre categoria e subclasse compartilhada regular**: uma categoria tem **duas ou mais superclasses** que podem representar tipos de entidade **distintos**, enquanto outros relacionamentos de superclasse/subclasse sempre têm uma **única** superclasse. Uma subclasse compartilhada (ex.: GERENTE_ENGENHEIRO) é subclasse de **cada uma** das superclasses — a entidade deve existir em **todas** as coleções (é a **interseção**). Uma categoria é um subconjunto da **união** de suas superclasses — a entidade precisa existir em **apenas uma** delas.
- **Herança em categorias funciona de modo mais seletivo**: cada entidade PROPRIETARIO herda atributos de EMPRESA, PESSOA **ou** BANCO, dependendo da superclasse a que pertence (diferente de uma subclasse compartilhada, que herda **todos** os atributos de **todas** as superclasses).
- Diferença entre categoria VEICULO_REGISTRADO e superclasse generalizada VEICULO: na generalização, **todo** carro e **todo** caminhão é um VEICULO; na categoria, VEICULO_REGISTRADO inclui **alguns** carros e **alguns** caminhões, não necessariamente todos.
- Uma categoria pode ser **total** ou **parcial**. **Total**: mantém a união de **todas** as entidades das superclasses (linha dupla). **Parcial**: mantém um subconjunto da união (linha simples).
- As superclasses de uma categoria podem ter **diferentes atributos-chave** (ex.: PROPRIETARIO) ou o **mesmo** atributo-chave (ex.: VEICULO_REGISTRADO). Se a categoria for **total** (não parcial), pode ser alternativamente representada como uma especialização/generalização total — escolha é **subjetiva**: se as classes representam o mesmo tipo de entidades e compartilham vários atributos, inclusive a mesma chave, prefere-se especialização/generalização; caso contrário, categorização é mais apropriada.
- Algumas metodologias de modelagem **não possuem** tipos de união; nesses modelos, um tipo de união precisa ser representado **indiretamente** (Seção 9.2).

### 4.5 Exemplo de esquema UNIVERSIDADE em EER, opções de projeto e definições formais

**4.5.1 Exemplo do banco de dados UNIVERSIDADE (Figura 4.9)** — requisitos diferentes do exemplo da Seção 3.10:
- Duas subclasses de **PESSOA**: **PROFESSOR** (`Nivel`, `Sala_professor`, `Telefone_professor`, `Salario`; relacionado a departamento(s) via `PERTENCE`, M:N) e **ALUNO** (`Tipo_aluno`: novato=1, segundo ano=2, ..., mestrado=5, doutorado=6; vinculado a departamento principal/secundário via `VINCULO_PRINCIPAL`/`VINCULO_SECUNDARIO`, matriculado em turmas via `MATRICULADO`, disciplinas cursadas via `CURSOU` com atributo `Nota`).
- **ALUNO_POSGRADUACAO**: subclasse de ALUNO, predicado `(Tipo_aluno = 5 ou 6)`; atributo composto multivalorado `Titulos`; relacionado a orientador (`ORIENTA`) e banca (`PARTICIPA_BANCA`).
- **DEPARTAMENTO** (`Nome_departamento`, `Telefone_departamento`, `Sala_departamento`) relacionado a seu diretor (`ESTA_DIRETOR`) e à faculdade que o administra (`ADMINISTRADO`). **FACULDADE** (`Nome_faculdade`, `Sala_faculdade`, `Reitor`).
- **DISCIPLINA** (`Cod_disciplina`, `Nome_disciplina`, `Descricao`) oferece várias **TURMA** (`Cod_turma`, `Ano`, `Periodo`). **TURMA_ATUAL** é subclasse de TURMA com predicado `Periodo = Periodo_atual e Ano = Ano_atual`. Turma relacionada ao professor que lecionou/leciona (`LECIONA`).
- **PROFESSOR_PESQUISADOR**: **categoria**, subconjunto da união de PROFESSOR e ALUNO_POSGRADUACAO — inclui todos os professores e os alunos de pós-graduação que recebem apoio de ensino/pesquisa.
- **BOLSA** (`Titulo`, `Numero`, `Agencia`, `Data_inicial`): relacionada a um professor responsável (`RESPONSAVEL`) e a todos os pesquisadores apoiados (`APOIO`, com atributos `Inicio`, `Termino`, `Dedicacao`).

**4.5.2 Escolhas de projeto para especialização/generalização — diretrizes:**
- Muitas especializações/subclasses tornam o modelo preciso, mas podem deixar o projeto **muito confuso** — representar apenas as subclasses julgadas necessárias.
- Se uma subclasse tem **poucos** atributos específicos e nenhum relacionamento específico, pode ser **mesclada** à superclasse (atributos específicos ficam NULL para quem não é membro; um atributo de *tipo* pode indicar a subclasse).
- Da mesma forma, se **todas** as subclasses de uma especialização tiverem alguns atributos específicos e nenhum relacionamento específico, podem ser mescladas à superclasse e substituídas por um ou mais atributos de *tipo*.
- **Tipos de união e categorias devem ser evitados**, em geral, a menos que a situação definitivamente os justifique — tentar modelar com especialização/generalização quando possível.
- A escolha das restrições disjunta/sobreposta e total/parcial é controlada pelas regras do minimundo. Se os requisitos não indicarem restrição específica, o **padrão** geralmente é **sobreposição e parcial** (não especifica nenhuma restrição sobre a condição de membro).
- Exemplo de aplicação da diretriz de "mesclar": ao invés de manter subclasses sem atributos específicos, acrescentar atributos `Tipo_emprego` {Secretária, Engenheiro, Técnico}, `Forma_pagamento` {Mensal, Horista} e `É_gerente` {Sim, Não} diretamente em FUNCIONARIO.

**4.5.3 Definições formais para os conceitos do modelo EER**
- **Classe**: define um tipo de entidade e representa um conjunto de coleções de entidades desse tipo — inclui qualquer construção EER que corresponda a coleções de entidades (tipos de entidade, subclasses, superclasses, categorias). *(nota: aqui "classe" ≠ uso comum em POO como C++, onde classe é definição de tipo estruturado com funções aplicáveis.)*
- **Subclasse S**: classe cujas entidades sempre precisam ser um **subconjunto** das entidades de outra classe, chamada **superclasse C** do relacionamento superclasse/subclasse (ou É_UM), indicado por `C/S`. Sempre: **S ⊆ C**.
- **Especialização Z = {S₁, S₂, ..., Sₙ}**: conjunto de subclasses que têm a **mesma superclasse G** (ou seja, `G/Sᵢ` é um relacionamento superclasse/subclasse para `i = 1,2,...,n`). `G` é chamado **tipo de entidade generalizada** (ou superclasse da especialização, ou generalização das subclasses).
  - Z é **total** se sempre (em qualquer ponto no tempo): `∪(i=1 a n) Sᵢ = G`. Caso contrário, é **parcial**.
  - Z é **disjunta** se sempre: `Sᵢ ∩ Sⱼ = ∅ (conjunto vazio) para i ≠ j`. Caso contrário, é **sobreposta**.
- Uma subclasse S de C é **definida por predicado** se um predicado `p` sobre atributos de C for usado para especificar quais entidades em C são membros de S — ou seja, `S = C[p]`, onde `C[p]` é o conjunto de entidades de C que satisfazem `p`. Uma subclasse que não é definida por predicado é **definida pelo usuário**.
- Uma especialização Z (ou generalização G) é **definida por atributo** se um predicado `(A = cᵢ)`, onde `A` é atributo de G e `cᵢ` é valor constante do domínio de A, for usado para especificar a condição de membro em cada subclasse `Sᵢ` de Z. Se `cᵢ ≠ cⱼ` para `i ≠ j` e A for de valor único, então a especialização será **disjunta**.
- **Categoria T**: classe que é subconjunto da **união** de `n` superclasses `D₁, D₂, ..., Dₙ`, `n > 1`: `T ⊆ (D₁ ∪ D₂ ... ∪ Dₙ)`. Um predicado `pᵢ` sobre os atributos de `Dᵢ` pode especificar os membros de cada `Dᵢ` que são membros de T: `T = (D₁[p₁] ∪ D₂[p₂] ... ∪ Dₙ[pₙ])`.
- A definição de **tipo de relacionamento** do Capítulo 3 é estendida: qualquer **classe** — não apenas um tipo de entidade — pode participar de um relacionamento (substituindo "tipo de entidade" por "classe"). A notação gráfica EER é coerente com a ER porque todas as classes são representadas por retângulos.

### 4.6 Notação UML para especialização e generalização (continuação da Seção 3.8)
- Notação básica (Figura 4.10): subclasses conectadas por **linhas verticais** a uma **linha horizontal**, que tem um **triângulo** conectando-a por outra linha vertical até a superclasse.
- **Triângulo preto** = especialização/generalização com restrição **disjunta**. **Triângulo contornado (vazado)** = restrição de **sobreposição**.
- A superclasse-raiz é chamada **classe base**; as subclasses (nós-folha) são chamadas **classes de folha**.
- No projeto de banco de dados, preocupamo-nos principalmente com a especificação de **classes concretas**, cujas coleções de objetos são armazenadas permanente (persistentemente) no BD.
- Em UML existem outros detalhes fora do escopo deste livro (mais relevantes à engenharia de software), como os **tipos de classe**:
  - **Classes abstratas**: definem atributos e operações, mas **não têm** objetos correspondentes — usadas para especificar um conjunto de atributos/operações que podem ser herdados.
  - **Classes concretas**: podem ter objetos (entidades) instanciados.
  - **Classes de template**: especificam um modelo que também pode ser usado para definir outras classes.

### 4.7 Conceitos de abstração de dados, representação do conhecimento (RC) e ontologia
- A **representação do conhecimento (RC)**, da IA, tem objetivo de desenvolver conceitos para modelar com precisão um **domínio de conhecimento**, criando uma **ontologia** que descreve os conceitos do domínio e seus inter-relacionamentos (usada para armazenar/manipular conhecimento, tirar conclusões, tomar decisões, responder perguntas).
- Semelhanças/diferenças entre RC e modelos de dados semânticos:
  - Ambas usam **abstração** para identificar propriedades comuns, suprimindo diferenças insignificantes.
  - Ambas oferecem conceitos, relacionamentos, restrições, operações e linguagens.
  - RC geralmente é **mais ampla em escopo** — inclui regras (inferência, dedução), conhecimento incompleto/padrão, conhecimento temporal/espacial.
  - Esquemas RC incluem **mecanismos de raciocínio** que deduzem fatos adicionais (a maioria dos SGBDs atuais só responde a consultas diretas; sistemas baseados em conhecimento com RC podem responder consultas envolvendo **inferências**).
  - Esquemas RC costumam **misturar esquemas com instâncias** (para flexibilidade na representação de exceções), o que resulta em **ineficiências** quando implementados, especialmente com grande quantidade de dados estruturados.

**4.7.1 Classificação e instanciação** — dois conceitos **inversos**:
- **Classificação**: atribuir sistematicamente objetos/entidades semelhantes a tipos classe/entidade — coleções de objetos que compartilham os mesmos atributos, relacionamentos e restrições são classificadas em classes, simplificando a descoberta de suas propriedades.
- **Instanciação**: inverso da classificação — geração e exame específico de objetos distintos de uma classe. Uma instância de objeto está relacionada à sua classe por um relacionamento **É_UMA_INSTÂNCIA_DE** ou **É_UM_MEMBRO_DE**.
- Diagramas EER **não** apresentam instâncias; diagramas UML permitem uma forma de instanciação (exibição de objetos individuais) — não discutida na introdução do livro a diagramas de classe UML.
- **Objetos de exceção**: objetos que exibem propriedades que diferem em alguns aspectos dos demais da classe — esquemas RC permitem exceções mais variadas que modelos de BD.
- **Propriedades de classe**: certas propriedades se aplicam à classe como um todo, não aos objetos individuais — esquemas RC e diagramas UML permitem isso; o modelo EER não provê explicitamente, mas pode ser estendido.
- No modelo EER: entidades classificadas em tipos de entidade (por atributos/relacionamentos básicos); classificadas ainda em subclasses/categorias (semelhanças e diferenças/exceções); instâncias de relacionamento classificadas em tipos de relacionamento.
- Modelos de RC permitem **esquemas de classificação múltiplos**, em que uma classe é instância de outra classe (chamada **metaclasse**) — isso **não pode** ser representado diretamente no modelo EER, pois há apenas **dois níveis** (classes e instâncias); o único relacionamento entre classes no EER é o de superclasse/subclasse. Em RC, uma instância pode, por si só, ser outra classe, permitindo esquemas de classificação **multiníveis**.

**4.7.2 Identificação**
- Processo de abstração pelo qual classes e objetos se tornam **exclusivamente identificáveis** por meio de algum **identificador** (ex.: nome de classe identifica exclusivamente uma classe inteira em um esquema).
- Necessário mecanismo adicional para distinguir **instâncias de objeto distintas** por identificadores de objeto, e para identificar **múltiplas manifestações no BD do mesmo objeto do mundo real** (ex.: uma tupla em PESSOA e outra em ALUNO representando a mesma entidade — sem referência cruzada apropriada em tempo de projeto, não há como identificar essa coincidência).
- Identificação necessária em **dois níveis**: (1) para distinguir objetos e classes de BD; (2) para identificar objetos de BD e relacioná-los a seus equivalentes no mundo real.
- No EER, identificação de construções de esquema baseia-se em **nomes exclusivos**: cada classe (tipo de entidade, subclasse, categoria ou tipo de relacionamento) precisa ter nome distinto; nomes de atributos de uma classe também precisam ser distintos.
- No nível de objeto: valores de **atributos-chave** distinguem entidades de um tipo. Para tipos de entidade fraca: identificadas por combinação de **chave parcial** própria + as do(s) proprietário(s). Instâncias de relacionamento: identificadas por alguma combinação das entidades relacionadas, dependendo da razão de cardinalidade.

**4.7.3 Especialização e generalização**
- **Especialização**: processo de classificar uma classe de objetos em subclasses mais especializadas — é o **refinamento conceitual**.
- **Generalização**: processo inverso de generalizar várias classes em uma classe abstrata de nível mais alto — é a **síntese conceitual**.
- Chamamos o relacionamento entre uma subclasse e suas superclasses de **É_UMA_SUBCLASSE_DE**, ou simplesmente **É_UM** (mesmo relacionamento discutido na Seção 4.5.3).

**4.7.4 Agregação e associação**
- **Agregação**: conceito de abstração para criação de objetos compostos com base em seus objetos componentes. Três casos relacionados ao EER:
  1. Agregamos valores de atributo de um objeto para formar o objeto inteiro.
  2. Representamos um relacionamento de agregação como um relacionamento comum.
  3. **(não provido explicitamente pelo EER)**: possibilidade de combinar objetos relacionados por uma instância de relacionamento em particular a um **objeto agregado de nível superior** — útil quando o próprio objeto agregado precisa se relacionar a outro objeto. Chamamos o relacionamento entre objetos primitivos e seu objeto de agregação de **É_UMA_PARTE_DE**; o inverso é **É_UM_COMPONENTE_DE**. A UML possibilita os três tipos de agregação.
- **Associação**: abstração usada para associar objetos de várias **classes independentes** — às vezes semelhante ao 2º uso da agregação. Representada no EER por tipos de relacionamento e, em UML, por associações. Chamada de **É_ASSOCIADO_A**.
- Exemplo ilustrativo (Figura 4.11, entrevistas de emprego): tratar ENTREVISTA como classe para associá-la a OFERTA_EMPREGO.
  - (b) **Incorreto**: exige que toda instância de ENTREVISTA tenha uma oferta.
  - (c) **Não permitido**: o modelo ER não permite relacionamentos entre relacionamentos.
  - (d) Criar uma **classe agregada de nível mais alto** (EMPRESA+CANDIDATO+ENTREVISTA) relacionada a OFERTA_EMPREGO — chamado **objeto composto ou molecular**; alguns modelos semânticos permitem isso, mas o EER descrito no livro não.
  - (e) **Representação correta no ER**: criar novo tipo de entidade fraca ENTREVISTA e relacioná-lo a OFERTA_EMPREGO — sempre é possível representar corretamente criando tipos de entidade adicionais.
- **Distinção estrutural principal** entre agregação e associação: ao excluir uma instância de **associação**, os objetos participantes podem continuar a existir; mas, se dermos suporte à noção de objeto de **agregação** (ex.: CARRO composto de MOTOR, CHASSI, PNEUS), excluir o objeto CARRO corresponde a excluir todos os seus componentes.

**4.7.5 Ontologias e a web semântica**
- **Web semântica**: projeto que tenta permitir troca de informações significativas entre computadores na web, criando modelos de representação do conhecimento genéricos.
- **Ontologia**: considerada a base mais promissora para a web semântica. Definição mais usada: **uma especificação de uma conceitualização** *(Gruber, 1995)*.
  - **Conceitualização**: conjunto de conceitos usados para representar a parte da realidade/conhecimento de interesse de uma comunidade de usuários.
  - **Especificação**: a linguagem e os termos do vocabulário usados para especificar a conceitualização.
  - A mesma conceitualização pode ser especificada em linguagens diferentes, gerando ontologias separadas — **não há consenso** sobre o que exatamente é uma ontologia.
- Maneiras possíveis de descrever ontologias:
  - **Thesaurus** (ou dicionário/glossário de termos): descreve relacionamentos entre palavras (vocabulário).
  - **Taxonomia**: descreve como conceitos se relacionam usando estruturas semelhantes à especialização/generalização.
  - **Esquema de banco de dados detalhado**: considerado por alguns uma ontologia que descreve conceitos (entidades/atributos) e relacionamentos de um minimundo.
  - **Teoria lógica**: usa conceitos da lógica matemática para definir conceitos e inter-relacionamentos.
- Diferença principal entre ontologia e esquema de BD: o esquema está limitado a um **pequeno subconjunto** do minimundo (para armazenar/gerenciar dados); uma ontologia costuma ser mais **geral**, tentando descrever uma parte da realidade ou domínio de interesse o mais completamente possível.

### 4.8 Resumo — lista de checagem final
Confira se você sabe explicar cada um destes itens de cabeça:
- Extensões ao modelo ER que melhoram capacidades de representação (modelo EER).
- Conceito de subclasse/superclasse e herança de atributo/relacionamento.
- Quando criar classes de entidade adicionais (atributos específicos ou tipos de relacionamento específicos).
- Dois processos para definir hierarquias/reticulados superclasse/subclasse: **especialização** e **generalização**.
- Tipos de restrição sobre especialização/generalização: **total/parcial** e **disjunta/sobreposta**.
- Conceito de **categoria** (tipo de união) — subconjunto da união de duas ou mais classes.
- Definições formais de todos os conceitos EER (classe, subclasse, especialização, categoria).
- Notação UML para especialização/generalização (triângulo preto/contornado, classe base/folha).
- RC e sua relação com a modelagem semântica de dados.
- Os quatro pares de conceitos de abstração: classificação/instanciação, identificação, especialização/generalização, agregação/associação — e como se relacionam ao EER e à UML.

