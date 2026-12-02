# Perguntas de revisão

**4.1 O que é uma subclasse? Quando uma subclasse é necessária na modelagem de dados?**

- Uma **subclasse** é um subconjunto de entidades de uma classe mais geral, chamada **superclasse**. Ela herda os atributos e os relacionamentos da superclasse e pode possuir atributos e relacionamentos específicos.
- Uma subclasse é necessária quando apenas parte das entidades de uma superclasse possui características, atributos, relacionamentos ou restrições particulares que precisam ser representados no modelo. Ex.: FUNCIONARIO pode ter as subclasses ENGENHEIRO e SECRETARIO, cada uma com atributos próprios.

**4.2 Defina os seguintes termos: superclasse de uma subclasse, relacionamento de superclasse/subclasse, relacionamento E_UM, especialização, generalização, categoria, atributos específicos (locais) e relacionamentos específicos.**

- **Superclasse:** é o tipo de entidade mais geral do qual uma ou mais subclasses derivam. As entidades da subclasse também são entidades da superclasse.
- **Relacionamento de superclasse/subclasse:** é o relacionamento que conecta uma superclasse às suas subclasses. Por meio dele, cada entidade da subclasse também pertence à superclasse. Também é chamado de relacionamento ISA ou É_UM.
- **Relacionamento E_UM (ISA):** expressa que uma entidade de uma subclasse é, também, uma entidade da superclasse. Ex.: todo ENGENHEIRO é um FUNCIONARIO.
- **Especialização:** processo de definir subclasses a partir de um tipo de entidade mais geral, identificando grupos com características específicas.
- **Generalização:** processo inverso da especialização: identificam-se características comuns entre vários tipos de entidade e elas são reunidas em uma superclasse mais geral, da qual os tipos originais passam a ser subclasses.
- **Categoria:** é uma subclasse cujas entidades pertencem à união de dois ou mais tipos de entidade possivelmente distintos. Ex.: PROPRIETARIO pode ser uma PESSOA, uma EMPRESA ou um BANCO.
- **Atributos específicos (locais):** são atributos que se aplicam somente às entidades de uma subclasse, e não a todas as entidades da superclasse. Ex.: CREA pode ser específico de ENGENHEIRO.
- **Relacionamentos específicos:** são relacionamentos dos quais participam somente entidades de determinada subclasse, e não necessariamente todas as entidades da superclasse. Ex.: ENGENHEIRO pode participar do relacionamento RESPONSAVEL_TECNICO, enquanto os demais FUNCIONARIOS não participam.

**4.3 Discuta o mecanismo de herança de atributo/relacionamento. De que forma ele é útil?**

- A **herança** permite que uma subclasse receba automaticamente todos os atributos e relacionamentos associados à sua superclasse. Assim, não é necessário repetir na subclasse as características que ela já herda.
- A subclasse também pode possuir atributos e relacionamentos próprios, chamados de específicos ou locais.
- Esse mecanismo evita duplicação no esquema e permite representar, de forma organizada, características comuns a todas as entidades da superclasse e características que pertencem somente a determinadas subclasses. Quando uma subclasse possui mais de uma superclasse, ela herda características de todas elas.

**4.4 Discuta as subclasses definidas pelo usuário e definidas por predicado, e identifique as diferenças entre as duas.**

- **Definida por predicado (condição):** a participação de uma entidade na subclasse é determinada por uma condição lógica aplicada aos atributos da superclasse. Essa condição pode ser avaliada automaticamente. Ex.: `Tipo_emprego = 'Secretario'` determina que a entidade pertence à subclasse SECRETARIO.
- **Definida pelo usuário:** não existe uma condição lógica que determine automaticamente a participação. O usuário decide individualmente quais entidades da superclasse serão incluídas na subclasse, por meio de uma operação de inclusão.
- **Diferença principal:** na subclasse definida por predicado, a associação é determinada por uma condição verificável; na definida pelo usuário, a associação é indicada explicitamente pelo usuário.

**4.5 Discuta as especializações definidas pelo usuário e definidas por atributo, e identifique as diferenças entre as duas.**

- **Definida por atributo:** todas as subclasses da especialização utilizam o mesmo atributo da superclasse como critério de classificação. Cada valor desse atributo determina a qual subclasse a entidade pertence. Ex.: o atributo `Tipo_emprego` pode determinar as subclasses SECRETARIO, TECNICO e ENGENHEIRO.
- **Definida pelo usuário:** não existe um atributo comum que determine automaticamente a participação nas subclasses. O usuário decide individualmente a quais subclasses cada entidade pertence.
- **Diferença principal:** na especialização definida por atributo, a classificação é feita com base nos valores de um atributo da superclasse; na definida pelo usuário, a classificação é informada explicitamente.
- Quando o atributo de definição possui um único valor por entidade e cada valor corresponde a uma única subclasse, a especialização definida por atributo implica disjunção entre essas subclasses.

**4.6 Discuta os dois tipos principais de restrições sobre especializações e generalizações.**

- **Restrição de disjunção:** determina se as subclasses de uma especialização podem ou não compartilhar entidades:
    - **Disjuntas (`d`):** uma entidade pode pertencer a, no máximo, uma das subclasses da especialização. Ex.: um funcionário pode ser HORISTA ou ASSALARIADO, mas não os dois ao mesmo tempo.
    - **Sobrepostas (`o`):** uma mesma entidade pode pertencer a mais de uma subclasse da especialização. Ex.: um funcionário pode ser MECANICO e GERENTE ao mesmo tempo. No EER, a sobreposição é a condição padrão quando não se estabelece a disjunção.
- **Restrição de totalidade (completude):** determina se todas as entidades da superclasse precisam pertencer a alguma subclasse:
    - **Total:** toda entidade da superclasse deve pertencer a pelo menos uma das subclasses. É representada por uma linha dupla entre a superclasse e o círculo da especialização.
    - **Parcial:** uma entidade da superclasse pode não pertencer a nenhuma das subclasses. É representada por uma linha simples.
- As duas restrições são independentes. Portanto, uma especialização pode ser: **disjunta e total; disjunta e parcial; sobreposta e total; ou sobreposta e parcial**.

