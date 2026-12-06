# Capítulo 9 — Projeto de banco de dados relacional por mapeamento ER e EER para relacional

### Introdução e contexto do capítulo

O **mapeamento de modelo de dados** é a transformação de um esquema elaborado em determinado modelo de dados em um esquema de outro modelo. Neste capítulo, o objetivo é transformar esquemas conceituais ER (*Entity-Relationship*) e EER (*Enhanced Entity-Relationship*) em esquemas do modelo relacional.

Essa transformação corresponde à etapa de **projeto lógico de banco de dados**, e não à etapa de projeto físico. O esquema conceitual descreve os requisitos e a semântica dos dados, enquanto o esquema relacional organiza esses dados em relações, atributos, domínios, chaves e restrições de integridade.

```text
Requisitos de dados
        ↓
Projeto conceitual (ER ou EER)
        ↓
Projeto lógico (mapeamento para o modelo relacional)
        ↓
Esquema relacional e implementação por meio da DDL de um SGBD
```

- **Modelo ER**: representa entidades, atributos, relacionamentos e restrições estruturais.
- **Modelo EER**: estende o ER com especialização, generalização, herança, subclasses compartilhadas e categorias.
- **Modelo relacional**: representa os dados por relações, cujas associações são estabelecidas principalmente por chaves primárias e estrangeiras.
- **DDL** (*Data Definition Language*): linguagem utilizada para definir o esquema e suas restrições no SGBD.
- **Ferramentas CASE** (*Computer-Aided Software Engineering*): permitem elaborar diagramas conceituais graficamente, registrar tipos de dados e restrições e, em muitos casos, gerar automaticamente esquemas relacionais e instruções DDL.

O capítulo relaciona as construções conceituais estudadas nos capítulos 3 e 4 com as construções relacionais dos capítulos 5 a 8. São apresentadas **sete etapas de mapeamento ER** e **duas etapas adicionais de mapeamento EER**.

### Esquema de referência — banco de dados EMPRESA

A Figura 9.1 apresenta o esquema ER utilizado para exemplificar o algoritmo de mapeamento. Seus principais componentes são:

- **FUNCIONARIO**: entidade forte identificada por `Cpf`; possui o atributo composto `Nome`, formado por `Primeiro_nome`, `Nome_meio` e `Ultimo_nome`, além de `Data_nascimento`, `Endereco`, `Sexo` e `Salario`.
- **DEPARTAMENTO**: entidade forte com os atributos-chave `Nome` e `Numero`, o atributo multivalorado `Localizacoes` e o atributo derivado `Numero_de_funcionarios`.
- **PROJETO**: entidade forte com os atributos-chave `Nome` e `Numero` e o atributo `Localizacao`.
- **DEPENDENTE**: entidade fraca, cujo proprietário é FUNCIONARIO; possui a chave parcial `Nome` e os atributos `Sexo`, `Data_nascimento` e `Parentesco`.

| Relacionamento | Tipos de entidade participantes | Cardinalidade | Características |
|---|---|---|---|
| TRABALHA_PARA | FUNCIONARIO — DEPARTAMENTO | N:1 | Participação total de FUNCIONARIO e DEPARTAMENTO |
| GERENCIA | FUNCIONARIO — DEPARTAMENTO | 1:1 | Participação total de DEPARTAMENTO; atributo `Data_inicio` |
| CONTROLA | DEPARTAMENTO — PROJETO | 1:N | Participação total de PROJETO |
| SUPERVISIONA | FUNCIONARIO — FUNCIONARIO | 1:N | Relacionamento recursivo, com papéis Supervisor e Supervisionado |
| TRABALHA_EM | FUNCIONARIO — PROJETO | M:N | Atributo `Horas`; participação total dos dois tipos de entidade |
| DEPENDEM_DE | FUNCIONARIO — DEPENDENTE | 1:N | Relacionamento de identificação; participação total de DEPENDENTE |

A Figura 9.2 apresenta o resultado do mapeamento:

```text
FUNCIONARIO(Primeiro_nome, Nome_meio, Ultimo_nome, Cpf,
            Data_nascimento, Endereco, Sexo, Salario,
            Cpf_supervisor, Numero_departamento)

DEPARTAMENTO(Nome_departamento, Numero_departamento,
             Cpf_gerente, Data_inicio_gerente)

LOCALIZACOES_DEPARTAMENTO(Numero_departamento, Local)

PROJETO(Nome_projeto, Numero_projeto, Local_projeto,
        Numero_departamento)

TRABALHA_EM(Cpf_funcionario, Numero_projeto, Horas)

DEPENDENTE(Cpf_funcionario, Nome_dependente, Sexo,
           Data_nascimento, Parentesco)
```

**Convenções utilizadas neste capítulo:** PK indica chave primária (*Primary Key*); FK indica chave estrangeira (*Foreign Key*); UNIQUE indica uma restrição de unicidade. Uma PK composta é indicada pelo conjunto de seus atributos, entre parênteses.

| Relação | PK | FK e relação referenciada |
|---|---|---|
| FUNCIONARIO | `Cpf` | `Cpf_supervisor` → FUNCIONARIO(`Cpf`); `Numero_departamento` → DEPARTAMENTO(`Numero_departamento`) |
| DEPARTAMENTO | `Numero_departamento` | `Cpf_gerente` → FUNCIONARIO(`Cpf`) |
| LOCALIZACOES_DEPARTAMENTO | (`Numero_departamento`, `Local`) | `Numero_departamento` → DEPARTAMENTO(`Numero_departamento`) |
| PROJETO | `Numero_projeto` | `Numero_departamento` → DEPARTAMENTO(`Numero_departamento`) |
| TRABALHA_EM | (`Cpf_funcionario`, `Numero_projeto`) | `Cpf_funcionario` → FUNCIONARIO(`Cpf`); `Numero_projeto` → PROJETO(`Numero_projeto`) |
| DEPENDENTE | (`Cpf_funcionario`, `Nome_dependente`) | `Cpf_funcionario` → FUNCIONARIO(`Cpf`) |

**Restrições adicionais inferidas do diagrama conceitual:** `Nome_departamento` e `Nome_projeto` permanecem chaves candidatas alternativas. A FK `Cpf_gerente` deve ser única e não nula para representar a cardinalidade 1:1 e a participação total de DEPARTAMENTO. As FKs de FUNCIONARIO para DEPARTAMENTO e de PROJETO para DEPARTAMENTO não devem admitir NULL. A participação total de DEPARTAMENTO em TRABALHA_PARA e a de FUNCIONARIO e PROJETO em TRABALHA_EM exigem ainda que existam as respectivas associações; essa condição não é assegurada apenas pelas FKs indicadas.

O atributo derivado `Numero_de_funcionarios` não aparece armazenado no esquema da Figura 9.2, pois pode ser calculado a partir dos funcionários associados ao departamento.

---

### 9.1 Projeto de banco de dados relacional usando o mapeamento ER para relacional

