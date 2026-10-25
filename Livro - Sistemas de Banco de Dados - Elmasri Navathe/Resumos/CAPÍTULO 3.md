# Capítulo 3 — Modelagem de Dados Usando o Modelo Entidade-Relacionamento (ER)

### Papel dos modelos conceituais no projeto de BD (Seção 3.1)
- **Aplicação de banco de dados**: um banco de dados específico + os programas associados que implementam suas consultas e atualizações (interfaces gráficas/GUIs, formulários, menus, apps móveis).
- Fases do processo de projeto (Figura 3.1), a partir do **Minimundo**:
  1. **Levantamento e análise de requisitos** → gera **requisitos funcionais** e **requisitos de dados**.
  2. **Requisitos funcionais** → **Análise funcional** → especificação da transação de alto nível → **Projeto do programa de aplicação** → **Implementação da transação** → programas de aplicação.
  3. **Requisitos de dados** → **Projeto conceitual** → esquema conceitual (modelo de alto nível) → **Projeto lógico (mapeamento do modelo de dados)** → esquema lógico (modelo de um SGBD específico) → **Projeto físico** → esquema interno.
  - Linha divisória: tudo acima é **independente do SGBD**; abaixo dela é **específico do SGBD**.
- **Requisitos funcionais**: operações/transações definidas pelo usuário (consultas e atualizações) a serem aplicadas ao BD. Usam-se diagramas de fluxo de dados, diagramas de sequência, cenários (técnicas de engenharia de software).
- **Projeto conceitual**: cria o **esquema conceitual** com um modelo de dados de alto nível. O esquema conceitual é uma descrição **concisa** dos requisitos de dados dos usuários — inclui tipos de entidade, relacionamentos e restrições — sem detalhes de implementação. Serve de referência para conferir que os requisitos foram atendidos e para comunicação com usuários não técnicos.
- **Projeto lógico (mapeamento do modelo de dados)**: transforma o esquema conceitual do modelo de alto nível para o modelo de dados de implementação do SGBD (ex.: modelo relacional/SQL); normalmente automatizado/semiautomatizado.
- **Projeto físico**: especifica estruturas de armazenamento internas, organização de arquivos, índices, caminhos de acesso e parâmetros físicos.
- O **modelo ER** é um modelo de dados conceitual de alto nível popular.
- **UML (Unified Modeling Language)**: metodologia de modelagem de objeto cada vez mais popular; seus **diagramas de classe** são semelhantes aos diagramas ER (uma **classe** é semelhante a um **tipo de entidade**); especificam também **operações**, o que o ER não faz.

### Exemplo de aplicação: banco de dados EMPRESA (Seção 3.2) — decorar os requisitos
- Empresa organizada em **departamentos**: nome exclusivo, número exclusivo, um funcionário que o gerencia (registra-se a **data de início** da gerência), pode ter **várias localizações**.
- Departamento controla vários **projetos**: nome exclusivo, número exclusivo, localização.
- BD armazena de cada **funcionário**: nome, **Cpf**, endereço, salário, sexo, data de nascimento. Funcionário é designado a **um** departamento, mas pode trabalhar em **vários projetos** (não necessariamente do mesmo departamento) — registra-se o número de **horas por semana** em cada projeto e o **supervisor direto** (outro funcionário).
- BD registra os **dependentes** de cada funcionário: nome, sexo, data de nascimento, parentesco.

### Entidades e atributos (Seção 3.3.1)
- **Entidade**: conceito básico do modelo ER — uma coisa/objeto do mundo real com existência **independente**. Pode ter existência **física** (pessoa, carro, casa, funcionário) ou **conceitual** (empresa, cargo, curso).
- **Atributos**: propriedades específicas que descrevem uma entidade (ex.: FUNCIONARIO → nome, idade, endereço, salário, cargo). Uma entidade em particular tem um **valor** para cada atributo.
- Três classificações de atributo (podem se combinar): **simples vs. composto**, **valor único vs. multivalorado**, **armazenado vs. derivado**.

**Atributos compostos vs. simples (atômicos)**
- **Composto**: pode ser dividido em subpartes menores com significado independente. Ex.: `Endereco` → `Logradouro, Cidade, Estado, Cep`; `Logradouro` pode se subdividir ainda em `Numero, Rua, Numero_apartamento` (atributos compostos formam **hierarquia**).
- **Simples/atômico**: não é divisível.
- O valor de um atributo composto é a **concatenação** dos valores de seus componentes.
- Úteis quando o usuário às vezes se refere ao atributo como um todo, às vezes a seus componentes específicos; se só é referenciado como um todo, não precisa ser subdividido.