**4.7 Qual é a diferença entre uma hierarquia de especialização e um reticulado de especialização?**

- **Hierarquia de especialização:** cada subclasse participa como subclasse em, no máximo, um relacionamento de superclasse/subclasse. Portanto, cada subclasse possui apenas uma superclasse direta, formando uma estrutura semelhante a uma árvore.
- **Reticulado de especialização:** uma subclasse pode participar como subclasse em mais de um relacionamento de superclasse/subclasse. Assim, ela pode possuir mais de uma superclasse direta, caracterizando herança múltipla. Ex.: ENGENHEIRO_GERENTE pode ser subclasse de ENGENHEIRO e de GERENTE.

**4.8 Qual é a diferença entre especialização e generalização? Por que não exibimos essa diferença nos diagramas de esquema?**

- **Especialização:** define um conjunto de subclasses a partir de uma superclasse, identificando grupos mais específicos de entidades.
- **Generalização:** define uma superclasse a partir de vários tipos de entidade que possuem características comuns. É o processo inverso da especialização.
- Não exibimos essa diferença nos diagramas porque o resultado estrutural pode ser o mesmo nos dois processos. A diferença está na direção do raciocínio usado pelo projetista: partir de uma classe geral para criar subclasses (especialização) ou partir de classes específicas para construir uma classe geral (generalização). Essa diferença descreve o processo de projeto, não uma propriedade estrutural do esquema final.

**4.9 Como uma categoria difere de uma subclasse compartilhada regular? Para que uma categoria é usada? Ilustre sua resposta com exemplos.**

- **Subclasse compartilhada:** é uma subclasse que possui duas ou mais superclasses simultaneamente. Para pertencer à subclasse, uma entidade precisa pertencer a todas essas superclasses. Portanto, ela representa uma interseção. Ex.: GERENTE_ENGENHEIRO pode ser uma subclasse de GERENTE e de ENGENHEIRO; a entidade precisa ser as duas coisas.
- **Categoria:** é uma subclasse cujas entidades são provenientes da união de duas ou mais superclasses de tipos possivelmente distintos. A entidade precisa pertencer a pelo menos uma dessas superclasses, não necessariamente a todas. Ex.: PROPRIETARIO pode ser uma PESSOA, uma EMPRESA ou um BANCO.
- **Diferença principal:** a subclasse compartilhada representa a **interseção** das superclasses; a categoria representa um subconjunto da **união** das superclasses. A categoria é útil quando entidades de tipos diferentes podem desempenhar o mesmo papel em um relacionamento, como serem proprietárias de um VEICULO.

**4.10 Para cada um dos seguintes termos da UML (ver seções 3.8 e 4.6), discuta o termo correspondente no modelo EER, se houver: objeto, classe, associação, agregação, generalização, multiplicidade, atributos, discriminador, ligação, atributo de ligação, associação reflexiva e associação qualificada.**

|Termo UML|Correspondente no EER|
|---|---|
|Objeto|Entidade (instância de um tipo de entidade).|
|Classe|Tipo de entidade, superclasse, subclasse ou categoria.|
|Associação|Tipo de relacionamento.|
|Agregação|É representada no EER por um relacionamento comum; o EER não possui uma notação estrutural separada para distingui-la de uma associação.|
|Generalização|Especialização/generalização, representada pelo relacionamento entre superclasse e subclasses.|
|Multiplicidade|Restrições estruturais de cardinalidade e participação, que podem ser expressas pela notação `(min,max)`. Na UML, os valores são posicionados nas extremidades opostas às usadas na notação EER apresentada no livro.|
|Atributos|Atributos de tipos de entidade ou de relacionamento.|
|Discriminador|Pode corresponder ao atributo que define uma especialização por atributo. Na associação qualificada da UML, também pode corresponder à chave parcial de uma entidade fraca, usada para distinguir seus objetos em relação a uma mesma entidade proprietária.|
|Ligação (link)|Instância de relacionamento entre objetos.|
|Atributo de ligação|Atributo de relacionamento.|
|Associação reflexiva|Relacionamento recursivo ou autorrelacionado, no qual o mesmo tipo de entidade participa mais de uma vez, em papéis diferentes.|
|Associação qualificada|Construção UML que pode representar o relacionamento identificador e a chave parcial de uma entidade fraca. O discriminador é colocado em uma pequena caixa associada à classe proprietária. Também pode ser usada em outras situações.|

**4.11 Discuta as principais diferenças entre a notação para diagramas de esquema EER e diagramas de classe UML comparando como os conceitos comuns são representados em cada um.**

- **Classes:** uma classe UML é normalmente apresentada em uma caixa com três compartimentos: nome, atributos e operações. Os diagramas EER representam tipos de entidade e atributos, mas não representam operações.
- **Especialização/generalização:** na UML, uma linha com triângulo vazado aponta para a superclasse. No EER, usa-se um círculo de especialização com a indicação `d` (disjunção) ou `o` (sobreposição), conectado à superclasse e às subclasses. A distinção entre triângulo vazado e preenchido não representa, por si só, disjunção e sobreposição na notação UML descrita aqui.
- **Multiplicidades:** na UML, as multiplicidades são posicionadas nas extremidades opostas às posições usadas para a notação `(min,max)` do EER. Por isso, é necessário observar a extremidade à qual cada valor se refere.
- **Nomes de papel:** na UML, os nomes dos papéis também são posicionados nas extremidades opostas às usadas na notação EER apresentada no livro.
- **Associação e agregação:** a UML distingue visualmente associação e agregação. A agregação é indicada por um losango na extremidade correspondente ao objeto inteiro. No EER, ambas são representadas como relacionamentos, sem uma notação estrutural separada para agregação.
- **Entidades fracas:** podem ser representadas na UML por uma associação qualificada (ou agregação qualificada), que mostra o relacionamento identificador e a chave parcial da entidade fraca por meio de um discriminador associado à classe proprietária.

**4.12 Liste os diversos conceitos de abstração de dados e os conceitos de modelagem correspondentes no modelo EER.**