#### 9.1.1 Algoritmo de mapeamento ER para relacional

**Entrada**: esquema conceitual ER com tipos de entidade, atributos, chaves, relacionamentos e restrições estruturais.

**Saída**: esquema relacional formado por relações com atributos simples e de valor único, chaves primárias, chaves alternativas e restrições de integridade referencial.

O algoritmo possui sete etapas. A ordem é relevante porque certas relações dependem de chaves definidas nas etapas anteriores.

#### Etapa 1 — Mapeamento de tipos de entidade regular (forte)

Para cada tipo de entidade regular E:

1. Crie uma relação R correspondente a E.
2. Inclua os atributos simples de E em R.
3. Substitua cada atributo composto por seus componentes simples.
4. Escolha uma das chaves candidatas de E como PK de R.
5. Caso a chave escolhida seja composta, todos os seus componentes simples formarão a PK.
6. Preserve as demais chaves candidatas como chaves alternativas (únicas).

As relações produzidas por essa etapa são chamadas **relações de entidade**, porque cada tupla representa uma instância de entidade.

**Exemplo — Figura 9.3(a):**

```text
FUNCIONARIO(Primeiro_nome, Nome_meio, Ultimo_nome, Cpf,
            Data_nascimento, Endereco, Sexo, Salario)
DEPARTAMENTO(Nome_departamento, Numero_departamento)
PROJETO(Nome_projeto, Numero_projeto, Local_projeto)
```

- PK de FUNCIONARIO: `Cpf`.
- PK de DEPARTAMENTO: `Numero_departamento`; chave alternativa: `Nome_departamento`.
- PK de PROJETO: `Numero_projeto`; chave alternativa: `Nome_projeto`.

O atributo composto `Nome` de FUNCIONARIO foi decomposto em três atributos simples. O atributo multivalorado `Localizacoes` será tratado na etapa 6. As FKs e os atributos pertencentes aos relacionamentos são acrescentados nas etapas correspondentes.

**Observação:** o conhecimento das chaves alternativas também é relevante para indexação e análise do esquema. A escolha de uma PK não elimina a unicidade das outras chaves candidatas.

#### Etapa 2 — Mapeamento de tipos de entidade fraca

Uma entidade fraca não pode ser identificada exclusivamente por seus próprios atributos. Sua identificação depende de uma ou mais entidades proprietárias e, quando existente, de uma **chave parcial**.

Para cada tipo de entidade fraca F:

1. Crie uma relação R para F.
2. Inclua todos os seus atributos simples (ou componentes simples dos atributos compostos).
3. Inclua, como FKs, as PKs das relações correspondentes às entidades proprietárias.
4. Forme a PK de R pela combinação das chaves dos proprietários com a chave parcial de F, quando houver.

O relacionamento de identificação é representado pelas FKs inseridas na própria relação da entidade fraca. Normalmente, não é necessário criar uma relação separada para esse relacionamento.

**Exemplo — Figura 9.3(b):**

```text
FUNCIONARIO(Cpf, ...)
DEPENDENTE(Cpf_funcionario, Nome_dependente, Sexo,
           Data_nascimento, Parentesco)
```

- PK de DEPENDENTE: (`Cpf_funcionario`, `Nome_dependente`).
- FK: `Cpf_funcionario` → FUNCIONARIO(`Cpf`).
- Chave parcial de DEPENDENTE: `Nome_dependente`.

Dois funcionários diferentes podem possuir dependentes com o mesmo nome. Entretanto, para um mesmo funcionário, o nome do dependente deve ser suficiente para distinguir seus dependentes, de acordo com a chave parcial definida no modelo.

| Cpf_funcionario | Nome_dependente | Identificação |
|---|---|---|
| 001 | Ana | (001, Ana) |
| 001 | João | (001, João) |
| 002 | Ana | (002, Ana) |

*Exemplo complementar com valores fictícios.* As três tuplas possuem PKs distintas, mesmo que o nome Ana apareça duas vezes.

**Entidades fracas em cadeia:** se F₂ depende de F₁ e F₁ depende de E, deve-se mapear E primeiro, depois F₁ e finalmente F₂. A chave completa de F₁ deve ser conhecida antes que possa ser propagada para F₂.

**Exemplo complementar (anotação do capítulo):**

```text
EMPRESA(Cod_empresa, Nome)
DEPARTAMENTO(Cod_empresa, Cod_departamento, Nome)
SETOR(Cod_empresa, Cod_departamento, Cod_setor, Nome)
```

- PK de EMPRESA: `Cod_empresa`.
- PK de DEPARTAMENTO: (`Cod_empresa`, `Cod_departamento`).
- PK de SETOR: (`Cod_empresa`, `Cod_departamento`, `Cod_setor`).
- FK de SETOR: (`Cod_empresa`, `Cod_departamento`) → DEPARTAMENTO, como uma única FK composta.

**Ações de disparo referencial:** devido à dependência de existência entre a entidade fraca e sua proprietária, o livro recomenda frequentemente `CASCADE` nas operações `ON UPDATE` e `ON DELETE` (Seção 6.2).

```sql
CREATE TABLE EMPRESA (
    Cod_empresa INT PRIMARY KEY,
    Nome VARCHAR(100)
);

CREATE TABLE DEPARTAMENTO (
    Cod_empresa INT,
    Cod_departamento INT,
    Nome VARCHAR(100),
    PRIMARY KEY (Cod_empresa, Cod_departamento),
    FOREIGN KEY (Cod_empresa)
        REFERENCES EMPRESA (Cod_empresa)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
```

O exemplo SQL da anotação foi normalizado quanto à formatação e à grafia dos identificadores. Se a chave de uma empresa mudar, `ON UPDATE CASCADE` propaga a alteração para os departamentos. Se a empresa for excluída, `ON DELETE CASCADE` exclui as tuplas dependentes.

**Outras ações referenciais (retomada complementar):**

| Ação | Comportamento geral |
|---|---|
| CASCADE | Propaga a atualização ou exclusão da chave referenciada |
| RESTRICT | Impede a operação quando existirem referências incompatíveis |
| NO ACTION | Rejeita a operação se a restrição continuar violada no momento da verificação |
| SET NULL | Substitui a FK por NULL, se permitido |
| SET DEFAULT | Substitui a FK pelo valor padrão, desde que as restrições continuem satisfeitas |

A disponibilidade e o momento de verificação dessas ações dependem do SGBD. `SET NULL` não é adequado para uma FK que integra a PK de uma entidade fraca, porque uma PK não admite NULL. O uso de `CASCADE` deve corresponder à semântica da dependência de existência, e não ser aplicado indiscriminadamente a qualquer relacionamento.

#### Etapa 3 — Mapeamento de tipos de relacionamento binário 1:1

Para um relacionamento binário 1:1 entre tipos de entidade representados pelas relações S e T, cada instância de um lado pode estar associada a, no máximo, uma instância do outro lado.