**Atributos de valor único vs. multivalorados**
- **Valor único**: a maioria dos atributos — um único valor por entidade (ex.: `Idade`).
- **Multivalorado**: conjunto de valores para a mesma entidade (ex.: `Cores` de um carro, `Formacao_academica` de uma pessoa — diferentes entidades podem ter diferentes *números* de valores). Pode ter limite mínimo/máximo de valores (ex.: `Cores` restrito a 1–2 valores).

**Atributos armazenados vs. derivados**
- Quando dois valores estão relacionados (um pode ser calculado a partir do outro): o calculado é **derivado**, o outro é **armazenado**. Ex.: `Idade` (derivado) é calculável a partir de `Data_nascimento` (armazenado).
- Um atributo derivado também pode vir de **entidades relacionadas** — ex.: `Numero_de_funcionarios` de DEPARTAMENTO, derivado contando os funcionários relacionados a ele.

**Valores NULL**
- Usado quando uma entidade não tem valor aplicável para um atributo, ou quando o valor é desconhecido.
- Dois significados principais: **não aplicável** (ex.: `Numero_apartamento` para quem mora em casa) e **desconhecido**.
- "Desconhecido" se subdivide em: (1) o valor **existe mas está faltando** (ex.: `Altura` = NULL) e (2) **não se sabe se o valor existe** (ex.: `Telefone_residencial` = NULL).

**Atributos complexos**
- Atributos compostos e multivalorados podem ser **aninhados arbitrariamente**.
- Notação: parênteses `( )` agrupam componentes de um atributo composto; chaves `{ }` indicam atributos multivalorados.
- Exemplo (Figura 3.5): `{Endereco_telefone( {Telefone(Codigo_area,Numero_telefone)}, Endereco(Logradouro(Numero,Rua,Numero_apartamento),Cidade,Estado,Cep) )}`.

### Tipos de entidade, conjuntos de entidade, chaves e conjuntos de valores (Seção 3.3.2)
- **Tipo de entidade**: define uma coleção (conjunto) de entidades que têm os **mesmos atributos**. Descrito por nome + atributos.
- **Conjunto de entidades** (ou coleção, ou **extensão**): a coleção de todas as entidades de um tipo de entidade em um dado momento. Tipo de entidade e conjunto de entidades costumam ser referenciados pelo mesmo nome, embora sejam conceitos distintos (nos modelos de objeto/objeto-relacional recebem nomes separados).

**Atributos-chave**
- **Chave** (restrição de exclusividade): atributo cujos valores são **distintos** para cada entidade do tipo. Ex.: `Nome` é chave de EMPRESA; `Cpf` é chave típica de PESSOA.
- **Chave composta**: vários atributos juntos formam a chave — a **combinação** precisa ser exclusiva. Deve ser **mínima**: todos os atributos componentes precisam estar incluídos para garantir a exclusividade (atributos supérfluos não entram na chave).
- Um tipo de entidade pode ter **mais de um** atributo-chave (ex.: CARRO tem `Cod_veiculo` e `Registro`, cada um chave por si só; `Registro` é uma chave **composta** de `Estado` + `Numero`).
- Um tipo de entidade pode **não ter chave alguma** → é chamado **tipo de entidade fraca** (Seção 3.5).
- Notação: nome do atributo-chave **sublinhado** dentro da oval; se dois atributos forem sublinhados **separadamente**, cada um é uma chave por si só.
- A restrição-chave vale para **qualquer** conjunto de entidades do tipo em **qualquer** ponto no tempo (não é propriedade de um conjunto específico) — deriva das restrições do minimundo, e precisa continuar válida **para sempre** (por isso `Nome` normalmente não serve de chave: duas pessoas podem ter o mesmo nome).
- **Não existe conceito de chave primária no modelo ER** apresentado no livro — ela só será escolhida durante o mapeamento para um esquema relacional (Capítulo 9).

