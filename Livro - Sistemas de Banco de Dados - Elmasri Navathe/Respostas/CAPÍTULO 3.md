# Perguntas de revisão

**3.1 Discuta o papel de um modelo de dados de alto nível no processo de projeto de banco de dados.**

Permite ao projetista se concentrar no uso dos dados sem se preocupar com detalhes de armazenamento e implementação. Serve de base para criar o esquema conceitual na fase de projeto conceitual, que é fácil de entender e serve como referência para verificar se os requisitos dos usuários foram atendidos e se não estão em conflito, além de facilitar a comunicação com usuários não técnicos.

**3.2 Liste os diversos casos em que o uso de um valor NULL seria apropriado.**

- É usado quando um atributo não possui um valor conhecido ou aplicável para determinada entidade.
- **Valor não aplicável:** o atributo não se aplica à entidade (ex.: Número_apartamento para quem mora em uma casa).
- **Valor desconhecido ou indisponível:** o valor existe, mas não é conhecido ou não está disponível no momento (ex.: Altura = NULL).
- **Não se sabe se o valor existe:** não se sabe se há um valor para aquele atributo (ex.: Telefone_residencial = NULL quando não se sabe se a pessoa possui telefone residencial).

**3.3 Defina os seguintes termos: entidade, atributo, valor de atributo, instância de relacionamento, atributo composto, atributo multivalorado, atributo derivado, atributo complexo, atributo-chave e conjunto de valores (domínio).**

- **Entidade:** uma coisa ou objeto do mundo real com existência independente. Pode ter existência física (pessoa, carro, casa etc.) ou conceitual (empresa, cargo, curso etc.).
- **Atributo:** propriedade específica que descreve uma entidade (ex.: FUNCIONARIO → nome, idade, endereço, salário e cargo). Uma entidade em particular possui um valor para cada atributo.
- **Valor de atributo:** valor associado a uma propriedade de uma entidade.
- **Instância de relacionamento:** associação entre entidades específicas que representa o fato de que elas estão relacionadas de alguma forma no minimundo.
- **Atributo composto:** atributo que pode ser dividido em subpartes menores com significado próprio.
- **Atributo multivalorado:** atributo que pode assumir vários valores para uma mesma entidade (ex.: cores de um carro, formação acadêmica de uma pessoa). Pode ter limites mínimos e máximos de valores.
- **Atributo derivado:** atributo cujo valor pode ser calculado a partir de outros atributos ou de entidades relacionadas. O atributo calculado é derivado, enquanto os atributos utilizados no cálculo geralmente são armazenados. Ex.: Número_de_funcionários de DEPARTAMENTO, derivado da contagem dos funcionários relacionados a ele.
- **Atributo complexo:** atributo composto e multivalorado, com subatributos aninhados em diferentes níveis. Ex.: um conjunto de endereços e telefones, no qual um endereço possui logradouro, número, rua, número do apartamento, cidade, estado e CEP.
- **Atributo-chave:** atributo cujos valores identificam exclusivamente cada entidade de um tipo de entidade (ex.: CPF é uma chave típica de PESSOA).
- **Domínio:** conjunto de valores possíveis que um atributo simples pode assumir.

**3.4 O que é um tipo de entidade? O que é um conjunto de entidades? Explique as diferenças entre uma entidade, um tipo de entidade e um conjunto de entidades.**

**Tipo de entidade:** define um conjunto de entidades que possuem os mesmos atributos. É descrito por um nome e seus atributos. No modelo ER, não corresponde necessariamente a uma tabela, pois as tabelas pertencem ao modelo relacional.

**Conjunto de entidades:** coleção de todas as entidades de um determinado tipo de entidade em um dado momento, ou seja, todas as instâncias existentes daquele tipo.

- A diferença entre entidade, tipo de entidade e conjunto de entidades é a seguinte: uma entidade é algo que existe no mundo real com existência independente, podendo ser uma pessoa, um carro, uma casa etc. Já o tipo de entidade define as características comuns dessas entidades (atributos), enquanto o conjunto de entidades reúne todas as entidades existentes daquele tipo.
    
    - Uma entidade é uma instância de um tipo de entidade e faz parte do conjunto de entidades correspondente.
        

**3.5 Explique a diferença entre um atributo e um conjunto de valores.**

- **Atributo:** propriedade específica que descreve uma entidade.
- **Conjunto de valores (domínio):** conjunto de todos os valores possíveis para um determinado atributo simples.