Existem **três técnicas** de mapeamento.

**1. Técnica de chave estrangeira (preferencial)**

- Escolha uma das relações, por exemplo, S.
- Inclua em S a PK de T como FK.
- Inclua em S os atributos simples do relacionamento.
- Prefira a relação correspondente ao tipo de entidade com participação total, quando houver, para evitar FKs nulas.
- Como complemento necessário à implementação da cardinalidade 1:1, imponha unicidade à FK. Se a participação de S for total, imponha também `NOT NULL`.

**Exemplo — GERENCIA (Figuras 9.1 e 9.2):**

```text
FUNCIONARIO(Cpf, ...)
DEPARTAMENTO(Numero_departamento, ..., Cpf_gerente, Data_inicio_gerente)
```

`Cpf_gerente` referencia FUNCIONARIO(`Cpf`) e deve ser único. Como todo departamento possui gerente, deve ser não nulo. O atributo `Data_inicio`, pertencente ao relacionamento, passa a ser `Data_inicio_gerente` em DEPARTAMENTO.

Seria possível inserir `Departamento_gerenciado` em FUNCIONARIO, mas essa escolha produziria valores NULL para funcionários que não gerenciam departamentos. Se apenas 2% dos funcionários forem gerentes, 98% das tuplas teriam a FK nula. Esse é o exemplo percentual utilizado pelo livro.

**Atenção:** colocar uma FK em cada uma das duas relações representa redundantemente a associação e exige mecanismos adicionais para garantir que as duas referências permaneçam coerentes.

**2. Técnica de relação combinada**

Combine os dois tipos de entidade e o relacionamento em uma única relação. Essa técnica é adequada quando **ambas as participações são totais**, porque existe uma correspondência biunívoca entre as instâncias dos dois tipos de entidade.

*Exemplo complementar:*

```text
S_T(Id_S, Atributos_S, Id_T, Atributos_T, Atributos_relacionamento)
```

Pode-se escolher `Id_S` como PK e manter `Id_T` como chave alternativa. A combinação elimina a necessidade de uma junção para recuperar os atributos dos dois participantes. Não é a opção indicada para GERENCIA do exemplo EMPRESA, pois nem todo funcionário é gerente.

**3. Técnica de relação de referência cruzada (relação de relacionamento)**

Crie uma terceira relação R para representar as associações entre S e T. Inclua as PKs de S e T como FKs de R, além dos atributos do relacionamento.

```text
S(Id_S, ...)
T(Id_T, ...)
R(Id_S, Id_T, Atributos_relacionamento)
```

Em um relacionamento 1:1, uma das FKs pode ser a PK e a outra deve ser única. Ambas são obrigatórias em cada tupla de R.

- **Vantagem**: não é necessário armazenar uma FK nula nas entidades que não participam do relacionamento.
- **Desvantagem**: cria uma relação adicional e normalmente exige duas junções para combinar os dados dos participantes.
- **Aplicação**: pode ser vantajosa quando poucas entidades participam do relacionamento; para M:N, a relação de referência cruzada é necessária no modelo relacional tradicional.

**Comparação das três técnicas:**

| Técnica | Relação adicional? | Quando utilizar |
|---|---|---|
| Chave estrangeira | Não | Caso geral; preferir o lado com participação total |
| Relação combinada | Não; funde as relações | Ambas as participações totais |
| Referência cruzada | Sim | Associação esparsa ou necessidade de separar o relacionamento |

#### Etapa 4 — Mapeamento de tipos de relacionamento binário 1:N

Existem duas técnicas de mapeamento. A primeira é geralmente preferida por reduzir a quantidade de relações.

**1. Técnica de chave estrangeira**

Para um relacionamento 1:N:

1. Identifique S, a relação que corresponde ao tipo de entidade do lado N.
2. Identifique T, a relação correspondente ao lado 1.
3. Inclua a PK de T como FK de S.
4. Inclua em S os atributos simples do relacionamento.

**Regra fundamental: a chave estrangeira fica no lado N e referencia a chave primária do lado 1.**

Isso é possível porque cada instância do lado N está relacionada a, no máximo, uma instância do lado 1. Várias tuplas de S podem repetir o mesmo valor de FK.

**Exemplos do banco EMPRESA:**

| Relacionamento | Lado 1 | Lado N | FK resultante |
|---|---|---|---|
| TRABALHA_PARA | DEPARTAMENTO | FUNCIONARIO | `FUNCIONARIO.Numero_departamento` |
| CONTROLA | DEPARTAMENTO | PROJETO | `PROJETO.Numero_departamento` |
| SUPERVISIONA | FUNCIONARIO (Supervisor) | FUNCIONARIO (Supervisionado) | `FUNCIONARIO.Cpf_supervisor` |

Em SUPERVISIONA, o relacionamento é recursivo; a FK referencia a PK da própria relação.

```text
FUNCIONARIO(Cpf, ..., Cpf_supervisor, Numero_departamento)
FK Cpf_supervisor → FUNCIONARIO(Cpf)
```

*Exemplo complementar:* um supervisor com `Cpf = 001` pode supervisionar diversos funcionários. Cada subordinado armazena `001` em `Cpf_supervisor`. Um funcionário sem supervisor pode ter NULL nessa FK, se a participação for parcial.

**2. Técnica de relação de relacionamento**

Crie uma relação R contendo as chaves dos dois participantes como FKs e os atributos do relacionamento. A PK de R será a chave que referencia o lado N.

```text
DEPARTAMENTO(Numero_departamento, ...)
FUNCIONARIO(Cpf, ...)
TRABALHA_PARA(Cpf_funcionario, Numero_departamento)
```

- PK de TRABALHA_PARA: `Cpf_funcionario`.
- FK `Cpf_funcionario` → FUNCIONARIO(`Cpf`).
- FK `Numero_departamento` → DEPARTAMENTO(`Numero_departamento`).

A PK impede que o mesmo funcionário apareça em duas associações diferentes. A técnica é útil quando há poucas instâncias participantes do lado N e seria indesejável manter muitas FKs nulas.

**Observação complementar sobre participação:** `NOT NULL` na FK da primeira técnica assegura a participação total do lado N. Não assegura, entretanto, que cada entidade do lado 1 esteja associada a pelo menos uma entidade do lado N. Essa última exigência precisa de uma restrição adicional.

#### Etapa 5 — Mapeamento de tipos de relacionamento binário M:N

Em um relacionamento M:N, uma instância de cada tipo de entidade pode estar associada a várias instâncias do outro tipo. No modelo relacional tradicional, que utiliza atributos de valor único, é necessário criar uma **relação de relacionamento** (referência cruzada).

Para cada relacionamento binário M:N:

1. Crie uma relação S para representar o relacionamento.
2. Inclua as PKs das duas relações participantes como FKs de S.
3. Forme a PK de S pela combinação dessas FKs.
4. Inclua os atributos simples do relacionamento em S.

**Exemplo — TRABALHA_EM (Figura 9.3(c)):**