**Conjuntos (domínios) de valores**
- **Conjunto de valores (domínio)**: especifica os valores possíveis que um atributo simples pode assumir para cada entidade. Não é exibido nos diagramas ER básicos (embora possa aparecer em diagramas de classe UML). Semelhante aos tipos de dados básicos de linguagens de programação (inteiro, cadeia de caracteres, booleano, real, enumerado, intervalo).
- Definição matemática: um atributo `A` do conjunto de entidades `E`, com conjunto de valores `V`, é uma **função** de `E` no conjunto de potência `P(V)` de `V`: `A: E → P(V)`. `A(e)` é o valor do atributo `A` para a entidade `e`.
- **NULL** é representado pelo **conjunto vazio**. Para atributo de valor único, `A(e)` é restrito a um **conjunto singular** (um só elemento); para multivalorado, não há essa restrição.
- Para um atributo **composto** `A`, o conjunto de valores é o conjunto de potência do produto cartesiano `P(V₁) × P(V₂) × ... × P(Vₙ)` dos conjuntos de valores dos componentes simples: `V = P(P(V₁) × P(V₂) × ... × P(Vₙ))`.
- O conjunto de valores oferece **todos** os valores possíveis; só um pequeno número deles existe de fato no BD em determinado momento (os que correspondem ao minimundo atual).

**Projeto conceitual inicial do BD EMPRESA (Seção 3.3.3)**
- 4 tipos de entidade identificados (um por item da especificação, Figura 3.8):
  1. **DEPARTAMENTO**: `Nome`, `Numero` (ambos chave, separados), `Localizacoes` (multivalorado), `Gerente`, `Data_inicio_gerente`.
  2. **PROJETO**: `Nome`, `Numero`, `Localizacao`, `Departamento_gerenciador`.
  3. **FUNCIONARIO**: `Nome` (composto: `Primeiro_nome`, `Nome_meio`, `Ultimo_nome`), `Cpf`, `Data_nascimento`, `Sexo`, `Endereco`, `Salario`, `Departamento`, `Supervisor`, `Trabalha_em` (com `Projeto`, `Horas`).
  4. **DEPENDENTE**: `Nome_dependente`, `Sexo`, `Data_nascimento`, `Parentesco`, `Funcionario`.
- Atenção: `Gerente`, `Departamento_gerenciador`, `Departamento`, `Supervisor`, `Trabalha_em` e `Funcionario` são, na verdade, **relacionamentos disfarçados de atributo** — serão refinados nas Seções 3.4/3.6.

### Relacionamentos, grau, papéis e relacionamentos recursivos (Seção 3.4)
- **Tipo de relacionamento R** entre `n` tipos de entidade define um conjunto de associações (**conjunto de relacionamentos**) entre entidades desses tipos.
- Definição matemática: `R` é um conjunto de **instâncias de relacionamento** `rᵢ`, onde cada `rᵢ` associa `n` entidades individuais `(e₁, e₂, ..., eₙ)`, sendo cada `eⱼ` membro do conjunto de entidades `Eⱼ`. Um conjunto de relacionamentos é, portanto, uma relação matemática sobre `E₁ × E₂ × ... × Eₙ` (ou um subconjunto do produto cartesiano).
- Cada tipo de entidade `Eⱼ` é dito **participar** no tipo de relacionamento `R`; cada entidade individual **participa** na instância de relacionamento.
- Informalmente, cada instância `rᵢ` é uma associação de entidades que representa o fato de que elas estão relacionadas de alguma forma no minimundo — inclui exatamente **uma** entidade de cada tipo participante.
- Notação: relacionamentos = **losangos** conectados por linhas retas às caixas retangulares dos tipos de entidade participantes; o nome do relacionamento fica dentro do losango.

**Grau de um tipo de relacionamento (Seção 3.4.2)**
- **Grau**: número de tipos de entidade participantes. Grau 2 = **binário**; grau 3 = **ternário** (ex.: FORNECE entre FORNECEDOR, PROJETO e PEÇA). Relacionamentos podem ter qualquer grau, mas os **binários** são os mais comuns; os de grau maior tendem a ser mais complexos (ver Seção 3.9).
- **Relacionamentos como atributos**: um relacionamento binário pode ser pensado em termos de atributo, sempre com **duas opções/pontos de vista** — ex.: atributo `Departamento` em FUNCIONARIO (referência a DEPARTAMENTO) **ou** atributo multivalorado `Funcionarios` em DEPARTAMENTO (conjunto de potência de FUNCIONARIO). Qualquer um dos dois pode representar o relacionamento — mas não os dois ao mesmo tempo (geraria redundância, salvo se controlada). Essa ideia fundamenta os **modelos de dados funcionais**; em BDs de objeto, relacionamentos podem virar atributos de referência (unidirecionais ou como inversos); em BDs relacionais, **chaves estrangeiras** são um tipo de atributo de referência usado para representar relacionamentos. Se os dois atributos inversos forem representados, ficam restritos a serem o inverso um do outro.
- **Nomes de papel**: o papel que cada entidade participante desempenha em uma instância de relacionamento; ajudam a explicar o significado do relacionamento (ex.: em TRABALHA_PARA, FUNCIONARIO desempenha o papel de *trabalhador*, DEPARTAMENTO o de *empregador*).
- Nomes de papel **não são tecnicamente necessários** quando todos os tipos de entidade participantes são distintos (o próprio nome do tipo de entidade já serve de nome de papel).
- Quando o **mesmo** tipo de entidade participa **mais de uma vez** em papéis diferentes → **relacionamento recursivo (autorrelacionado)**, e o nome do papel se torna **essencial**. Ex.: SUPERVISIONA relaciona FUNCIONARIO a FUNCIONARIO — participa como *supervisor* (ou chefe) e como *supervisionado* (ou subordinado). Na notação de instâncias, linhas marcadas '1' = papel de supervisor; '2' = papel de supervisionado.