- **Classificação e instanciação:**
    - **Classificação:** processo de agrupar objetos ou entidades semelhantes em classes ou tipos de entidade. No EER, isso corresponde à definição de tipos de entidade, subclasses, categorias e tipos de relacionamento, reunindo objetos que compartilham atributos, relacionamentos e restrições.
    - **Instanciação:** processo inverso da classificação, relacionado à criação ou à identificação de objetos específicos pertencentes a uma classe. Uma instância de objeto está relacionada à sua classe por uma relação **É_UMA_INSTÂNCIA_DE** (_IS-AN-INSTANCE-OF_) ou **É_UM_MEMBRO_DE** (_IS-A-MEMBER-OF_). Os diagramas EER representam principalmente os tipos e não exibem suas instâncias individuais.
- **Identificação:** processo pelo qual classes e objetos recebem identificadores que permitem distingui-los. No EER, os elementos do esquema são identificados por nomes únicos; as entidades de tipos regulares são identificadas por atributos-chave; as entidades fracas são identificadas pela combinação de sua chave parcial com a entidade proprietária; e as instâncias de relacionamento são identificadas pelas entidades participantes, conforme as restrições do relacionamento.
- **Especialização e generalização:**
    - **Especialização:** processo de dividir uma classe de objetos em subclasses mais específicas, realizando um **refinamento conceitual**.
    - **Generalização:** processo inverso, no qual várias classes específicas são reunidas em uma classe mais geral, realizando uma **síntese conceitual**.
    - No EER, ambos os processos são representados por relacionamentos entre superclasses e subclasses.
- **Agregação e associação:**
    - **Agregação:** abstração usada para construir objetos compostos a partir de objetos componentes. Há três situações relacionadas ao EER:
        1. Agregar valores de atributos para formar um objeto ou atributo composto. Ex.: reunir rua, número, cidade e CEP para representar um ENDERECO.
        2. Representar um relacionamento de agregação entre um objeto inteiro e seus componentes por meio de um relacionamento comum.
        3. Tratar objetos ligados por uma instância específica de relacionamento como um **objeto agregado de nível superior**, que pode participar de outros relacionamentos. Esse terceiro caso não é representado diretamente pelo EER. A relação entre os objetos componentes e o objeto agregado pode ser descrita como **É_UMA_PARTE_DE** (_IS-A-PART-OF_); a relação inversa é **É_UM_COMPONENTE_DE** (_IS-A-COMPONENT-OF_). A UML oferece representação para os três casos.
    - **Associação:** abstração usada para relacionar objetos de classes independentes. No EER, é representada por tipos de relacionamento; na UML, por associações. Essa relação pode ser chamada de **É_ASSOCIADO_A** (_IS-ASSOCIATED-WITH_).
    - **Diferença importante:** na associação, os objetos relacionados podem continuar existindo independentemente da instância da associação. Na agregação, considera-se uma relação entre um objeto inteiro e seus componentes; no exemplo de agregação apresentado no capítulo, a exclusão do objeto agregado implica a exclusão de seus componentes.

**4.13 Que recurso de agregação está faltando do modelo EER? Como o modelo pode ser melhorado para dar suporte a esse recurso?**

Falta a possibilidade de tratar uma **instância de relacionamento** como parte de um objeto agregado de nível superior, que possa, por sua vez, participar de outros relacionamentos. Isso corresponde à representação direta de **relacionamentos entre relacionamentos** ou de objetos compostos (também chamados de objetos moleculares). O modelo poderia ser ampliado para permitir essa agregação diretamente ou para permitir que relacionamentos participassem de outros relacionamentos. No modelo ER/EER apresentado, uma alternativa é criar um tipo de entidade adicional para representar a situação; no exemplo do capítulo, utiliza-se uma entidade fraca para representar a entrevista e relacioná-la à oferta de emprego.

**4.14 Quais são as principais semelhanças e diferenças entre as técnicas conceituais de modelagem de banco de dados e as técnicas de representação do conhecimento?**

- Ambas utilizam **abstração** para identificar propriedades comuns e aspectos importantes dos objetos do minimundo, deixando de lado diferenças insignificantes.
- Ambas oferecem conceitos, relacionamentos, restrições, operações e linguagens para representar dados ou conhecimento.
- A **representação do conhecimento (RC)** geralmente possui um escopo mais amplo: pode incluir regras de inferência e dedução, conhecimento incompleto ou padrão e conhecimento temporal e espacial.
- Sistemas de RC podem incluir **mecanismos de raciocínio** capazes de deduzir fatos adicionais a partir dos fatos armazenados. Assim, podem responder a consultas que exigem inferências, enquanto muitos SGBDs tradicionais se concentram em consultas diretas. Há, contudo, extensões de banco de dados que também incorporam mecanismos de inferência.
- Modelos de RC frequentemente misturam a representação dos esquemas com a das próprias instâncias, permitindo maior flexibilidade para representar exceções. Essa flexibilidade pode provocar ineficiências de implementação, especialmente quando é necessário armazenar grandes volumes de dados estruturados.

**4.15 Discuta as semelhanças e diferenças entre uma ontologia e um esquema de banco de dados.**

Tanto uma ontologia quanto um esquema de banco de dados descrevem conceitos, propriedades e relacionamentos de um domínio. Entretanto, o **esquema de banco de dados** geralmente se limita a uma parte específica do minimundo necessária para armazenar e gerenciar os dados de determinada aplicação. Já uma **ontologia** é uma especificação de uma conceitualização e costuma ter escopo mais geral: procura descrever os conceitos e relacionamentos de um domínio de interesse de maneira tão abrangente quanto possível, podendo incluir regras, conhecimento e exceções.

# Exercícios 

**4.16. Projete um esquema EER para uma aplicação de banco de dados de seu interesse. Especifique todas as restrições que devem ser mantidas no banco de dados. Certifique-se de que o esquema tenha pelo menos cinco tipos de entidade, quatro tipos de relacionamento, um tipo de entidade fraca, um relacionamento de superclasse/subclasse, uma categoria e um tipo de relacionamento n-ário (`n > 2`).**


![[Diagrama_Sistema_Gerenciamento_Oficina_Automotiva.svg]]

---