```text
FUNCIONARIO(Cpf, ...)
PROJETO(Numero_projeto, ...)
TRABALHA_EM(Cpf_funcionario, Numero_projeto, Horas)
```

- PK: (`Cpf_funcionario`, `Numero_projeto`).
- FK: `Cpf_funcionario` → FUNCIONARIO(`Cpf`).
- FK: `Numero_projeto` → PROJETO(`Numero_projeto`).
- `Horas` pertence à associação funcionário–projeto, não exclusivamente a uma das entidades.

*Exemplo complementar:*

| Cpf_funcionario | Numero_projeto | Horas |
|---|---|---:|
| 001 | 10 | 20 |
| 001 | 20 | 15 |
| 002 | 10 | 30 |

O funcionário 001 participa de dois projetos e o projeto 10 possui dois funcionários. A PK composta impede a duplicação de um mesmo par funcionário–projeto.

**Por que não basta uma FK em uma das relações?** Uma FK em FUNCIONARIO permitiria guardar apenas um projeto por funcionário; uma FK em PROJETO permitiria guardar apenas um funcionário por projeto. Ambas as soluções restringiriam indevidamente o relacionamento M:N.

O livro recomenda `CASCADE` nas FKs da relação de relacionamento quando uma associação perde sua existência ao ser excluída a entidade à qual se refere. O mesmo princípio pode ser usado na propagação de atualizações das chaves.

**Regra geral para as PKs de relações de referência cruzada:**

| Cardinalidade original | PK da relação de relacionamento | Restrição adicional |
|---|---|---|
| 1:1 | Qualquer uma das duas FKs | A outra FK deve ser única |
| 1:N | FK que referencia o lado N | A FK do lado 1 pode repetir |
| M:N | Combinação das duas FKs | Cada par deve ser único |

#### Etapa 6 — Mapeamento de atributos multivalorados

O modelo relacional básico não permite armazenar uma lista ou conjunto de valores independentes em um único atributo de uma tupla. Um atributo multivalorado é mapeado para uma relação própria.

Para cada atributo multivalorado A:

1. Crie uma relação R.
2. Inclua um atributo correspondente a A (ou seus componentes simples, se composto).
3. Inclua a chave primária Ch da relação que representa a entidade ou o relacionamento proprietário de A, como FK em R.
4. Forme a PK pela combinação de Ch e A, considerando a identificação adequada dos componentes caso A seja composto.

**Exemplo — LOCALIZACOES_DEPARTAMENTO (Figura 9.3(d)):**

```text
DEPARTAMENTO(Numero_departamento, ...)
LOCALIZACOES_DEPARTAMENTO(Numero_departamento, Local)
```

- PK: (`Numero_departamento`, `Local`).
- FK: `Numero_departamento` → DEPARTAMENTO(`Numero_departamento`).

O capítulo menciona o departamento 5 com três localizações, conforme a Figura 5.6:

| Numero_departamento | Local |
|---:|---|
| 5 | Santo André |
| 5 | Itu |
| 5 | São Paulo |

Há uma tupla para cada localização. Um mesmo local pode pertencer a departamentos diferentes, mas o mesmo par departamento–local não pode aparecer duas vezes.

**Atributo multivalorado composto:** os componentes simples são incluídos na relação. A identificação pode exigir todos os componentes ou somente aqueles necessários para distinguir um valor dos demais. O conjunto identificador funciona de maneira semelhante à chave parcial de uma entidade fraca.

**CASCADE:** o capítulo recomenda propagação de atualização e exclusão na FK da relação que representa o atributo multivalorado, pois seus valores dependem da existência de seu proprietário.

**Observação:** extensões do modelo relacional e sistemas objeto-relacionais podem oferecer tipos de vetor ou outras estruturas multivaloradas (Capítulo 12). Isso não altera o procedimento adotado no modelo relacional tradicional deste capítulo.

#### Etapa 7 — Mapeamento de tipos de relacionamento n-ário

Um relacionamento n-ário envolve n tipos de entidade participantes (ou papéis), com n > 2. Seu mapeamento é semelhante ao dos relacionamentos M:N.

1. Crie uma relação S para representar o relacionamento.
2. Inclua as PKs das relações participantes como FKs de S.
3. Inclua os atributos simples do relacionamento.
4. Determine a PK considerando as restrições de cardinalidade do relacionamento n-ário.

**Regra geral:** se todas as cardinalidades máximas são múltiplas (M, N etc.), a PK normalmente é a combinação das chaves de todos os participantes.

**Exceção:** se a cardinalidade de um participante E for 1, a combinação das chaves dos demais participantes determina E. Assim, a FK correspondente a E pode ser excluída da chave candidata formada pelas demais FKs. Quando houver mais de uma cardinalidade 1, devem-se identificar as chaves candidatas separadamente, sem excluir simultaneamente todas as FKs dos lados 1 de maneira automática (Seção 3.9.2).

**Exemplo — FORNECIMENTO (Figura 9.4):**

```text
FORNECEDOR(Nome_fornecedor, ...)
PROJETO(Nome_projeto, ...)
PECA(Numero_peca, ...)
FORNECIMENTO(Nome_fornecedor, Nome_projeto, Numero_peca, Quantidade)
```

- PK de FORNECIMENTO: (`Nome_fornecedor`, `Nome_projeto`, `Numero_peca`), conforme a Figura 9.4.
- FK `Nome_fornecedor` → FORNECEDOR(`Nome_fornecedor`).
- FK `Nome_projeto` → PROJETO(`Nome_projeto`).
- FK `Numero_peca` → PECA(`Numero_peca`).
- `Quantidade` é atributo do relacionamento ternário.

*Exemplo complementar para a exceção de cardinalidade:* suponha que, para cada par (projeto, peça), exista no máximo um fornecedor. Então (`Nome_projeto`, `Numero_peca`) identifica a instância de FORNECIMENTO. `Nome_fornecedor` continua sendo FK, embora não integre essa chave candidata.

Em notação de dependência funcional, nesse caso:

`{Nome_projeto, Numero_peca} → Nome_fornecedor`

**Atenção:** a cardinalidade 1 em um relacionamento ternário é interpretada em relação a uma combinação fixa dos outros dois participantes. Não significa, isoladamente, que cada entidade desse lado participe de somente uma instância de relacionamento.

Também não se deve substituir automaticamente um relacionamento ternário por três relacionamentos binários: a combinação original pode perder sua semântica e a reconstrução por junções pode produzir associações inexistentes.

---

#### 9.1.2 Discussão e resumo do mapeamento para construções no modelo ER

**Correspondência entre os modelos ER e relacional (Tabela 9.1):**