**Restrições sobre relacionamentos binários (Seção 3.4.3)**
- Dois tipos principais de restrição estrutural: **razão de cardinalidade** e **participação**.
- **Razão de cardinalidade**: especifica o número **máximo** de instâncias de relacionamento em que uma entidade pode participar. Valores possíveis para binários: **1:1, 1:N, N:1, M:N**.
  - Ex.: TRABALHA_PARA é 1:N (DEPARTAMENTO:FUNCIONARIO) — um departamento tem qualquer número de funcionários (N), mas um funcionário trabalha para no máximo um departamento.
  - Exemplo 1:1: GERENCIA (funcionário gerencia no máx. 1 departamento; departamento tem no máx. 1 gerente).
  - Exemplo M:N: TRABALHA_EM (funcionário trabalha em vários projetos; projeto tem vários funcionários).
  - `N` significa **qualquer número** (zero ou mais) de entidades relacionadas; às vezes usa-se `*` no lugar de N.
- **Restrição de participação** (também chamada **restrição de cardinalidade mínima**): especifica o número **mínimo** de instâncias de relacionamento em que cada entidade deve participar — ou seja, se a existência da entidade **depende** de estar relacionada a outra.
  - **Participação total** (= **dependência de existência**): **toda** entidade do conjunto deve estar relacionada por meio do relacionamento (ex.: todo FUNCIONARIO precisa participar de TRABALHA_PARA).
  - **Participação parcial**: só **parte** do conjunto de entidades está relacionada (ex.: nem todo FUNCIONARIO participa de GERENCIA).
  - Razão de cardinalidade + restrição de participação = **restrições estruturais** de um tipo de relacionamento.
  - Notação: participação total = **linha dupla**; participação parcial = **linha simples**. (Podemos especificar nenhum mínimo — parcial — ou mínimo de um — total; a notação (min,max) permite valores mínimos específicos, Seção 3.7.4.)

**Atributos dos tipos de relacionamento (Seção 3.4.4)**
- Tipos de relacionamento também podem ter atributos, como os tipos de entidade. Ex.: `Horas` em TRABALHA_EM; `Data_inicio` em GERENCIA.
- Em relacionamentos **1:1 ou 1:N**, um atributo de relacionamento pode ser **migrado** para um dos tipos de entidade participantes:
  - Em 1:1: pode ir para **qualquer um** dos dois lados (cada entidade participa no máx. de uma instância).
  - Em 1:N: só pode ser migrado para o tipo de entidade do **lado N** (o lado 1 participa de no máximo uma instância; o lado N poderia ter vários valores diferentes, um por instância).
  - Decisão de onde colocar é **subjetiva** do projetista.
- Em relacionamentos **M:N**: o atributo é determinado pela **combinação** das entidades participantes (não por uma entidade isolada) — **precisa** ser especificado como atributo do relacionamento (não pode ser migrado). Ex.: `Horas` de TRABALHA_EM (M:N) é determinado pela combinação FUNCIONARIO-PROJETO.