**4.17. Considere o esquema `BANCO` da Figura 3.22 e suponha que seja necessário registrar diferentes tipos de contas (`CONTA_POUPANCA`, `CONTA_CORRENTE` etc.) e empréstimos (`EMPRESTIMO_CARRO`, `EMPRESTIMO_HABITACAO` etc.). Suponha que também se deseje registrar cada uma das transações de conta (depósitos, saques, cheques etc.) e os pagamentos de empréstimos. Ambos incluem valor, data e hora.**

**Modifique o esquema `BANCO` utilizando os conceitos de especialização e generalização dos modelos ER e EER. Indique quaisquer suposições que fizer sobre os requisitos adicionais.**

É necessário especializar `CONTA`, criando subclasses como `CONTA_POUPANCA` e `CONTA_CORRENTE`, e especializar `EMPRESTIMO`, criando subclasses como `EMPRESTIMO_CARRO` e `EMPRESTIMO_HABITACAO`. Ambas as especializações devem ser disjuntas, pois cada conta ou empréstimo pertence a um único tipo, e totais, pois toda conta ou empréstimo deve ter um tipo definido.

Para registrar cada transação de uma conta, deve-se criar uma entidade fraca `TRANSACAO`, com os atributos `Valor`, `Data` e `Hora`, relacionada a `CONTA` por um relacionamento 1:N (uma conta pode possuir várias transações). Para diferenciar depósitos, saques e cheques, pode-se especializar `TRANSACAO` nas subclasses `DEPOSITO`, `SAQUE` e `CHEQUE`.

Para registrar os pagamentos dos empréstimos, deve-se criar uma entidade fraca `PAGAMENTO`, com os atributos `Valor`, `Data` e `Hora`, relacionada a `EMPRESTIMO` por um relacionamento 1:N (um empréstimo pode possuir vários pagamentos).

---

**4.18. A narrativa a seguir descreve uma versão simplificada da organização das instalações olímpicas planejadas para os Jogos Olímpicos de Verão. Desenhe um diagrama EER que mostre os tipos de entidade, os atributos, os relacionamentos e as especializações dessa aplicação. Indique quaisquer suposições que fizer.**

**As instalações olímpicas são divididas em complexos esportivos, classificados em complexos de um único esporte e complexos poliesportivos. Os complexos poliesportivos possuem áreas designadas para cada esporte, com um indicador de localização (por exemplo, centro, canto nordeste etc.). Cada complexo possui um local, um organizador-chefe, uma área total ocupada, entre outras informações.**

**Cada complexo abriga uma série de eventos (por exemplo, um estádio com raias pode abrigar diversas corridas). Para cada evento, são registrados a data planejada, a duração, o número de participantes, o número de oficiais, entre outras informações. Uma relação de todos os oficiais deve ser mantida, juntamente com a lista dos eventos em que cada oficial estará envolvido.**

**Diferentes equipamentos são necessários para os eventos (por exemplo, balizas, postes e barras paralelas), bem como para a manutenção. Os dois tipos de instalações possuem informações específicas. Para cada tipo, devem ser registrados o número de instalações necessárias e um orçamento aproximado.**


![[Diagrama_Complexo_Esportivo.svg]]

---

**4.19. Identifique todos os conceitos importantes representados no estudo de caso do banco de dados de biblioteca descrito a seguir. Em particular, identifique as abstrações de classificação (tipos de entidade e tipos de relacionamento), agregação, identificação e especialização/generalização. Especifique as restrições de cardinalidade `(min, max)` sempre que possível. Liste os detalhes que afetarão o projeto, mas que não têm relevância no projeto conceitual. Liste separadamente as restrições semânticas. Desenhe um diagrama EER do banco de dados de biblioteca.**

#### **Estudo de caso**

**A Georgia Tech Library (GTL) tem aproximadamente 16 mil usuários, 100 mil títulos e 250 mil volumes (uma média de 2,5 cópias por livro). Cerca de 10% dos volumes estão emprestados a qualquer momento. Os bibliotecários garantem que os livros estejam disponíveis quando os usuários quiserem pegá-los emprestados. Além disso, precisam saber, a qualquer momento, quantas cópias de cada livro existem na biblioteca e quantas estão emprestadas.**

**Um catálogo de livros está disponível on-line, com os livros organizados por autor, título e assunto. Para cada título da biblioteca, é mantida uma descrição do livro no catálogo, que varia de uma sentença a várias páginas. Os bibliotecários de referência desejam acessar essa descrição quando os usuários solicitarem informações sobre um livro. O pessoal da biblioteca inclui o bibliotecário-chefe, bibliotecários associados ao departamento, bibliotecários de referência, pessoal de despacho e assistentes de bibliotecário.**

**Os livros podem ser emprestados por 21 dias. Os usuários têm permissão para retirar apenas cinco livros de uma só vez. Normalmente, devolvem os livros dentro de três a quatro semanas. A maioria dos usuários sabe que dispõe de uma semana de tolerância antes do envio de um aviso e, por isso, tenta devolver os livros antes do término desse período. Cerca de 5% dos usuários precisam receber lembretes para devolver os livros. A maioria dos livros atrasados é devolvida dentro de um mês após a data de vencimento. Aproximadamente 5% dos livros atrasados são mantidos pelos usuários ou nunca são devolvidos.**

**Os membros mais ativos da biblioteca são definidos como aqueles que pegam livros emprestados pelo menos dez vezes durante o ano. O 1% dos usuários que mais utilizam empréstimos realiza 15% dos empréstimos, e os 10% mais ativos realizam 40% dos empréstimos. Cerca de 20% dos usuários são totalmente inativos, pois nunca retiraram livros.**

**Para tornar-se usuário da biblioteca, o candidato preenche um formulário com seu CPF, os endereços de correspondência da república e da residência familiar e os números de telefone. Os bibliotecários emitem um cartão numerado, legível por máquina, com a foto do usuário. Esse cartão tem validade de quatro anos. Um mês antes do vencimento, é enviado um aviso ao usuário para que faça a renovação.**