| Modelo ER | Modelo relacional |
|---|---|
| Tipo de entidade | Relação de entidade |
| Relacionamento 1:1 ou 1:N | Chave estrangeira ou relação de relacionamento |
| Relacionamento M:N | Relação de relacionamento com duas FKs |
| Relacionamento n-ário | Relação de relacionamento com n FKs |
| Atributo simples | Atributo |
| Atributo composto | Conjunto de atributos componentes simples |
| Atributo multivalorado | Relação e chave estrangeira |
| Conjunto de valores | Domínio |
| Atributo-chave | Chave primária ou chave alternativa (secundária, na terminologia da tabela) |

O modelo ER representa os tipos de relacionamento explicitamente no diagrama. No modelo relacional, as associações são representadas principalmente por valores correspondentes entre uma FK e uma chave referenciada de outra relação (ou da própria relação, no caso recursivo).

#### Recuperação dos relacionamentos por junções

A **EQUIJUNÇÃO** (*equijoin*) combina tuplas de relações mediante uma condição de igualdade entre atributos. A **JUNÇÃO NATURAL** pode ser usada quando os atributos correspondentes possuem nomes compatíveis e são exatamente aqueles pelos quais se deseja juntar as relações.

| Representação do relacionamento | Número típico de junções para recuperar todos os participantes |
|---|---:|
| 1:1 ou 1:N por FK | 1 |
| 1:1 por relação combinada | 0 |
| Relacionamento binário por referência cruzada | 2 |
| Relacionamento n-ário por relação própria | n |

Essas contagens pressupõem a recuperação dos atributos de todos os participantes e da relação de relacionamento, quando houver. Consultas que precisem de menos atributos podem exigir menos junções.

**Exemplo — recuperar o nome do funcionário, o nome do projeto e as horas trabalhadas:**

1. Junte FUNCIONARIO e TRABALHA_EM por `FUNCIONARIO.Cpf = TRABALHA_EM.Cpf_funcionario`.
2. Junte o resultado com PROJETO por `TRABALHA_EM.Numero_projeto = PROJETO.Numero_projeto`.
3. Projete os atributos desejados.

Representação complementar em SQL:

```sql
SELECT F.Primeiro_nome, F.Nome_meio, F.Ultimo_nome,
       P.Nome_projeto, T.Horas
FROM FUNCIONARIO AS F
JOIN TRABALHA_EM AS T
    ON F.Cpf = T.Cpf_funcionario
JOIN PROJETO AS P
    ON T.Numero_projeto = P.Numero_projeto;
```

**Dados espúrios (falsos):** uma junção realizada por atributos que não representam a associação pretendida pode produzir combinações sem significado para o problema. O capítulo exemplifica uma junção entre PROJETO e LOCALIZACOES_DEPARTAMENTO pela igualdade `Local = Local_projeto`: a igualdade das localizações não implica que o departamento controle o projeto. Para recuperar o departamento controlador, deve-se utilizar `Numero_departamento`.

#### Atributos multivalorados e limitações do modelo relacional básico

Ao juntar DEPARTAMENTO e LOCALIZACOES_DEPARTAMENTO por `Numero_departamento`, os atributos do departamento são repetidos para cada uma de suas localizações.

A álgebra relacional básica não possui uma operação **ANINHAR** ou **COMPRIMIR** capaz de reunir essas localizações em uma coleção dentro de uma única tupla, como na representação ilustrativa apresentada no capítulo:

```text
<1, {São Paulo}>
<4, {Mauá}>
<5, {Santo André, Itu, São Paulo}>
```

Essa limitação decorre da estrutura plana do modelo relacional tradicional. Modelos de objetos e sistemas objeto-relacionais podem admitir atributos com valores estruturados ou vetores (Capítulo 12).

---

### 9.2 Mapeando construções do modelo EER para relações

As etapas 8 e 9 complementam o algoritmo anterior para representar conceitos do EER, especialmente especialização, generalização, subclasses compartilhadas (herança múltipla) e categorias (tipos de união).

#### 9.2.1 Mapeamento da especialização ou generalização

- **Superclasse**: tipo de entidade mais geral, cujos atributos e identidade são herdados pelas subclasses.
- **Subclasse**: conjunto de entidades da superclasse que possui propriedades ou papéis mais específicos.
- **Especialização**: processo de identificação de subclasses a partir de uma superclasse.
- **Generalização**: processo de identificação de uma superclasse comum a tipos de entidade mais específicos.

**Restrições relevantes:**

| Restrição | Significado |
|---|---|
| Total | Toda entidade da superclasse pertence a pelo menos uma subclasse |
| Parcial | Uma entidade da superclasse pode não pertencer a nenhuma subclasse |
| Disjunta | Uma entidade da superclasse pertence a, no máximo, uma das subclasses |
| Sobreposta | Uma entidade da superclasse pode pertencer a mais de uma subclasse |

Totalidade/parcialidade e disjunção/sobreposição são dimensões independentes. A mesma especialização pode ser, por exemplo, total e sobreposta, ou parcial e disjunta.

#### Etapa 8 — Opções para mapeamento da especialização ou generalização

Considere uma superclasse C com m subclasses S₁, S₂, ..., Sₘ. A superclasse possui atributos `{ch, a₁, ..., aₙ}`, em que `ch` é sua chave primária. O livro utiliza `Atrs(R)` para o conjunto de atributos de R e `ChP(R)` para sua chave primária.

Existem quatro opções de mapeamento. As opções 8A e 8B são chamadas **opções de relações múltiplas**; 8C e 8D são **opções de relação única**.

**Opção 8A — Múltiplas relações: superclasse e subclasses**

Crie uma relação L para a superclasse C, contendo seus atributos. Para cada subclasse Sᵢ, crie uma relação Lᵢ com os atributos específicos da subclasse e a PK herdada da superclasse.

- `Atrs(L) = {ch, a₁, ..., aₙ}` e `ChP(L) = ch`.
- `Atrs(Lᵢ) = {ch} ∪ {atributos específicos de Sᵢ}` e `ChP(Lᵢ) = ch`.
- Em cada Lᵢ, `ch` é simultaneamente PK e FK para L.

A restrição de inclusão expressa no livro é:

$$
\pi_{ch}(L_i) \subseteq \pi_{ch}(L)
$$

Toda chave existente em uma subclasse deve existir também na superclasse. O símbolo π representa a projeção da álgebra relacional.

**Exemplo — Figura 9.5(a):**

```text
FUNCIONARIO(Cpf, Primeiro_nome, Nome_meio, Ultimo_nome,
            Data_nascimento, Endereco, Tipo_emprego)
SECRETARIA(Cpf, Velocidade_digitacao)
TECNICO(Cpf, Grau_tecnico)
ENGENHEIRO(Cpf, Tipo_engenheiro)
```

Todas as relações possuem `Cpf` como PK. Nas três subclasses, `Cpf` também é FK para FUNCIONARIO(`Cpf`). Para recuperar os atributos gerais e específicos de um engenheiro, junte ENGENHEIRO e FUNCIONARIO pelo CPF.