### Tipos de entidade fraca (Seção 3.5)
- **Tipo de entidade fraca**: não possui atributo-chave próprio. **Tipo de entidade forte** (ou regular): possui atributo-chave.
- Entidades fracas são identificadas por estarem relacionadas a entidades específicas de outro tipo, combinadas com um de seus valores de atributo.
- O outro tipo = **tipo de entidade de identificação** (ou **proprietário**, também chamado **tipo de entidade pai** ou **dominante**).
- O relacionamento que liga a entidade fraca a seu proprietário = **relacionamento de identificação**.
- Um tipo de entidade fraca **sempre** tem **participação total** (dependência de existência) em relação a seu relacionamento de identificação — porque não pode ser identificada sem a entidade proprietária.
- **Nem toda dependência de existência gera entidade fraca**: ex. CARTEIRA_MOTORISTA depende de PESSOA para existir, mas tem sua própria chave (`Numero_habilitacao`) → não é fraca.
- Exemplo clássico: DEPENDENTE relacionado a FUNCIONARIO via relacionamento 1:N (`DEPENDEM_DE`). Dois dependentes de funcionários **distintos** podem coincidentemente ter os mesmos valores de atributo, mas ainda são entidades distintas — só são identificados depois de determinar a entidade FUNCIONARIO à qual cada um está relacionado. Diz-se que cada FUNCIONARIO **possui** seus dependentes.
- **Chave parcial**: atributo que identifica exclusivamente as entidades fracas relacionadas à **mesma** entidade proprietária (também chamada **discriminadora**). No pior caso, a chave parcial é um atributo composto por **todos** os atributos da entidade fraca.
- Notação: entidade fraca e seu relacionamento de identificação = caixas/losangos com **linhas duplas**; chave parcial = sublinhada com **linha tracejada/pontilhada**.
- Tipos de entidade fraca às vezes podem ser representados como **atributos complexos** (compostos/multivalorados) do proprietário — critério para escolher a representação de entidade fraca: quando ela participa **independentemente** de outros relacionamentos além do de identificação.
- Pode haver **qualquer quantidade de níveis** de entidade fraca (um proprietário pode ele mesmo ser fraco), e uma entidade fraca pode ter **mais de um** tipo de entidade de identificação e um relacionamento de identificação de **grau maior que dois** (ver Seção 3.9).

### Refinando o esquema EMPRESA (Seção 3.6) — os 6 relacionamentos finais
Depois de identificar os "atributos disfarçados", eles viram os 6 tipos de relacionamento do esquema EMPRESA (decorar cardinalidade + participação de cada um):
1. **GERENCIA** — 1:1, FUNCIONARIO×DEPARTAMENTO. Participação de FUNCIONARIO **parcial**; de DEPARTAMENTO **total** (departamento sempre tem gerente). Atributo: `Data_inicio`.
2. **TRABALHA_PARA** — 1:N, DEPARTAMENTO×FUNCIONARIO. Ambas as participações **totais**.
3. **CONTROLA** — 1:N, DEPARTAMENTO×PROJETO. Participação de PROJETO **total**; de DEPARTAMENTO **parcial** (nem todo departamento controla algum projeto).
4. **SUPERVISIONA** — 1:N, FUNCIONARIO(supervisor)×FUNCIONARIO(supervisionado) — recursivo. Ambas participações **parciais**.
5. **TRABALHA_EM** — M:N, FUNCIONARIO×PROJETO, atributo `Horas`. Ambas participações **totais**.
6. **DEPENDEM_DE** — 1:N, FUNCIONARIO×DEPENDENTE; é também o **relacionamento de identificação** da entidade fraca DEPENDENTE. Participação de FUNCIONARIO **parcial**; de DEPENDENTE **total**.
- Depois de definir os relacionamentos, **removem-se** dos tipos de entidade os atributos que foram refinados: `Gerente`/`Data_inicio_gerente` de DEPARTAMENTO; `Departamento_gerenciador` de PROJETO; `Departamento`/`Supervisor`/`Trabalha_em` de FUNCIONARIO; `Funcionario` de DEPENDENTE — regra geral: **minimizar redundância** no esquema conceitual (redundância desejada pode ser reintroduzida depois, no nível de armazenamento ou de visão de usuário).

### Diagramas ER, notação e convenções de nomes (Seção 3.7)
**Resumo da notação (Figura 3.14 — decorar todos os símbolos!)**
| Símbolo | Significado |
|---|---|
| Retângulo | Entidade (tipo forte/regular) |
| Retângulo duplo | Entidade fraca |
| Losango | Relacionamento |
| Losango duplo | Relacionamento de identificação |
| Oval | Atributo |
| Oval com linha (sublinhado) | Atributo-chave |
| Oval dupla | Atributo multivalorado |
| Ovais conectadas a uma oval | Atributo composto |
| Oval tracejada | Atributo derivado |
| Linha dupla `E₁—R══E₂` | Participação total de E₂ em R |
| `E₁ —1— R —N— E₂` | Razão de cardinalidade 1:N para E₁:E₂ em R |
| `R╱(min,max)╲E` | Restrição estrutural (min,max) na participação de E em R |