**3.6 O que é um tipo de relacionamento? Explique as diferenças entre uma instância de relacionamento, um tipo de relacionamento e um conjunto de relacionamentos.**

- **Instância de relacionamento:** associação específica entre entidades individuais.
- **Tipo de relacionamento:** descrição do relacionamento, incluindo os tipos de entidades participantes, seus papéis e as restrições aplicáveis.
- **Conjunto de relacionamentos:** coleção de todas as instâncias existentes daquele tipo de relacionamento em determinado momento, sendo análogo ao conjunto de entidades, mas aplicado aos relacionamentos.

**3.7 O que é um papel de participação? Quando é necessário usar nomes de papel na descrição dos tipos de relacionamento?**

- **Papel de participação:** papel que uma entidade desempenha em uma instância de relacionamento. É necessário usar nomes de papel quando o mesmo tipo de entidade participa mais de uma vez, em papéis diferentes, no mesmo tipo de relacionamento (relacionamentos recursivos ou autorrelacionados, ex.: SUPERVISIONA). Nesses casos, o nome do tipo de entidade, sozinho, não basta para diferenciar os papéis.
    

**3.8 Descreva as duas alternativas para especificar restrições estruturais sobre tipos de relacionamento. Quais são as vantagens e desvantagens de cada uma?**

- **Razão de cardinalidade (1:1, 1, N:1, M) + participação (total/parcial):** abordagem simples e intuitiva, mas menos precisa para expressar os limites mínimo e máximo de participação.
- **Notação (min, max):** mais precisa, pois especifica os limites mínimo e máximo de participação de cada tipo de entidade. Porém, pode ser mais trabalhosa de especificar e, por si só, não é suficiente para expressar certas restrições de chave em relacionamentos de grau maior que dois.

**3.9 Sob que condições um atributo de um tipo de relacionamento binário pode ser migrado para se tornar um atributo de um dos tipos de entidade participantes?**

Isso é possível em relacionamentos 1:1 (o atributo pode ser migrado para qualquer um dos dois lados) e 1 (o atributo pode ser migrado para o tipo de entidade do lado N), pois, nesses casos, cada entidade do lado para o qual o atributo é migrado pode participar de, no máximo, uma instância do relacionamento. Assim, o valor do atributo pode ser determinado individualmente para essa entidade. Em relacionamentos M, isso não é possível, pois o valor do atributo pode depender da combinação das duas entidades.

**3.10 Quando pensamos nos relacionamentos como atributos, quais são os conjuntos de valores desses atributos? Que classe de modelos de dados é baseada nesse conceito?**

Os conjuntos de valores desses atributos dependem de como o relacionamento é representado. Um atributo pode assumir como valor uma entidade do outro lado do relacionamento ou, quando é multivalorado, um conjunto de entidades relacionadas.

Ex.: o atributo `Departamento` de FUNCIONARIO tem como domínio o conjunto de todas as entidades DEPARTAMENTO. Já o atributo multivalorado `Funcionarios` de DEPARTAMENTO tem como domínio o conjunto das partes (conjunto potência) das entidades FUNCIONARIO, pois pode assumir qualquer subconjunto dessas entidades. Essa ideia fundamenta os **modelos de dados funcionais**.

**3.11 O que queremos dizer com um tipo de relacionamento recursivo (autorrelação)? Dê alguns exemplos.**

É um tipo de relacionamento no qual o mesmo tipo de entidade participa mais de uma vez, desempenhando papéis diferentes. Nesses casos, os nomes dos papéis ajudam a distinguir as participações. Ex.: SUPERVISIONA relaciona FUNCIONARIO a FUNCIONARIO, distinguindo o supervisor do supervisionado.

**3.12 Quando o conceito de uma entidade fraca é usado na modelagem de dados? Defina os termos tipo de entidade proprietária, tipo de entidade fraca, tipo de relacionamento de identificação e chave parcial.**

- **Tipo de entidade fraca:** usado quando as entidades não podem ser identificadas exclusivamente por seus próprios atributos e dependem de outra entidade para sua identificação.
- **Tipo de entidade proprietária:** tipo de entidade do qual a entidade fraca depende para ser identificada, por meio de um relacionamento de identificação.
- **Tipo de relacionamento de identificação:** relacionamento que liga a entidade fraca à sua entidade proprietária.
- **Chave parcial:** atributo que identifica exclusivamente as entidades fracas relacionadas à mesma entidade proprietária.