- **Aplicabilidade:** qualquer especialização — total ou parcial, disjunta ou sobreposta.
- **Vantagens:** evita repetir atributos herdados em várias relações; permite entidades exclusivas da superclasse; representa naturalmente a identidade compartilhada entre subclasses.
- **Desvantagens:** recuperar a descrição completa de uma subclasse normalmente exige junção.
- **Atenção:** a FK garante a inclusão na superclasse, mas não garante sozinha disjunção ou totalidade; essas restrições devem ser impostas separadamente quando necessárias. Se houver um discriminador como `Tipo_emprego`, ele deve permanecer coerente com a presença nas relações das subclasses.

**Opção 8B — Múltiplas relações: apenas relações de subclasse**

Não crie uma relação independente para C. Cada relação de subclasse inclui seus atributos específicos e todos os atributos herdados da superclasse.

- `Atrs(Lᵢ) = {atributos específicos de Sᵢ} ∪ {ch, a₁, ..., aₙ}`.
- `ChP(Lᵢ) = ch`.

**Exemplo — Figura 9.5(b):**

```text
CARRO(Cod_veiculo, Placa, Preco, Velocidade_maxima, Numero_passageiros)
CAMINHAO(Cod_veiculo, Placa, Preco, Numero_eixos, Capacidade_peso)
```

A PK das duas relações é `Cod_veiculo`. Os atributos gerais de VEICULO estão armazenados em CARRO e CAMINHAO.

- **Condição obrigatória:** especialização total. Se for parcial, uma entidade que não pertença a nenhuma subclasse não terá onde ser armazenada.
- **Condição recomendada:** especialização disjunta. Se for sobreposta, uma mesma entidade poderá ter seus dados gerais duplicados em várias relações.
- **Vantagem:** consultar uma subclasse não exige junção com a superclasse.
- **Desvantagens:** consultar uma entidade arbitrária da superclasse exige pesquisar as relações das subclasses; pode haver redundância e inconsistência se a especialização for sobreposta.

Para recuperar os atributos comuns de todas as entidades, podem-se projetar os atributos herdados e uni-los. O livro também menciona a **UNIÃO EXTERNA** ou a **JUNÇÃO EXTERNA COMPLETA** para reconstruir uma visão que inclua atributos específicos das diversas subclasses (Seção 8.4). Uma união comum diretamente sobre relações com atributos diferentes não é válida sem compatibilização dos esquemas.

**Opção 8C — Relação única com um atributo de tipo**

Crie uma única relação L que reúna os atributos da superclasse, os atributos específicos de todas as subclasses e um atributo de tipo t (*discriminador*), que indica a qual subclasse pertence cada tupla.

- `Atrs(L) = {ch, a₁, ..., aₙ} ∪ {atributos de S₁} ∪ ... ∪ {atributos de Sₘ} ∪ {t}`.
- `ChP(L) = ch`.

O domínio de t pode ser representado por `{1, 2, ..., m}` ou por rótulos equivalentes. Na especialização parcial, t pode admitir NULL ou um valor explícito que indique ausência de subclasse. Na especialização definida por atributo, o atributo definidor pode exercer a função de t, sem necessidade de outro discriminador.

**Exemplo — Figura 9.5(c):**

```text
FUNCIONARIO(Cpf, Primeiro_nome, Nome_meio, Ultimo_nome,
            Data_nascimento, Endereco, Tipo_emprego,
            Velocidade_digitacao, Grau_tecnico, Tipo_engenheiro)
```

- PK: `Cpf`.
- Discriminador: `Tipo_emprego`.
- `Velocidade_digitacao` aplica-se a SECRETARIA; `Grau_tecnico` a TECNICO; `Tipo_engenheiro` a ENGENHEIRO.

*Exemplo complementar (somente atributos relevantes):*

| Cpf | Tipo_emprego | Velocidade_digitacao | Grau_tecnico | Tipo_engenheiro |
|---|---|---:|---|---|
| 001 | SECRETARIA | 80 | NULL | NULL |
| 002 | TECNICO | NULL | Eletrônica | NULL |
| 003 | ENGENHEIRO | NULL | NULL | Civil |

- **Aplicabilidade:** subclasses disjuntas, totais ou parciais.
- **Vantagem:** elimina junções entre superclasse e subclasses e permite identificar a subclasse consultando o discriminador.
- **Desvantagem:** pode gerar muitos valores NULL quando as subclasses têm numerosos atributos específicos.
- **Restrição:** um único discriminador com um valor por entidade não representa naturalmente a pertinência simultânea a várias subclasses.

**Opção 8D — Relação única com atributos de múltiplos tipos**

Crie uma única relação L com os atributos gerais e específicos e m atributos booleanos `t₁, ..., tₘ`, um para cada subclasse. Cada campo indica se a entidade pertence à subclasse correspondente.

- `Atrs(L) = {ch, a₁, ..., aₙ} ∪ {atributos de S₁} ∪ ... ∪ {atributos de Sₘ} ∪ {t₁, ..., tₘ}`.
- `ChP(L) = ch`.
- Cada `tᵢ` tem domínio `{sim, não}` (ou verdadeiro/falso).

**Exemplo — Figura 9.5(d):**

```text
PECA(Numero_peca, Descricao, Tipo_fabricada, Numero_desenho,
     Data_fabricacao, Numero_lote, Tipo_comprada,
     Nome_fornecedor, Preco)
```

- PK: `Numero_peca`.
- `Tipo_fabricada` e `Tipo_comprada` são indicadores booleanos.
- Os atributos específicos de uma peça fabricada são `Numero_desenho`, `Data_fabricacao` e `Numero_lote`.
- Os atributos específicos de uma peça comprada são `Nome_fornecedor` e `Preco`.

*Exemplo complementar de pertinência:*

| Tipo_fabricada | Tipo_comprada | Interpretação |
|---|---|---|
| sim | não | Apenas fabricada |
| não | sim | Apenas comprada |
| sim | sim | Fabricada e comprada |
| não | não | Nenhuma das subclasses (somente se parcial) |

- **Aplicabilidade:** especializações sobrepostas; também pode representar especializações disjuntas.
- **Vantagem:** representa múltiplas pertinências sem junções.
- **Desvantagens:** pode exigir muitos indicadores e armazenar muitos atributos inaplicáveis como NULL.
- **Restrições complementares:** em uma especialização total, pelo menos um indicador deve ser verdadeiro; se disjunta, no máximo um indicador pode ser verdadeiro. Os atributos específicos devem ser coerentes com os indicadores.

#### Comparação entre as quatro opções de mapeamento

| Opção | Estrutura | Parcial | Total | Disjunta | Sobreposta |
|---|---|---|---|---|---|
| 8A | Superclasse + m subclasses | Sim | Sim | Sim | Sim |
| 8B | m subclasses, sem superclasse | Não | Sim | Sim | Possível, mas com redundância |
| 8C | Uma relação, um discriminador | Sim | Sim | Sim | Não |
| 8D | Uma relação, m indicadores | Sim | Sim | Sim | Sim |