**Os professores do instituto são considerados usuários automaticamente. Quando um novo docente ingressa no instituto, suas informações são obtidas dos registros de funcionários, e um cartão da biblioteca é enviado à sua sala no campus. Os professores têm permissão para retirar livros por períodos de três meses e dispõem de um período de tolerância de duas semanas. Os avisos de renovação são enviados às respectivas salas no campus.**

**A biblioteca não empresta alguns livros, como livros de referência, livros raros e mapas. Os bibliotecários precisam diferenciar os livros que podem ser emprestados daqueles que não podem. Além disso, possuem uma lista de livros que desejam adquirir, mas não conseguem obter, como livros raros ou esgotados e livros perdidos ou destruídos que ainda não foram substituídos. O sistema deve registrar tanto os livros que não podem ser emprestados quanto aqueles que a biblioteca deseja adquirir.**

**Alguns livros podem ter o mesmo título; portanto, o título não pode ser utilizado como meio de identificação. Cada livro é identificado por seu _International Standard Book Number_ (ISBN), um código internacional exclusivo atribuído aos livros. Dois livros com o mesmo título podem ter ISBNs diferentes se estiverem em idiomas ou encadernações diferentes (capa dura ou brochura). As edições de um mesmo livro possuem ISBNs diferentes.**

**O banco de dados proposto deve registrar os usuários, os livros, o catálogo e as atividades de empréstimo.**


![[Diagrama_Biblioteca.svg]]

*Restrições semânticas*

- Um usuário pode ter, no máximo, cinco empréstimos em aberto simultaneamente.
- Um volume pode estar associado a, no máximo, um empréstimo em aberto.
- Usuários comuns têm prazo de empréstimo de 21 dias.
- Professores têm prazo de três meses.
- Usuários comuns têm tolerância de sete dias.
- Professores têm tolerância de duas semanas.
- Um aviso de atraso deve ser enviado após o término do período de tolerância, caso o livro não tenha sido devolvido.
- O cartão possui validade de quatro anos.
- Um aviso de renovação deve ser enviado um mês antes do vencimento do cartão.
- Professores são cadastrados automaticamente.
- Volumes não emprestáveis não podem participar de empréstimos.
- Um usuário ativo realiza pelo menos dez empréstimos durante o ano.
- Um usuário totalmente inativo nunca realizou empréstimos.
- O ISBN deve ser único.
- O título do livro não precisa ser único.

*Informações sem relevância conceitual direta*

|Informação|Possível relevância na implementação|
|---|---|
|16 mil usuários|Dimensionamento|
|100 mil títulos|Dimensionamento|
|250 mil volumes|Armazenamento|
|Média de 2,5 cópias|Estatística|
|10% dos volumes emprestados|Estimativa de utilização|
|5% dos usuários recebem lembretes|Estimativa de notificações|
|5% dos livros atrasados não retornam|Estatística de perdas|
|1% dos usuários realiza 15% dos empréstimos|Distribuição de utilização|
|10% dos usuários realizam 40% dos empréstimos|Distribuição de utilização|
|20% dos usuários são inativos|Estatística de utilização|
|Catálogo disponível on-line|Requisito de interface|
|Cartão legível à máquina|Requisito tecnológico|

*Abstrações solicitadas pelo exercício*

|Abstração|Representação|
|---|---|
|Classificação|Entidades e tipos de relacionamento identificados|
|Identificação|ISBN, CPF, número do cartão, ID do volume etc.|
|Agregação|Um empréstimo representa a associação entre usuário e exemplar como uma unidade conceitual, que pode ser relacionada ao funcionário responsável|
|Especialização|Usuários e volumes|
|Generalização|Superclasses `FUNCIONÁRIO`, `USUÁRIO` e `VOLUME`|

---

**4.20. Projete um banco de dados para registrar informações de um museu de arte. Suponha que os seguintes requisitos tenham sido coletados:**

- **O museu tem uma coleção de `OBJETOS_ARTE`. Cada `OBJETO_ARTE` possui um código exclusivo, um artista (se conhecido), um ano de criação (se conhecido), um título e uma descrição. Os objetos de arte são categorizados de várias maneiras, conforme descrito a seguir.**
- **Os objetos de arte são categorizados com base em seu tipo. Existem três tipos principais: `PINTURA`, `ESCULTURA` e `ESTATUA`, além de um tipo chamado `OUTRO`, destinado aos objetos que não se enquadram em nenhum dos três tipos principais.**
- **Uma `PINTURA` possui um tipo de pintura (`Tipo_pintura`, como óleo ou aquarela), o material sobre o qual foi desenhada (`Desenhado_em`, como papel, tela ou madeira) e um estilo (`Estilo`, como moderno ou abstrato).**
- **Uma `ESCULTURA` ou uma `ESTATUA` possui o material com o qual foi criada (`Material`, como madeira ou pedra), altura (`Altura`), peso (`Peso`) e estilo (`Estilo`).**
- **Um objeto de arte do tipo `OUTRO` possui um tipo (`Tipo`, como impressão ou fotografia) e um estilo (`Estilo`).**
- **Os objetos de arte são categorizados como `COLECAO_PERMANENTE` (objetos que pertencem ao museu) ou `EMPRESTADOS`. As informações da coleção permanente incluem `Data_aquisicao`, `Status` (em exibição, emprestado ou guardado) e `Custo`. As informações dos objetos emprestados incluem a coleção de origem (`Colecao`), `Data_emprestimo` e `Data_retorno`.**
- **Para cada `OBJETO_ARTE`, são registradas informações sobre o país ou a cultura de origem (`Origem`, como italiana, egípcia, norte-americana ou indiana) e a época (`Epoca`, como Renascença, período moderno ou Antiguidade).**
- **O museu registra as informações de `ARTISTA`, quando conhecidas: `Nome`, `Data_nascimento` (se conhecida), `Data_morte` (se não estiver vivo), `Pais_de_origem`, `Epoca`, `Estilo_principal` e `Descricao`. O nome é considerado exclusivo.**
- **Ocorrem diferentes `EXPOSICOES`, cada uma com `Nome`, `Data_inicio` e `Data_final`. As exposições são relacionadas a todos os objetos de arte que estiveram em exibição durante sua realização.**
- **São mantidas informações sobre outras `COLECOES` com as quais o museu interage, incluindo `Nome` (exclusivo), `Tipo` (museu, coleção pessoal etc.), `Descricao`, `Endereco`, `Telefone` e `Pessoa_contato` atual.**