**3.13 Um relacionamento de identificação de um tipo de entidade fraca pode ser de um grau maior que dois? Dê exemplos para ilustrar sua resposta.**

Sim, é possível. Uma entidade fraca pode depender de vários tipos de entidade proprietários simultaneamente, ligados por um único relacionamento de identificação de grau maior que dois. Ex.: ENTREVISTA (fraca), relacionada a CANDIDATO e EMPRESA. Se a chave parcial for Data_hora, a entrevista poderá ser identificada pela combinação do candidato, da empresa e da data e hora da entrevista.

**3.14 Discuta as convenções para exibir um esquema ER como um diagrama ER.**

- Retângulo: entidade forte ou regular.
    
- Retângulo duplo: entidade fraca.
    
- Losango: relacionamento.
    
- Losango duplo: relacionamento de identificação.
    
- Oval: atributo.
    
- Nome do atributo sublinhado dentro da oval: atributo-chave.
    
- Nome do atributo sublinhado com linha tracejada ou pontilhada: chave parcial de uma entidade fraca.
    
- Oval dupla: atributo multivalorado.
    
- Ovais conectadas a uma oval: atributo composto e seus subatributos.
    
- Oval tracejada: atributo derivado.
    
- Linha dupla entre E e R: participação total de E em R.
    
- `E₁ —1— R —N— E₂`: razão de cardinalidade 1 entre E₁ e E₂ no relacionamento R.
    
- `R — (min, max) — E`: restrição estrutural que indica os limites mínimo e máximo de participação de E em R.
    

**3.15 Discuta as convenções de nomeação usadas para os diagramas de esquema ER.**

- Nomes de tipos de entidade no singular.
- Nomes de tipos de entidade e de relacionamento em MAIÚSCULAS; nomes de atributos com apenas a inicial maiúscula; nomes de papéis em minúsculas.
- Substantivos da descrição dos requisitos tendem a se tornar nomes de tipos de entidade; verbos tendem a indicar nomes de tipos de relacionamento; substantivos adicionais que descrevem entidades tendem a se tornar nomes de atributos.
- Escolher nomes para os relacionamentos binários que tornem o diagrama legível da esquerda para a direita e de cima para baixo.

# Exercícios
**3.16 Indique as combinações de atributos que precisam ser exclusivas para cada entidade TURMA individual no banco de dados UNIVERSIDADE, mostrado na Figura 3.20, para impor cada uma das seguintes restrições do minimundo:**

a) Durante um período e ano letivo específicos, somente uma turma pode utilizar determinada sala de aula em um horário semanal específico.

```
- Periodo, Ano, Sala_de_aula, Horario_semanal
```

b) Durante um período e ano letivo específicos, um professor pode lecionar em apenas uma turma em um horário semanal específico.

```
- Periodo, Ano, Horario_semanal, Cod_professor
```

c) Durante um período e ano letivo específicos, os números das turmas oferecidas para uma mesma disciplina devem ser diferentes. Você consegue pensar em outras restrições semelhantes?

```
- Numero_turma, Periodo, Ano, Cod_disciplina
```

Outra restrição possível é que um aluno não possa estar matriculado em duas turmas com o mesmo horário semanal no mesmo período e ano. Além disso, um professor não pode lecionar em duas turmas no mesmo horário e na mesma sala. Essa última restrição é redundante em relação à alternativa (b), caso cada turma tenha um professor fixo.

**3.17 Atributos compostos e multivalorados podem ser aninhados em qualquer número de níveis. Suponha que queiramos projetar um atributo para o tipo de entidade ALUNO a fim de registrar sua formação acadêmica anterior. Esse atributo terá uma entrada para cada faculdade frequentada anteriormente. Cada entrada será composta pelo nome da faculdade, pelas datas de início e término, por entradas de títulos (títulos concedidos nessa faculdade, se houver) e por entradas de histórico (disciplinas concluídas nessa faculdade, se houver). Cada entrada de título contém o nome do título, o mês e o ano em que foi concedido. Cada entrada de histórico contém o nome da disciplina, o período, o ano e a nota. Crie um atributo para armazenar essas informações. Utilize as convenções da Figura 3.5.**

```
Formacao_anterior(
    Nome_faculdade,
    Data_inicio,
    Data_termino,
    {Titulos(Nome_titulo, Mes, Ano)},
    {Historico(Nome_disciplina, Periodo, Ano, Nota)}
)
```