| Opção | Principal benefício | Principal custo |
|---|---|---|
| 8A | Centraliza atributos e identidade herdados | Junções para obter dados completos |
| 8B | Atributos gerais e específicos juntos por subclasse | Consultas globais e eventual redundância |
| 8C | Simplicidade e ausência de junções de herança | NULLs; limitada a subclasses disjuntas |
| 8D | Pertinência simultânea a subclasses | NULLs e controle dos indicadores |

Se as subclasses possuírem poucos atributos específicos, as opções 8C e 8D podem ser mais convenientes, evitando junções. Quando possuem muitos atributos específicos, uma única relação pode gerar grande quantidade de NULLs. A escolha deve considerar as restrições conceituais, a redundância, as consultas esperadas e a manutenção da integridade.

**Observação complementar sobre SQL:** nenhuma das opções deve ser confundida com a mera criação de tabelas. As regras de especialização precisam permanecer verdadeiras no banco de dados. Discriminadores e indicadores podem ser acompanhados de `CHECK` e `NOT NULL`; restrições que dependem de várias relações podem exigir mecanismos adicionais, conforme o SGBD.

#### Mapeamento de hierarquias e reticulados de especialização

Uma hierarquia possui níveis sucessivos de especialização; um reticulado permite que uma subclasse tenha mais de uma superclasse. Não é necessário empregar a mesma opção de mapeamento em todos os níveis.

**Exemplo — Figura 9.6 (mapeamento do reticulado da Figura 4.7):**

```text
PESSOA(Cpf, Nome, Data_nascimento, Sexo, Endereco)
FUNCIONARIO(Cpf, Salario, Tipo_funcionario, Cargo, Pontuacao,
            Porcentagem_tempo, Tipo_colaborador_pesquisa,
            Tipo_colaborador_ensino, Projeto, Disciplina)
EX_ALUNO(Cpf)
TITULOS_EX_ALUNO(Cpf, Ano, Titulos, Curso_titulo)
ALUNO(Cpf, Curso, Tipo_posgraduacao, Tipo_graduacao,
      Titulo_programa, Tipo_aluno, Tipo_aluno_colaborador)
```

- A opção 8A foi utilizada para representar PESSOA e as subclasses FUNCIONARIO, EX_ALUNO e ALUNO. `Cpf` é a PK de cada uma dessas relações e, nas subclasses, também é FK para PESSOA.
- A opção 8C foi utilizada em FUNCIONARIO para ADMINISTRATIVO, DOCENTE e ALUNO_COLABORADOR, por meio de `Tipo_funcionario`.
- A opção 8D foi utilizada para COLABORADOR_PESQUISA e COLABORADOR_ENSINO, com os campos `Tipo_colaborador_pesquisa` e `Tipo_colaborador_ensino` em FUNCIONARIO.
- A opção 8D também aparece em ALUNO com `Tipo_aluno_colaborador`, `Tipo_posgraduacao` e `Tipo_graduacao`, representando as pertinências correspondentes.
- TITULOS_EX_ALUNO representa os títulos de EX_ALUNO em uma relação separada. Conforme a figura, a PK é (`Cpf`, `Ano`, `Titulos`), e `Cpf` referencia EX_ALUNO.

Os campos iniciados por `Tipo` no exemplo são campos de tipo (discriminadores ou indicadores de pertinência). As escolhas de mapeamento podem ser combinadas para adequar partes diferentes do reticulado às respectivas restrições.

#### 9.2.2 Mapeamento de subclasses compartilhadas (herança múltipla)

Uma **subclasse compartilhada** é uma subclasse de duas ou mais superclasses. Isso representa **herança múltipla**: cada entidade da subclasse compartilhada deve pertencer a todas as suas superclasses e herda suas propriedades.

Para uma subclasse compartilhada S de C₁ e C₂:

`S ⊆ C₁ ∩ C₂`

O capítulo destaca que essas classes devem possuir o mesmo atributo-chave, representando a mesma identidade. Quando as classes possuem chaves distintas e correspondem a diferentes tipos de entidade, a construção tratada na seção seguinte é a categoria (tipo de união), e não a simples utilização de uma mesma chave herdada.

**Exemplo — GERENTE_ENGENHEIRO (Figura 4.6):** um gerente engenheiro pertence simultaneamente a GERENTE e ENGENHEIRO.

*Representação complementar pela opção 8A, considerando uma chave comum `Cpf`:*

```text
FUNCIONARIO(Cpf, ...)
GERENTE(Cpf, ...)
ENGENHEIRO(Cpf, ...)
GERENTE_ENGENHEIRO(Cpf, ...)
```

- `Cpf` é PK de todas as relações.
- Em GERENTE e ENGENHEIRO, `Cpf` referencia FUNCIONARIO.
- Em GERENTE_ENGENHEIRO, o mesmo `Cpf` é FK tanto para GERENTE quanto para ENGENHEIRO.

A dupla referência assegura que uma tupla da subclasse compartilhada corresponda a uma entidade presente nas duas superclasses. A inclusão não é necessariamente igualdade: uma pessoa pode pertencer às duas classes sem integrar uma subclasse compartilhada explicitamente definida, caso sua definição imponha condições adicionais.

As opções 8A–8D podem ser aplicadas a subclasses compartilhadas, observadas as restrições de aplicabilidade da etapa 8. A Figura 9.6 utiliza as opções 8C e 8D para ALUNO_COLABORADOR em FUNCIONARIO e ALUNO, respectivamente.

**Diferença entre sobreposição e herança múltipla:**

- **Sobreposição**: permite que uma entidade da superclasse pertença simultaneamente a diversas subclasses de uma especialização.
- **Herança múltipla**: uma subclasse específica possui mais de uma superclasse e seus membros devem pertencer a todas elas.

Uma especialização sobreposta pode permitir que um funcionário seja gerente e engenheiro sem que exista uma subclasse GERENTE_ENGENHEIRO. A criação dessa subclasse torna explícita a classificação comum e permite associar a ela propriedades ou relacionamentos específicos.

#### 9.2.3 Mapeamento de categorias (tipos de união)

Uma **categoria**, ou **tipo de união** (*union type*), é uma subclasse da união de duas ou mais superclasses, que podem representar tipos de entidade diferentes e possuir atributos-chave distintos.

Para uma categoria K definida a partir de C₁, C₂, ..., Cₘ:

`K ⊆ C₁ ∪ C₂ ∪ ... ∪ Cₘ`

Uma entidade pertencente à categoria deve ser proveniente de pelo menos uma das superclasses definidoras. Não precisa pertencer simultaneamente a todas elas.

**Exemplo:** PROPRIETARIO é uma categoria formada a partir de PESSOA, BANCO e EMPRESA (Figura 4.8). Um proprietário pode ser uma pessoa, um banco ou uma empresa. As chaves originais desses tipos de entidade podem ser diferentes.

#### Etapa 9 — Mapeamento de tipos de união (categorias)