**Desenhe um diagrama de esquema EER para essa aplicação. Discuta quaisquer suposições que fizer. Trecho final completado editorialmente; o enunciado fornecido terminava em “Discuta quaisquer”.**


![[Diagrama_Museu.svg]]

*Restrições semânticas e hipóteses de projeto*

- Cada objeto de arte possui, no máximo, um artista conhecido.
- Cada objeto pertence a exatamente um tipo artístico.
- Cada objeto pertence a exatamente uma categoria de propriedade.
- Cada objeto escultórico é classificado como escultura ou estátua, exclusivamente.
- Cada exposição realizada possui pelo menos um objeto de arte.
- Cada objeto recebido por empréstimo está associado a uma única coleção externa.
- O nome de cada artista e de cada coleção deve ser exclusivo.
- A data de retorno deve ser igual ou posterior à data de empréstimo.
- A data final da exposição deve ser igual ou posterior à data inicial.
- A altura e o peso devem ser positivos.
- O custo de aquisição não pode ser negativo.
- O ano de criação e o artista podem ser desconhecidos.

---

**4.21. A Figura 4.12 mostra um exemplo de diagrama EER para o banco de dados de um pequeno aeroporto particular, utilizado para registrar aeronaves, seus proprietários, funcionários do aeroporto e pilotos. Com base nos requisitos desse banco de dados, foram coletadas as seguintes informações:**

- **Cada `AERONAVE` tem um código de registro (`Codigo_registro`), pertence a um tipo de avião específico (`ATRIBUIDO`) e é mantida em um hangar específico (`GUARDADO_EM`).**
- **Cada `TIPO_AVIAO` tem um número de modelo (`Modelo_aeronave`), uma capacidade (`Capacidade`) e um peso (`Peso`). Cada `HANGAR` tem um número (`Numero`), uma capacidade (`Capacidade`) e uma localização (`Localizacao`).**
- **O banco de dados registra os proprietários de cada aeronave (`PERTENCE`) e os funcionários que realizam sua manutenção (`FAZ_MANUTENCAO`). Cada instância de `PERTENCE` relaciona uma `AERONAVE` a um `PROPRIETARIO` e inclui a data de compra (`Data_comp`). Cada instância de `FAZ_MANUTENCAO` relaciona um `FUNCIONARIO` a um registro de `SERVICO`.**
- **Cada aeronave passa por serviços de manutenção diversas vezes; portanto, relaciona-se, por meio de `PASSA_POR`, a uma série de registros de `SERVICO`. Cada registro de serviço inclui a data da manutenção (`Data`), o número de horas gastas no trabalho (`Horas`) e o tipo de trabalho realizado (`Codigo_trabalho`). Utiliza-se o tipo de entidade fraca `SERVICO`, pois o código de registro da aeronave é utilizado para identificar um registro de manutenção.**
- **Um `PROPRIETARIO` é uma pessoa ou uma corporação. Assim, utiliza-se um tipo de união (categoria) `PROPRIETARIO`, que é um subconjunto da união dos tipos de entidade `CORPORACAO` e `PESSOA`.**
- **Tanto `PILOTO` quanto `FUNCIONARIO` são subclasses de `PESSOA`. Cada piloto possui atributos específicos de número de licença (`Numero_licenca`) e restrições (`Restricoes`). Cada funcionário possui atributos específicos de salário (`Salario`) e turno de trabalho (`Turno`).**
- **Para todas as entidades `PESSOA`, armazenam-se o número do Cadastro de Pessoas Físicas (`Cpf`), o nome (`Nome`), o endereço (`Endereco`) e o número de telefone (`Telefone`). Para `CORPORACAO`, mantêm-se o nome (`Nome`), o endereço (`Endereco`) e o número de telefone (`Telefone`).**
- **O banco de dados também registra os tipos de aeronaves que cada piloto está autorizado a pilotar (`VOA`) e os tipos de aeronaves nos quais cada funcionário pode realizar trabalhos de manutenção (`TRABALHA_EM`).**

**Mostre como o esquema EER `PEQUENO_AEROPORTO` da Figura 4.12 pode ser representado em notação UML.**

**Nota: como a representação de categorias (tipos de união) em UML não foi discutida, não é necessário mapear as categorias nesta questão nem na próxima.**

![[Diagrama_Pequeno_Aeronave_Particular_UML.svg]]

---

**4.22. Mostre como o esquema EER `UNIVERSIDADE` da Figura 4.9 pode ser representado em notação UML.**

![[Diagrama_Universidade_UML.svg]]

---

**4.23. Considere os conjuntos de entidades e atributos mostrados na tabela. Marque uma coluna em cada linha para indicar o relacionamento entre as colunas mais à esquerda e à direita.**

- **a. O lado esquerdo tem um relacionamento com o lado direito.**
- **b. O lado direito é um atributo do lado esquerdo.**
- **c. O lado esquerdo é uma especialização do lado direito.**
- **d. O lado esquerdo é uma generalização do lado direito.**

|Nº|Conjunto de entidades|(a) Tem um relacionamento com|(b) Tem um atributo que é|(c) É uma especialização de|(d) É uma generalização de|Conjunto de entidades ou atributo|
|---|---|---|---|---|---|---|
|1|MÃE|||X||PESSOA|
|2|FILHA|X||||MÃE|
|3|ALUNO|||X||PESSOA|
|4|ALUNO||X|||Cod_aluno|
|5|ESCOLA|X||||ALUNO|
|6|ESCOLA|X||||SALA_AULA|
|7|ANIMAL||||X|CAVALO|
|8|CAVALO||X|||Raça|
|9|CAVALO||X|||Idade|
|10|FUNCIONÁRIO||X|||CPF|
|11|MÓVEL||||X|CADEIRA|
|12|CADEIRA||X|||Peso|
|13|HUMANO||||X|MULHER|
|14|SOLDADO|||X||PESSOA|
|15|COMBATENTE_INIMIGO|||X||PESSOA|