**3.18 Mostre um projeto alternativo para o atributo descrito no Exercício 3.17 que utilize apenas tipos de entidade (incluindo tipos de entidade fraca, se necessário) e tipos de relacionamento.**

![[Diagrama_Formacao.svg]]

**3.19 Considere o diagrama ER da Figura 3.21, que apresenta um esquema simplificado para um sistema de reservas aéreas. Extraia do diagrama ER os requisitos e as restrições que deram origem a esse esquema. Seja o mais preciso possível na especificação dos requisitos e das restrições.**

- Cada AEROPORTO possui os atributos `Codigo_aeroporto` (chave), `Nome`, `Cidade` e `Estado`. Um aeroporto pode ser o ponto de partida ou de chegada de vários trechos, por meio dos relacionamentos `INICIA` e `FINALIZA`, respectivamente, ambos com cardinalidade 1:N.
    
- Cada TRECHO possui o atributo `Numero_trecho`, indicado como chave derivada (oval tracejada). Um trecho pode ser percorrido por vários voos, por meio do relacionamento `PERCORRE`, com cardinalidade N:1 entre TRECHO e VOO. Cada ocorrência específica de um trecho em determinada data é registrada em `TRECHO_SOBREVOADO`, por meio do relacionamento `OCORRE`.
    
- Cada VOO possui os atributos `Numero` (chave), `Companhia_aerea` e `Dias_da_semana`. Um voo pode ter várias tarifas, por meio do relacionamento `TARIFADO`, que possui os atributos `Restricoes` e `Quantidade`.
    
- Cada AERONAVE possui o atributo `Cod_aeronave` (chave), pertence a um MODELO_AERONAVE, por meio do relacionamento `ATRIBUIDO`, e pode ser designada a ocorrências de trechos sobrevoados.
    
- Os passageiros podem reservar assentos, identificados pelo atributo `Numero_assento` (chave parcial), em ocorrências específicas de trechos sobrevoados. A reserva registra os atributos `Nome_cliente` e `Telefone_cliente`.
    

**3.20 Nos Capítulos 1 e 2, discutimos o ambiente e os usuários de bancos de dados. Podemos considerar diversos tipos de entidade para descrever esse ambiente, como SGBD, banco de dados armazenado, DBA e catálogo ou dicionário de dados. Tente especificar todos os tipos de entidade que possam descrever completamente um sistema de banco de dados e seu ambiente. Em seguida, especifique os tipos de relacionamento entre eles e desenhe um diagrama ER que represente esse ambiente geral de banco de dados.**

- Tipos de entidade sugeridos: SGBD, BANCO_DE_DADOS (banco de dados armazenado), DBA, CATALOGO (dicionário de dados), USUARIO_FINAL (com os subtipos casual, paramétrico, sofisticado e isolado), PROGRAMADOR_APLICACAO, PROGRAMA_APLICACAO ou TRANSACAO_PROGRAMADA, FERRAMENTA_CASE e HARDWARE.
    
- Relacionamentos sugeridos:
    
    - SGBD GERENCIA BANCO_DE_DADOS.
        
    - SGBD MANTÉM CATALOGO.
        
    - DBA ADMINISTRA SGBD.
        
    - USUARIO_FINAL ACESSA BANCO_DE_DADOS por meio do SGBD.
        
    - PROGRAMADOR_APLICACAO DESENVOLVE PROGRAMA_APLICACAO.
        
    - PROGRAMA_APLICACAO EXECUTA_SOBRE BANCO_DE_DADOS.
        
    

**3.21 Projete um esquema ER para registrar informações sobre as votações realizadas na Câmara dos Deputados durante a atual legislatura de dois anos, conforme definido no enunciado. O banco de dados deve registrar cada estado do Brasil, por exemplo, São Paulo e Rio de Janeiro, e sua respectiva região, cujo domínio é `{Nordeste, Centro-Oeste, Sudeste, Sul, Norte}`.**

**Cada DEPUTADO é descrito por seu nome, pelo estado que representa, pela `Data_inicio` (data em que foi eleito pela primeira vez) e pelo partido político ao qual pertence, cujo domínio é `{Oposição, Aliados, Independente, Outro}`.**