**Caso 1 — Superclasses com chaves diferentes**

1. Crie uma relação R para representar a categoria.
2. Defina uma nova chave identificadora, chamada **chave substituta** (*surrogate key*), como PK de R.
3. Inclua os atributos próprios da categoria em R, se existirem.
4. Inclua a chave substituta como FK em cada relação correspondente a uma superclasse da categoria.
5. Quando uma entidade não pertencer à categoria, sua FK para R poderá ser NULL.
6. Recomenda-se adicionar um atributo de tipo à relação da categoria, indicando a superclasse à qual pertence a entidade representada.

**Exemplo — PROPRIETARIO (Figura 9.7):**

```text
PESSOA(Cpf, Num_carteira_motorista, Nome, Endereco, Cod_proprietario)
BANCO(Nome_banco, Endereco_banco, Cod_proprietario)
EMPRESA(Nome_empresa, Endereco_empresa, Cod_proprietario)
PROPRIETARIO(Cod_proprietario)
```

| Relação | PK | FK |
|---|---|---|
| PESSOA | `Cpf` | `Cod_proprietario` → PROPRIETARIO |
| BANCO | `Nome_banco` | `Cod_proprietario` → PROPRIETARIO |
| EMPRESA | `Nome_empresa` | `Cod_proprietario` → PROPRIETARIO |
| PROPRIETARIO | `Cod_proprietario` | — |

A direção das FKs é importante: a chave substituta de PROPRIETARIO é propagada para as relações das superclasses, preservando as chaves originais de cada uma delas.

O atributo de tipo recomendado pelo livro não está desenhado na Figura 9.7. Uma possível representação, seguindo a recomendação, é:

```text
PROPRIETARIO(Cod_proprietario, Tipo_proprietario)
```

O domínio de `Tipo_proprietario` pode conter `PESSOA`, `BANCO` e `EMPRESA`.

*Exemplo complementar de correspondência:*

| Cod_proprietario | Tipo_proprietario | Chave original correspondente (em outra relação) |
|---:|---|---|
| 1 | PESSOA | Cpf = 001 |
| 2 | BANCO | Nome_banco = Banco A |
| 3 | EMPRESA | Nome_empresa = Empresa B |

**Observação complementar sobre integridade:** a FK isoladamente não impede que duas pessoas diferentes recebam o mesmo código de proprietário nem que um código seja associado a tipos incompatíveis com seu discriminador. Para uma categoria como PROPRIETARIO, em que cada membro corresponde a uma única entidade de origem, é necessário manter a unicidade da referência não nula dentro de cada superclasse e garantir a correspondência com o tipo indicado, além de evitar proprietários sem origem. Essas regras podem exigir restrições entre relações.

**Caso 2 — Superclasses com a mesma chave**

Quando as superclasses já compartilham uma chave adequada para identificar as entidades da categoria, não é necessário criar uma chave substituta.

**Exemplo — VEICULO_REGISTRADO (Figura 9.7):**

```text
VEICULO_REGISTRADO(Cod_veiculo, Placa)
CARRO(Cod_veiculo, Estilo, Marca_carro, Modelo_carro, Ano_carro)
CAMINHAO(Cod_veiculo, Marca_caminhao, Modelo_caminhao,
         Capacidade_peso, Ano_caminhao)
E_DONO(Cod_proprietario, Cod_veiculo, Data_compra, Alienado_ou_regular)
```

A Figura 9.7 representa a categoria VEICULO_REGISTRADO com `Cod_veiculo` como PK comum a CARRO e CAMINHAO. As setas indicam as referências de CARRO e CAMINHAO para VEICULO_REGISTRADO. O relacionamento É_DONO possui PK composta (`Cod_proprietario`, `Cod_veiculo`) e FKs para PROPRIETARIO e VEICULO_REGISTRADO.

**Atenção:** a representação da figura deve ser interpretada em conjunto com as restrições conceituais da categoria (Figura 4.8). Se uma categoria fosse parcial e suas superclasses contivessem veículos não registrados, uma FK obrigatória que também fosse PK nas superclasses não permitiria essas entidades; seria necessário adaptar o mapeamento para preservar a participação parcial. Não se deve assumir que possuir uma chave de mesmo nome é suficiente: ela precisa identificar adequadamente os membros no domínio da união.

#### Diferenças fundamentais entre especialização, subclasse compartilhada e categoria

| Construção | Semântica | Exemplo |
|---|---|---|
| Especialização | Cada subclasse é subconjunto de uma superclasse | ENGENHEIRO ⊆ FUNCIONARIO |
| Sobreposição | Uma entidade pode pertencer a várias subclasses da mesma especialização | Funcionário que é gerente e engenheiro |
| Subclasse compartilhada | Subconjunto da interseção de várias superclasses | GERENTE_ENGENHEIRO ⊆ GERENTE ∩ ENGENHEIRO |
| Categoria | Subconjunto da união de várias superclasses | PROPRIETARIO ⊆ PESSOA ∪ BANCO ∪ EMPRESA |

**Diferença fundamental:** a herança múltipla exige a pertinência a todas as superclasses da subclasse compartilhada. A categoria representa a pertinência à união e permite que uma entidade seja proveniente de apenas uma superclasse. A necessidade de chave substituta é uma questão de implementação do mapeamento, não a definição matemática da categoria.

---

### 9.3 Resumo do capítulo — lista de checagem final

Confira se você sabe explicar e aplicar, sem consultar o material:

- A diferença entre projeto conceitual e projeto lógico e a finalidade do mapeamento ER/EER para relacional.
- Etapa 1: tipos de entidade fortes, decomposição de atributos compostos e preservação de chaves alternativas.
- Etapa 2: entidades fracas, chave parcial, dependência de existência, FKs compostas e ordem de mapeamento de proprietários.
- Etapa 3: as três técnicas de mapeamento 1:1 e a importância de participação total e unicidade.
-  Etapa 4: a FK no lado N de um relacionamento 1:N e o caso recursivo.
- Etapa 5: a necessidade de uma relação de relacionamento para M:N e a composição de sua PK.
- Etapa 6: a relação para atributos multivalorados, inclusive os compostos.
- Etapa 7: relacionamentos n-ários e interpretação da cardinalidade 1 com os demais participantes fixos.
- As situações em que `ON UPDATE CASCADE` e `ON DELETE CASCADE` são recomendados.
- Como recuperar associações mediante EQUIJUNÇÃO e evitar junções que produzam dados espúrios.
- Etapa 8: as quatro opções 8A, 8B, 8C e 8D, suas restrições, vantagens e desvantagens.
- A possibilidade de combinar opções de mapeamento em hierarquias e reticulados.
- A diferença entre sobreposição, herança múltipla e categoria.
- Etapa 9: categorias com chaves iguais ou diferentes, chave substituta e discriminador de origem.
- Quais restrições conceituais são representadas por PK, FK, UNIQUE e NOT NULL e quais exigem mecanismos adicionais.