- Diagramas ER enfatizam **esquemas**, não instâncias — mais útil pois o esquema muda raramente e é bem menor.
- Atributos componentes de um atributo composto se conectam à **oval** do composto (não direto à entidade).
- Diagramas ER dão ênfase à estrutura; não mostram operações (diferente da UML).

**Nomeação de construções (Seção 3.7.2)**
- Nomes de tipo de entidade em **singular** (o nome se aplica a cada entidade individual, não à coleção).
- Convenção adotada: tipo de entidade e tipo de relacionamento em **MAIÚSCULAS**; atributo com só a inicial maiúscula; nomes de papel em **minúsculas**.
- Regra prática: **substantivos** da narrativa de requisitos → tendem a virar nomes de **tipo de entidade**; **verbos** → tendem a indicar nomes de **tipo de relacionamento**; substantivos adicionais que descrevem entidades → nomes de **atributo**.
- Escolher nomes de relacionamento binário que tornem o diagrama legível da **esquerda para direita** e de **cima para baixo** (exceção no livro: DEPENDEM_DE, lido de baixo para cima — poderia ser renomeado POSSUI_DEPENDENTES para inverter a leitura). Isso ilustra que um relacionamento binário pode ser descrito a partir de **qualquer um** dos dois tipos de entidade participantes.

**Escolhas de projeto (Seção 3.7.3)**
- Processo de projeto de esquema é **iterativo**: projeto inicial → refinamentos sucessivos. Refinamentos típicos:
  1. Atributo → relacionamento: quando se percebe que o atributo é uma **referência** a outro tipo de entidade (comum quando um par de atributos são inversos um do outro). Ao substituir, o atributo original deve ser **removido** (evitar redundância).
  2. Atributo repetido em vários tipos de entidade → **elevado/promovido** a tipo de entidade independente, relacionado aos demais. Ex.: `Departamento` repetido em ALUNO, PROFESSOR, DISCIPLINA → cria-se DEPARTAMENTO com `Nome_departamento`.
  3. Refinamento inverso: tipo de entidade com atributo isolado, relacionado a só **um** outro tipo → pode ser **rebaixado** a atributo desse outro tipo.
  4. Escolhas quanto ao **grau** de um relacionamento são discutidas na Seção 3.9; refinamentos de especialização/generalização ficam para o Capítulo 4.

**Notações alternativas — notação (min, max) (Seção 3.7.4)**
- Substitui a notação de razão de cardinalidade (1:1, 1:N, M:N) + linha simples/dupla.
- Associa um par de inteiros **(min, max)** a cada **participação** de um tipo de entidade `E` em um tipo de relacionamento `R`, com `0 ≤ min ≤ max` e `max ≥ 1`.
- Significado: cada entidade `e` de `E` participa de **pelo menos `min`** e **no máximo `max`** instâncias de relacionamento em `R`, a qualquer momento.
- `min = 0` → participação **parcial**; `min > 0` → participação **total**.
- É **mais precisa** que a notação de cardinalidade/linha — pode até especificar algumas restrições estruturais de relacionamentos de **grau maior**, mas **não é suficiente** para especificar certas restrições de chave nesses relacionamentos (ver Seção 3.9).
- Cuidado: em algumas notações (ex.: usadas em UML), o (min,max) é colocado nos **lados opostos** aos usados pelo livro (que segue a notação original de Abrial, 1974).
- Exemplo completo memorizável (Figura 3.15, esquema EMPRESA com min-max e nomes de papel):
  - TRABALHA_PARA: FUNCIONARIO (1,1) papel *Funcionario* — DEPARTAMENTO (4,N) papel *Departamento*.
  - GERENCIA: FUNCIONARIO (0,1) papel *Gerente* — DEPARTAMENTO (1,1) papel *Departamento gerenciado*.
  - CONTROLA: DEPARTAMENTO (0,N) — PROJETO (1,1) papel *Projeto controlado*.
  - SUPERVISIONA: FUNCIONARIO (0,N) papel *Supervisor* — FUNCIONARIO (0,1) papel *Supervisionado*.
  - TRABALHA_EM: FUNCIONARIO (1,N) papel *Trabalhador* — PROJETO (1,N) papel *Projeto*.
  - DEPENDEM_DE: FUNCIONARIO (0,N) papel *Funcionario* — DEPENDENTE (1,1) papel *Dependente*.