**O banco de dados também registra cada PROJETO_LEI (isto é, cada projeto de lei proposto), incluindo `Nome_projeto`, `Data_votacao`, `Passou_ou_falhou` (cujo domínio é `{Sim, Não}`) e `Proponente` (o deputado que propôs o projeto).**

**Além disso, o banco de dados registra como cada deputado votou em cada projeto de lei. O domínio do atributo `Voto` é `{Sim, Não, Abstenção, Ausente}`.**

**Desenhe um diagrama de esquema ER para essa aplicação. Indique claramente quaisquer suposições que fizer.**

![[Diagrama_Camera_Deputados.svg]]


**3.22 Um banco de dados está sendo construído para registrar os times e os jogos de uma liga esportiva. Cada time possui vários jogadores, mas nem todos participam de todos os jogos. Deseja-se registrar quais jogadores participam de cada jogo por time, as posições em que atuaram e o resultado da partida. Crie um diagrama de esquema ER para essa aplicação, indicando quaisquer suposições que fizer. Escolha seu esporte favorito, como futebol, basquete ou voleibol.**
![[Diagrama_Time.svg]]
![[Diagrama_Time.svg]]

**3.23 Considere o diagrama ER da Figura 3.22, que representa parte de um banco de dados BANCO. Cada banco pode ter várias agências, e cada agência pode ter várias contas e empréstimos.**

**a. Liste os tipos de entidade forte (não fraca) no diagrama ER.**

BANCO, CONTA, EMPRESTIMO, CLIENTE.

**b. Existe algum tipo de entidade fraca? Se houver, informe seu nome, sua chave parcial e seu relacionamento de identificação.**

Sim. A entidade fraca é AGENCIA, cuja chave parcial é `Numero_agencia` e cujo relacionamento de identificação é `POSSUI`.

**c. Quais restrições são especificadas pela chave parcial e pelo relacionamento de identificação do tipo de entidade fraca nesse diagrama?**

Um banco pode possuir várias agências. O número da agência identifica uma agência dentro de um banco, mas não necessariamente identifica uma agência de forma exclusiva em todo o sistema.

**d. Liste os nomes de todos os tipos de relacionamento e especifique a restrição `(min, max)` para cada participação de um tipo de entidade em um tipo de relacionamento. Justifique suas escolhas.**

- BANCO — POSSUI — AGENCIA: BANCO `(0, N)`; AGENCIA `(1, 1)`.
    
- AGENCIA — REGISTRA — CONTA: AGENCIA `(0, N)`; CONTA `(1, 1)`.
    
- CONTA — TEM — CLIENTE: CONTA `(1, N)`; CLIENTE `(0, N)`.
    
- AGENCIA — EMPRESTA — EMPRESTIMO: AGENCIA `(0, N)`; EMPRESTIMO `(1, 1)`.
    
- EMPRESTIMO — REALIZA — CLIENTE: EMPRESTIMO `(1, N)`; CLIENTE `(0, N)`.
    

Observação: as cardinalidades acima pressupõem que cada conta e cada empréstimo estejam associados a uma única agência. As restrições mínimas podem variar conforme as regras específicas do sistema.

**e. Liste resumidamente os requisitos do usuário que levaram a esse projeto de esquema ER.**

Os bancos possuem agências, que administram contas e empréstimos. Os clientes podem possuir várias contas e contratar vários empréstimos, e cada conta ou empréstimo pode estar associado a um ou mais clientes.

**f. Suponha que cada cliente deva ter pelo menos uma conta, mas esteja limitado a, no máximo, dois empréstimos simultâneos. Além disso, uma agência não pode ter mais de 1.000 empréstimos. Como essas condições são indicadas nas restrições `(min, max)`?**

- A participação de CLIENTE em `TEM` passa a ser `(1, N)`, pois cada cliente deve possuir pelo menos uma conta.
    
- A participação de CLIENTE em `REALIZA` passa a ser `(0, 2)`, pois cada cliente pode ter, no máximo, dois empréstimos simultâneos.
    
- A participação de AGENCIA em `EMPRESTA` passa a ser `(0, 1000)`, pois cada agência pode ter, no máximo, 1.000 empréstimos.
    

**3.24 Considere o diagrama ER da Figura 3.23. Suponha que um funcionário possa trabalhar em até dois departamentos ou não estar atribuído a departamento algum. Suponha também que cada departamento deva ter pelo menos um número de telefone e possa ter até três. Forneça as restrições `(min, max)` para esse diagrama. Indique claramente quaisquer suposições adicionais que fizer. Em quais condições o relacionamento `TEM_TELEFONE` seria redundante nesse exemplo?**