---

**4.24.Desenhe um diagrama UML para armazenar um jogo de xadrez em um banco de dados. Você pode consultar [Chessgames](http://www.chessgames.com) para examinar uma aplicação semelhante à que está projetando. Indique claramente quaisquer suposições feitas no diagrama UML. Alguns exemplos de suposições sobre o escopo são:**

1. **O jogo de xadrez é realizado por dois jogadores.**
2. **O jogo é realizado em um tabuleiro de 8 × 8.**
3. **Os jogadores recebem a cor branca ou preta no início do jogo.**
4. **Cada jogador começa com as seguintes peças: um rei, uma rainha, duas torres, dois bispos, dois cavalos e oito peões.**
5. **Cada peça tem sua própria posição inicial.**
6. **Cada peça tem seu próprio conjunto de jogadas válidas com base no estado do jogo. Não é necessário definir quais jogadas são válidas, exceto pelas seguintes questões:**
    - **Uma peça pode mover-se para uma casa vazia ou capturar uma peça do oponente.**
    - **Se uma peça for capturada, ela é removida do tabuleiro.**
    - **Se um peão alcançar a última fileira, será promovido a outra peça (rainha, torre, bispo ou cavalo).**

**Nota: algumas dessas funções podem estar distribuídas por várias classes.**

![[Diagrama_Xadrez_UML.svg]]

---

**4.25. Desenhe um diagrama EER para um jogo de xadrez conforme descrito no exercício 4.24. Concentre-se nos aspectos de armazenamento persistente do sistema. Por exemplo, o sistema deve ser capaz de recuperar, em ordem sequencial, todas as jogadas de cada partida realizada.**

![[Diagrama_Xadrez.svg]]

*Restrições semânticas*

- Cada partida possui exatamente dois jogadores distintos, com cores diferentes.
- Cada participação possui, inicialmente, um rei, uma rainha, duas torres, dois bispos, dois cavalos e oito peões.
- Uma peça capturada permanece registrada para preservar o histórico.
- Os números das jogadas são sequenciais e únicos dentro de cada partida.
- A especialização representa o tipo original da peça. Seu tipo atual pode ser determinado pelo histórico de promoções.
- As peças movimentadas e capturadas devem pertencer à partida correspondente.
- O modelo simplificado não detalha o roque. Para reconstruir partidas com roque, seria necessário registrar também o deslocamento da torre.
- Duas peças da mesma partida não podem ocupar a mesma posição simultaneamente.
- Uma peça capturada não possui posição atual.
- Uma promoção somente pode ocorrer quando um peão alcança a última fileira.
- O domínio de `Promocao` é rainha, torre, bispo ou cavalo, podendo ser nulo.
- O resultado pode ser nulo enquanto a partida estiver em andamento.
- As linhas variam de 1 a 8, e as colunas, de `a` a `h`.

---

**4.26. Quais dos seguintes diagramas EER são incorretos e por quê? Indique claramente quaisquer suposições que fizer.**

|Diagrama|Situação|Justificativa|
|---|---|---|
|a|Correto|Especialização total e sobreposta.|
|b|Correto|Especialização parcial e disjunta, com relacionamento válido entre subclasses.|
|c|Incorreto|Especialização sem uma superclasse associada.|

---

**4.27. Considere o diagrama EER que descreve os sistemas de computadores de uma empresa. Defina os atributos e as chaves de cada tipo de entidade. Forneça as restrições de cardinalidade máxima, justificando suas escolhas. Escreva uma descrição narrativa completa do que esse diagrama EER representa.**

![[Diagrama_Sistema_Computadores.svg]]

*Descrição narrativa*

O sistema de banco de dados armazena informações sobre computadores, softwares, sistemas operacionais, componentes e acessórios de uma empresa.

Cada computador é obrigatoriamente classificado como notebook ou desktop, não podendo pertencer simultaneamente às duas subclasses.

Um computador pode ser vendido com vários acessórios, enquanto cada acessório cadastrado deve estar associado à venda de pelo menos um computador. Os acessórios podem ser classificados como teclado, mouse ou monitor, sendo permitida a existência de outros tipos de acessórios.

Um computador pode possuir diversos softwares instalados, e um mesmo software pode ser instalado em diversos computadores. Cada computador possui obrigatoriamente um único sistema operacional, enquanto um sistema operacional pode estar presente em vários computadores ou em nenhum. Todo sistema operacional é um software, mas nem todo software é um sistema operacional.

Cada notebook possui obrigatoriamente uma ou mais memórias, e cada modelo de memória cadastrado deve estar associado a pelo menos um notebook.

Um desktop pode possuir diversas opções de componentes, e um componente pode ser oferecido como opção para diversos desktops. Os componentes podem ser classificados como memória, placa de vídeo ou placa de som, sendo permitida a existência de componentes de outros tipos.

Por fim, um componente pode suportar diversos softwares, assim como um software pode ser suportado por diversos componentes, sendo facultativa a participação de ambas as entidades nesse relacionamento.

# Exercícios de Laboratório

**4.28.Considere um banco de dados `DIARIO_NOTAS`, no qual os professores de um departamento acadêmico registram os pontos obtidos pelos alunos em suas aulas. Os requisitos de dados são resumidos a seguir:**

- **Cada aluno é identificado por um identificador exclusivo e descrito por nome, sobrenome e endereço de e-mail.**
- **Cada professor leciona determinadas disciplinas a cada período. Cada disciplina é identificada por um número, um número de seção e o período em que é realizada. Para cada disciplina, o professor especifica o número mínimo de pontos necessário para obter os conceitos A, B, C, D e F. Por exemplo, 90 pontos para A, 80 para B, 70 para C e assim por diante.**
- **Os alunos são matriculados nas disciplinas lecionadas pelo professor.**
- **Cada disciplina possui uma série de componentes de avaliação (como exame do meio do período, exame final e projeto). Cada componente possui uma pontuação máxima (como 100 ou 50 pontos) e um peso (como 20% ou 10%). Em geral, os pesos de todos os componentes de avaliação de uma disciplina totalizam 100%.**
- **Por fim, o professor registra os pontos obtidos por cada aluno em cada componente de avaliação de cada disciplina. Por exemplo, o aluno 1234 obtém 84 pontos no exame do meio do período da disciplina CCc2310, seção 2, no segundo semestre de 2009. Esse componente de avaliação pode ter sido definido com um máximo de 100 pontos e um peso de 20% da nota da disciplina.**

**Crie um diagrama entidade-relacionamento estendido para o banco de dados do diário de notas e monte o projeto utilizando uma ferramenta de modelagem, como ERwin ou Rational Rose.**

![[Diagrama_Diario_Notas.svg]]

*Restrições semânticas*

- Um aluno somente pode obter pontos em um componente de avaliação de uma disciplina na qual esteja matriculado.
- Os pontos ganhos devem estar entre zero e o máximo de pontos do componente.
- O peso de cada componente deve estar entre 0% e 100%.
- A soma dos pesos dos componentes de avaliação de uma disciplina deve, normalmente, totalizar 100%.
- Os pontos mínimos dos conceitos devem respeitar a ordem `A > B > C > D > F`.
- Cada aluno pode ter somente uma pontuação registrada por componente de avaliação.

---

**4.29. Considere um sistema de banco de dados `LEILAO_ON-LINE`, no qual os membros (compradores e vendedores) participam da venda de itens. Os requisitos de dados são resumidos a seguir:**

- **O site possui membros, cada um identificado por um número de membro exclusivo e descrito por endereço de e-mail, nome, senha, endereço residencial e número de telefone.**
- **Um membro pode ser comprador ou vendedor. Um comprador possui um endereço de entrega registrado no banco de dados. Um vendedor possui um número de conta bancária e um número de encaminhamento registrados no banco de dados.**
- **Os itens são colocados à venda por um vendedor e identificados por um número de item exclusivo, atribuído pelo sistema. Os itens também são descritos por título, descrição, preço inicial do lance, incremento de lance, data inicial e data final do leilão.**
- **Os itens são classificados com base em uma hierarquia de classificação fixa. Por exemplo, um mouse pode ser classificado como `COMPUTADOR → HARDWARE → MOUSE`.**
- **Os compradores fazem lances pelos itens em que estão interessados. O preço e o horário de cada lance são registrados. O comprador que oferecer o maior lance ao final do leilão é declarado vencedor, e uma transação entre comprador e vendedor pode então prosseguir.**
- **O comprador e o vendedor podem registrar uma avaliação referente às transações concluídas. A avaliação contém uma pontuação atribuída à outra parte (de 1 a 10) e um comentário.**

**Crie um diagrama entidade-relacionamento estendido para o banco de dados `LEILAO_ON-LINE` e monte o projeto utilizando uma ferramenta de modelagem, como ERwin ou Rational Rose.**

![[Diagrama_Leilao_Online.svg]]

*Restrições semânticas*

- A data inicial do leilão deve ser anterior à data final.
- O lance deve ser realizado dentro do período do leilão.
- O primeiro lance deve respeitar o preço inicial.
- Os lances posteriores devem respeitar o incremento mínimo.
- O lance vencedor deve corresponder ao maior valor válido oferecido até o encerramento do leilão.
- A transação deve estar associada ao item do lance vencedor.
- Somente transações concluídas podem receber avaliações.
- A pontuação da avaliação deve ser um inteiro entre 1 e 10.
- A hierarquia de classificação não pode conter ciclos.
- O vendedor não pode realizar lances no próprio item, caso essa regra seja adotada pelo sistema.

---

**4.30. Considere um sistema de banco de dados para uma organização de beisebol, como as principais ligas nacionais. Os requisitos de dados são resumidos a seguir:**

- **O pessoal envolvido na liga inclui jogadores, técnicos, dirigentes e árbitros. Cada pessoa possui uma identificação pessoal exclusiva e é descrita por nome, sobrenome, data e local de nascimento.**
- **Os jogadores também são descritos por sua orientação de batida (esquerda, direita ou ambas) e pela média de batidas (MB) ao longo da carreira.**
- **Entre os jogadores, existe um subgrupo denominado lançadores. Os lançadores possuem uma média de corridas ganhas (MCG) ao longo da carreira.**
- **As equipes são identificadas exclusivamente por seus nomes e descritas pela cidade em que estão localizadas, pela divisão e pela liga em que jogam (como a Divisão Central da Liga Norte-Americana).**
- **Cada equipe possui um dirigente, uma série de técnicos e uma série de jogadores.**
- **Os jogos são realizados entre duas equipes em uma determinada data, sendo uma designada como equipe da casa e a outra como equipe visitante. A pontuação (corridas, batidas e erros) é registrada para cada equipe. A equipe com o maior número de corridas é declarada vencedora.**
- **Ao término de cada jogo, são registrados um lançador vencedor e um lançador perdedor. Caso seja concedido um salvamento, o lançador responsável por ele também é registrado.**
- **Ao término de cada jogo, também são registradas as quantidades de acertos (simples, duplos, triplos e _home runs_) obtidas por jogador.**

**Crie um diagrama entidade-relacionamento estendido para o banco de dados `BEISEBOL` e monte o projeto utilizando uma ferramenta de modelagem, como ERwin ou Rational Rose.**

### Resposta

![[Diagrama_Beisebol.svg]]

*Restrições semânticas*

- Uma equipe não pode disputar um jogo contra si mesma.
- Cada jogo deve possuir exatamente uma equipe da casa e uma equipe visitante.
- O jogador que participa de um jogo deve integrar uma das equipes participantes na data do jogo.
- O lançador vencedor deve pertencer à equipe vencedora e ter participado do jogo.
- O lançador perdedor deve pertencer à equipe perdedora e ter participado do jogo.
- Os lançadores vencedor, perdedor e, quando houver, responsável pelo salvamento devem ser distintos.
- As quantidades de corridas, batidas, erros e acertos devem ser inteiros não negativos.
- A orientação de batida deve assumir um dos seguintes valores: `Esquerda`, `Direita` ou `Ambas`.
**4.31.**
**4.32**
**4.33**