### Diagramas de classe UML (Seção 3.8)
- UML é bastante usada no projeto de software, com muitos tipos de diagrama; os **diagramas de classe** são uma notação alternativa aos diagramas ER.
- Correspondência de termos: **tipo de entidade (ER) ↔ classe (UML)**; **entidade (ER) ↔ objeto (UML)**.
- Uma **classe** é exibida como caixa com 3 seções: **nome da classe** (topo), **atributos** (meio), **operações** (embaixo — aplicáveis aos objetos individuais; **não** existem em diagramas ER).
- **Domínio** de um atributo pode ser indicado opcionalmente com `:` seguido do nome do domínio (ex.: `Sexo: {M,F}`).
- Atributo **composto** → modelado como **domínio estruturado**. Atributo **multivalorado** → geralmente modelado como **classe separada** (ex.: classe LOCALIZACAO).
- Tipos de relacionamento = **associações**; instâncias de relacionamento = **ligações**.
- **Associação binária**: linha conectando as classes, com nome opcional. Atributo de relacionamento = **atributo de ligação**, colocado em caixa conectada à linha por **linha tracejada**.
- Restrições de relacionamento em UML = **multiplicidades**, na forma `min..max`; asterisco `*` = sem limite máximo. Único `*` = `0..*`; único `1` = `1..1`.
- **Atenção**: as multiplicidades em UML ficam nos **lados opostos** de onde o (min,max) do modelo ER é colocado.
- Relacionamento recursivo/autorrelacionamento = **associação reflexiva** em UML; nomes de papel também ficam em posição oposta à do ER.
- Dois tipos de relacionamento em UML: **associação** e **agregação**. **Agregação**: representa relação entre um objeto **inteiro** e suas **partes componentes** — tem notação própria (losango pequeno do lado do "todo": notação **Todo ◇— Parte**). Estruturalmente, associação e agregação **não têm diferenças** — a escolha é subjetiva; no modelo ER ambas são representadas apenas como relacionamentos.
- Associações/agregações podem ser **unidirecionais** (seta indicando que só uma direção de acesso é necessária) ou **bidirecionais** (sem seta — padrão).
- Instâncias de relacionamento podem ser especificadas como **ordenadas** (ex.: funcionários de um departamento ordenados por `Data_inicio`).
- Nomes de associação são **opcionais** em UML.
- **Entidades fracas** em UML são modeladas com **associação (ou agregação) qualificada**: representa tanto o relacionamento de identificação quanto a chave parcial, numa caixa ligada à classe proprietária; a chave parcial é chamada **discriminador** em UML.

### Relacionamentos de grau maior que dois (Seção 3.9)
**Escolhendo entre binário e ternário/grau maior (3.9.1)**
- Um relacionamento de grau `n` tem `n` arestas no diagrama ER, uma para cada tipo de entidade participante.
- Um relacionamento **ternário genuíno** (ex.: FORNECE entre FORNECEDOR, PROJETO, PEÇA) representa informação **diferente** de três relacionamentos binários equivalentes (ex.: PODE_FORNECER, USA, FORNECE-binário) — a **existência** das três instâncias binárias **não implica** a existência da instância ternária correspondente, porque o **significado é diferente**.
- A decisão entre representar como relacionamento de grau `n` ou desmembrar em vários de grau menor deve se basear na **semântica** da situação. Solução típica: manter o relacionamento de grau `n` **junto com** um ou mais binários, se representarem significados diferentes e todos forem necessários.
- Se a ferramenta de modelagem só permitir relacionamentos **binários**, um ternário pode ser representado como **tipo de entidade fraca** (sem chave parcial, com **três relacionamentos de identificação** — os três participantes juntos são os proprietários), ou como **tipo de entidade regular** com uma **chave artificial/substituta** (ex.: `Cod_fornecimento`), relacionado aos três participantes por três relacionamentos binários N:1.
- Se um dos binários (ex.: PODE_LECIONAR) for **1:1**, o ternário correspondente pode se tornar **redundante** e ser **deduzido/omitido** a partir dos três binários.
- Uma entidade fraca pode ter um relacionamento de identificação **ternário (ou n-ário)**, com **vários** tipos de entidade proprietários simultaneamente (ex.: ENTREVISTA, fraca, com proprietários CANDIDATO e EMPRESA e chave parcial composta `Dep_data` = `Departamento`+`Data`).