- FUNCIONARIO em `TRABALHA_EM`: `(0, 2)`.
    
- DEPARTAMENTO em `TRABALHA_EM`: `(0, N)`.
    
- DEPARTAMENTO em `POSSUI`: `(1, 3)`.
    
- TELEFONE em `POSSUI`: `(1, 1)`.
    

As restrições de participação de FUNCIONARIO em `TEM_TELEFONE` e de TELEFONE em `TEM_DEPARTAMENTO` dependem de suposições adicionais sobre a existência de telefones pessoais dos funcionários e sobre o compartilhamento de telefones entre departamentos.

O relacionamento TEM_TELEFONE seria redundante se todos os telefones dos funcionários pudessem ser deduzidos a partir dos telefones dos departamentos aos quais eles estão associados. Isso significa que não haveria necessidade de registrar um telefone individual distinto daquele pertencente ao departamento.

**3.25 Considere o diagrama ER da Figura 3.24. Suponha que uma disciplina possa ou não utilizar um livro básico, mas que todo livro, por definição, seja utilizado em alguma disciplina. Uma disciplina não pode utilizar mais de cinco livros. Os professores lecionam de duas a quatro disciplinas. Forneça as restrições `(min, max)` para esse diagrama e indique claramente quaisquer suposições adicionais que fizer.Se acrescentarmos o relacionamento `ADOTA`, para indicar o(s) livro(s) básico(s) que um professor utiliza para determinada disciplina, ele deverá ser um relacionamento binário entre PROFESSOR e LIVRO ou um relacionamento ternário entre os três tipos de entidade? Quais restrições `(min, max)` você incluiria nesse relacionamento? Por quê?**

- DISCIPLINA em `USA`: `(0, 5)`.
    
- LIVRO em `USA`: `(1, N)`.
    
- PROFESSOR em `LECIONA`: `(2, 4)`.
    
- DISCIPLINA em `LECIONA`: `(1, N)`.
    

Sobre o relacionamento ADOTA: como o livro adotado por um professor pode variar conforme a disciplina que ele leciona, a representação mais precisa exige um relacionamento ternário entre PROFESSOR, DISCIPLINA e LIVRO. As restrições `(min, max)` dependem das regras do sistema. Uma possibilidade é permitir que cada combinação de professor e disciplina esteja associada a nenhum ou a vários livros, enquanto cada livro pode participar de vários relacionamentos `ADOTA`. Assim, a participação de LIVRO seria `(0, N)`, e as restrições de PROFESSOR e DISCIPLINA dependeriam de ser obrigatório ou não adotar livros para cada disciplina lecionada.

**3.26 Considere um tipo de entidade TURMA em um banco de dados UNIVERSIDADE, que descreve as ofertas de turmas das disciplinas. Os atributos de TURMA são `Numero_turma`, `Semestre`, `Ano`, `Numero_disciplina`, `Professor`, `Numero_sala` (número da sala em que a turma ocorre), `Predio` (prédio em que a turma ocorre), `Dias_da_semana` (cujo domínio contém as combinações possíveis de dias da semana em que a turma pode ser oferecida, como `{SQS, SQ, TQ}`, entre outras) e `Horas` (cujo domínio contém todos os períodos possíveis durante os quais as turmas são oferecidas, como `{9-9:50, 10-10:50, ..., 15:30-16:50, 17:30-18:20}`, entre outros).Suponha que `Numero_turma` seja exclusivo para cada disciplina em determinada combinação de semestre e ano. Ou seja, se uma disciplina for oferecida várias vezes durante um semestre específico, suas turmas serão numeradas com 1, 2, 3 e assim por diante. Existem várias chaves compostas para TURMA, e alguns atributos são componentes de mais de uma chave. Identifique três chaves compostas e mostre como elas podem ser representadas em um diagrama de esquema ER.**

1. `(Numero_turma, Semestre, Ano, Numero_disciplina)`
    
2. `(Semestre, Ano, Numero_sala, Predio, Horas, Dias_da_semana)`
    
3. `(Semestre, Ano, Horas, Dias_da_semana, Professor)`
    

No diagrama de esquema ER, cada chave composta pode ser representada sublinhando os atributos envolvidos, conforme a notação utilizada para chaves. Como o diagrama ER básico permite representar apenas uma chave primária dessa forma, as demais chaves candidatas devem ser identificadas separadamente, por meio de anotações ou de uma especificação complementar.

**3.27 As razões de cardinalidade normalmente orientam o projeto detalhado de um banco de dados. A razão de cardinalidade depende do significado, no mundo real, dos tipos de entidade envolvidos e é definida pela aplicação específica. Para os seguintes relacionamentos binários, sugira razões de cardinalidade com base no significado comum dos tipos de entidade. Indique claramente quaisquer suposições que fizer.**

|#|Entidade 1|Razão de cardinalidade|Entidade 2|
|---|---|---|---|
|1|ALUNO|1:1|CADASTRO_PESSOA_FISICA|
|2|ALUNO|N:M|PROFESSOR|
|3|SALA_AULA|1:N|PAREDE|
|4|PAIS|1:1|PRESIDENTE_ATUAL|
|5|DISCIPLINA|1:N|LIVRO_BASICO|
|6|ITEM (que pode ser encontrado em um pedido)|N:1|PEDIDO|
|7|ALUNO|N:M|AULA|
|8|AULA|N:1|PROFESSOR|
|9|PROFESSOR|N:1|SALA_PROFESSOR|
|10|ITEM_LEILOADO|N:1|COD_LEILAO|

**3.28 Considere o esquema ER para o banco de dados FILMES, mostrado na Figura 3.25. Suponha que o banco de dados FILMES já esteja preenchido. O termo ATOR é utilizado de forma genérica e inclui atrizes. Com base nas restrições apresentadas no esquema ER, classifique as afirmações a seguir como Verdadeiras, Falsas ou Talvez. Utilize a resposta Talvez para afirmações que não estejam explicitamente demonstradas como verdadeiras, mas que também não possam ser consideradas falsas com base no esquema apresentado. Justifique cada resposta.**

a) Não existem atores no banco de dados que não tenham participado de nenhum filme. — TALVEZ

b) Existem atores que atuaram em mais de dez filmes. — TALVEZ

c) Alguns atores foram protagonistas em vários filmes. — VERDADEIRO

d) Um filme pode ter, no máximo, dois atores protagonistas. — VERDADEIRO

e) Cada diretor também atuou como ator em algum filme. — FALSO

f) Nenhum produtor já atuou como ator. — TALVEZ

g) Um produtor não pode atuar como ator em outro filme. — TALVEZ

h) Existem filmes com mais de 12 atores. — TALVEZ

i) Alguns produtores também foram diretores. — TALVEZ

j) A maioria dos filmes tem um diretor e um produtor. — TALVEZ

k) Alguns filmes têm um diretor e vários produtores. — VERDADEIRO

l) Existem atores que foram protagonistas, dirigiram um filme e produziram algum filme. — TALVEZ

m) Nenhum filme tem um diretor que também tenha atuado nesse mesmo filme. — TALVEZ

**3.29 Dado o esquema ER para o banco de dados FILMES, apresentado na Figura 3.25, desenhe um diagrama de instância utilizando três filmes lançados recentemente. Represente instâncias de cada tipo de entidade envolvido — FILMES, ATORES, PRODUTORES e DIRETORES — e crie instâncias dos relacionamentos de acordo com o que ocorre na realidade nesses filmes.**

![[Diagrama_Instancia_Filmes.svg]]

**3.30 Ilustre o diagrama UML para o Exercício 3.16. Seu projeto UML deverá atender aos seguintes requisitos:**

**a. Um aluno deverá ser capaz de calcular sua média e adicionar ou remover disciplinas obrigatórias e optativas.**
**b. Cada departamento deverá ser capaz de adicionar ou remover disciplinas, bem como contratar ou demitir professores.**
**c. Cada professor deverá ser capaz de atribuir ou alterar a nota de um aluno em determinada disciplina.**
**Nota: algumas dessas funções podem envolver várias turmas.**
![[Diagrama_UML_3.16.svg]]

# Exercícios de Laboratório

**3.31. Considere o banco de dados UNIVERSIDADE, descrito no Exercício 3.16. Crie o esquema ER para esse banco de dados usando uma ferramenta de modelagem de dados, como ERwin ou Rational Rose.**
![[Diagrama_Universidade.svg]]

**3.32. Considere um banco de dados COMPRA_CATALOGO, no qual os funcionários recebem pedidos de peças dos clientes. Os requisitos de dados são resumidos da seguinte forma:**