**Restrições sobre relacionamentos ternários/grau maior (3.9.2)**
- Existem **duas notações** para restrições estruturais em relacionamentos n-ários, e elas especificam restrições **diferentes** — devem ser usadas **ambas** se quisermos determinar totalmente as restrições.
- **1ª notação** (baseada em razão de cardinalidade: `1`, `M`, `N` em cada arco): se, para uma combinação de dois participantes, só existir **um** valor do terceiro, coloca-se `1` na participação deste e `M,N` nas dos outros dois — isso especifica que essa combinação forma uma **chave** do conjunto de relacionamentos. Participações marcadas com `1` **não** precisam entrar na chave. Se todas as participações forem `M`/`N`, a chave é a combinação de **todos** os participantes.
- **2ª notação** (baseada em `(min,max)`): especifica que cada entidade participa de pelo menos `min` e no máximo `max` instâncias — **não** determina a chave de um relacionamento n-ário (`n>2`), mas **pode** determinar chaves em relacionamentos **binários**. É um tipo diferente de restrição (sobre a *quantidade* de participações de cada entidade, não sobre *quais combinações* são exclusivas).

### Outro exemplo: banco de dados UNIVERSIDADE (Seção 3.10)
- Tipos de entidade e principais atributos: **FACULDADE** (`Nome_faculdade`, `Sala_faculdade`, `Telefone_faculdade` + reitor); **DEPARTAMENTO** (`Nome_departamento`, `Cod_departamento`, `Sala_departamento`, `Telefone_departamento` + diretor + `Data_inicio`); **DISCIPLINA** (`Nome_disciplina`, `Cod_disciplina`, `Nivel`, `Creditos`, `Descricao`); **PROFESSOR** (`Cod_professor`, `Nome_professor`, `Sala_professor`, `Telefone_professor`, `Pontuacao`); **ALUNO** (`Nome_aluno` composto, `Matricula`, `Endereco`, `Telefone_aluno`, `Curso`, `Data_nascimento`); **TURMA** (`Cod_turma`, `Numero_turma`, `Periodo`, `Ano`, `Sala_de_aula` [`Predio`+`Numero_sala`], `Horario_semanal`).
- Relacionamentos principais: **ADMINISTRA** (Faculdade–Departamento), **TEM_REITOR** (Faculdade–Professor), **TEM_DIRETOR**/**EMPREGA** (Departamento–Professor), **DISPONIBILIZA** (Departamento–Disciplina), **TEM** (Departamento–Aluno), **LECIONA** (Professor–Turma), **CURSA** (Aluno–Turma, atributo `Nota`, participação de Aluno (0,N) e Turma **(5,N)** — turma precisa ter no mínimo 5 alunos), **OFERECIDA** (Disciplina–Turma).
- `Cod_turma` é exclusivo para **todas** as turmas já oferecidas (não só de um semestre). Mas o minimundo exige outras combinações de atributos **exclusivas** para cada TURMA além da chave:
  1. `[Numero_turma, Periodo, Ano, Cod_disciplina]` — números de turma de uma disciplina não se repetem no mesmo período/ano.
  2. `(Periodo, Ano, Sala_aula, Horario_semanal)` — uma sala não pode ser usada por duas turmas no mesmo horário.
  3. `[Periodo, Ano, Horario_semanal, Cod_professor]` — um professor não pode lecionar duas turmas no mesmo horário (salvo se for uma turma combinada).

### Resumo do capítulo (Seção 3.11) — lista de checagem final
Confira se você sabe explicar cada um destes itens de cabeça:
- Papel de um modelo de dados de alto nível no projeto de BD.
- Entidades e atributos; valores NULL; atributos simples/atômicos, compostos e multivalorados (podem se aninhar em atributos complexos); atributos armazenados vs. derivados.
- No nível de esquema: tipos de entidade e seus conjuntos de entidades; atributos-chave; conjuntos de valores (domínios); tipos de relacionamento e seus conjuntos de relacionamentos; papéis de participação.
- Dois métodos de restrição estrutural: (1) razão de cardinalidade (1:1, 1:N, M:N) + participação (total/parcial); (2) notação (min,max).
- Tipos de entidade fraca, tipo de entidade proprietária, relacionamento de identificação, chave parcial.
- Diagramas ER (notação completa) vs. diagramas de classe UML.
- Relacionamentos ternários/de grau maior e quando se distinguem de binários.
- O exemplo UNIVERSIDADE como aplicação adicional dos conceitos.