- **A empresa que vende por catálogo tem funcionários, cada um identificado por um número de funcionário exclusivo, nome, sobrenome e CEP.**
    
- **Cada cliente da empresa é identificado por um número de cliente exclusivo, nome, sobrenome e CEP.**
    
- **Cada peça vendida pela empresa é identificada por um número de peça exclusivo, um nome, um preço e uma quantidade em estoque.**
    
- **Cada pedido feito por um cliente é recebido por um funcionário e recebe um número de pedido exclusivo. Cada pedido contém quantidades especificadas de uma ou mais peças. Cada pedido tem uma data de recebimento e uma data de entrega esperada. A data de entrega real também é registrada.**
    

**Crie um diagrama Entidade-Relacionamento para o banco de dados de compras por catálogo e construa o projeto usando uma ferramenta de modelagem de dados, como ERwin ou Rational Rose.**

![[Diagrama_Compra_Catalogo.svg]]

**3.33. Considere um banco de dados FILME, no qual são registrados dados sobre a indústria cinematográfica. Os requisitos de dados são resumidos a seguir:**

- **Cada filme é identificado pelo título e pelo ano de lançamento. Cada filme tem uma duração em minutos e uma companhia produtora, além de ser classificado em um ou mais gêneros (como terror, ação, drama etc.). Cada filme tem um ou mais diretores e um ou mais atores participando dele. Também possui um resumo da trama. Por fim, cada filme tem zero ou mais falas, cada uma delas dita por um ator específico que aparece no filme.**
    
- **Os atores são identificados pelo nome e pela data de nascimento e aparecem em um ou mais filmes. Cada ator tem um papel no filme.**
    
- **Os diretores também são identificados pelo nome e pela data de nascimento e dirigem um ou mais filmes. É possível que um diretor atue em um filme, incluindo aquele que ele ou ela também dirige.**
    
- **As empresas produtoras são identificadas pelo nome, e cada uma tem um endereço. Uma empresa produtora trabalha em um ou mais filmes.**
    

**Crie um diagrama Entidade-Relacionamento para o banco de dados FILME e construa o projeto usando uma ferramenta de modelagem de dados, como ERwin ou Rational Rose.**

![[Diagrama_Filme.svg]]

**3.34 Considere um banco de dados REVISAO_CONFERENCIA em que os pesquisadores submetem seus artigos de pesquisa para avaliação. As análises dos revisores são registradas para uso no processo de seleção dos artigos. O sistema de banco de dados atende principalmente aos revisores, que registram respostas a perguntas de avaliação para cada artigo que revisam e fazem recomendações sobre a aceitação ou rejeição do artigo. Os requisitos de dados são resumidos da seguinte forma:**

- **Autores de artigos são identificados exclusivamente pelo endereço de e-mail. Os nomes e sobrenomes também são registrados.**
    
- **Cada artigo recebe um identificador exclusivo pelo sistema e é descrito por um título, um resumo e o nome do arquivo eletrônico que contém o artigo.**
    
- **Um artigo pode ter vários autores, mas um deles é designado como autor de contato.**
    
- **Os revisores dos artigos são identificados exclusivamente pelo endereço de e-mail. O nome, o sobrenome, o número de telefone, a afiliação e os tópicos de interesse de cada revisor também são registrados.**
    
- **Cada artigo é atribuído a dois a quatro revisores. Cada revisor avalia os artigos que lhe são atribuídos em uma escala de 1 a 10, em quatro categorias: mérito técnico, legibilidade, originalidade e relevância para a conferência. Por fim, cada revisor oferece uma recomendação geral sobre cada artigo.**
    
- **Cada revisão contém dois tipos de comentários escritos: um destinado exclusivamente ao comitê de revisão e outro destinado a fornecer retorno aos autores.**
    

**Crie um diagrama Entidade-Relacionamento para o banco de dados REVISAO_CONFERENCIA e construa o projeto usando uma ferramenta de modelagem de dados, como ERwin ou Rational Rose.**

![[Diagrama_Revisao_Conferencia.svg]]

**3.35 Considere o diagrama ER do banco de dados COMPANHIA_AEREA, mostrado na Figura 3.21. Construa esse projeto usando uma ferramenta de modelagem de dados, como ERwin ou Rational Rose.**

![[Diagrama_Companhia_Aerea.svg]]