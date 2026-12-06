# Perguntas de revisão

**9.1 (a) Discuta as correspondências entre as construções do modelo ER e as construções do modelo relacional. Mostre como cada construção do modelo ER pode ser mapeada para o modelo relacional e discuta quaisquer mapeamentos alternativos.**

| Construção | Mapeamento principal | Alternativas e observações |
| --- | --- | --- |
| Entidade forte | Relação própria, com uma das chaves candidatas como PK. | Preservar as demais chaves candidatas por meio de restrições de unicidade (`UNIQUE`). |
| Entidade fraca | Relação própria, cuja PK é formada pelas chaves das entidades proprietárias e pela chave parcial da entidade fraca. | Mapear primeiro as entidades proprietárias. A exclusão em cascata (`ON DELETE CASCADE`) pode preservar a dependência de existência. |
| Relacionamento binário 1:1 | FK com restrição de unicidade em uma das relações participantes, preferencialmente naquela com participação total. | Relação combinada, caso ambas as participações sejam totais, ou relação de referência cruzada com duas FKs únicas. <br><br>Os atributos do relacionamento acompanham sua representação. Se um relacionamento 1:1 for representado por uma FK, seus atributos serão incluídos na relação que recebe essa FK. Se for representado por uma relação própria, seus atributos serão incluídos nessa relação. |
| Relacionamento binário 1:N | FK na relação do lado N, referenciando a relação do lado 1. | Relação própria para o relacionamento, cuja PK corresponde à FK do lado N. <br><br>Os atributos do relacionamento acompanham sua representação. Se um relacionamento 1:N for representado por uma FK, seus atributos serão incluídos na relação que recebe essa FK. Se for representado por uma relação própria, seus atributos serão incluídos nessa relação. |
| Relacionamento binário M:N | Relação própria para o relacionamento, com as duas FKs formando a PK. | Não há uma alternativa geral que dispense a criação de uma relação própria no modelo relacional tradicional. |
| Relacionamento n-ário | Relação própria para o relacionamento, com n FKs. | Determinar a PK de acordo com as cardinalidades. As chaves dos participantes com cardinalidade 1 podem não integrar uma chave candidata. |
| Atributo simples | Atributo da relação. | — |
| Atributo composto | Atributos correspondentes aos seus componentes simples. | — |
| Atributo multivalorado | Relação própria com a FK da entidade proprietária e os atributos correspondentes ao valor. | Extensões do modelo podem admitir vetores, mas essa não é a forma de mapeamento do modelo relacional tradicional. |
| Atributo derivado | Em geral, calculado a partir de outros dados. | No exemplo EMPRESA, o atributo `Numero_de_funcionarios` não é armazenado. |
| Conjunto de valores | Domínio do atributo. | — |

**(b) Discuta as opções para mapear as construções do modelo EER para relações e as condições sob as quais cada opção poderia ser utilizada.**

Mapeamento da especialização ou generalização

*Opção 8A — Múltiplas relações: superclasse e subclasses*

Crie uma relação L para a superclasse C, contendo seus atributos. Para cada subclasse Sᵢ, crie uma relação Lᵢ com os atributos específicos da subclasse e a PK herdada da superclasse. Essa opção pode ser aplicada a qualquer especialização: total ou parcial, disjunta ou sobreposta.

*Opção 8B — Múltiplas relações: apenas relações de subclasses*

Não crie uma relação independente para C. Cada relação de subclasse inclui seus atributos específicos e todos os atributos herdados da superclasse. Essa opção exige uma especialização total e é recomendada para especializações disjuntas.

*Opção 8C — Relação única com um atributo de tipo*

Crie uma única relação L que reúna os atributos da superclasse, os atributos específicos de todas as subclasses e um atributo de tipo t (discriminador), que indica a qual subclasse cada tupla pertence. Essa opção é utilizada em especializações disjuntas, sejam elas totais ou parciais.

*Opção 8D — Relação única com múltiplos atributos de tipo*

Crie uma única relação L que reúna os atributos da superclasse, os atributos específicos de todas as subclasses e os atributos de tipo tᵢ, com domínio {sim, não}. Essa opção é utilizada em especializações sobrepostas, mas também pode representar especializações disjuntas.

Para **subclasses compartilhadas**, podem-se aplicar essas opções, respeitando suas condições e a identidade comum herdada. Na opção 8A, uma subclasse compartilhada possui uma PK que também referencia as diferentes superclasses por meio de FKs.

Para **categorias**, a etapa 9 distingue dois casos:

- Superclasses com chaves diferentes: criar uma relação para a categoria com uma <u>chave substituta</u>, propagá-la como FK para as superclasses e, preferencialmente, incluir um atributo de tipo.
- Superclasses com a mesma chave: utilizar a chave comum quando ela for adequada para identificar os membros da categoria, sem introduzir uma chave substituta desnecessária.

# Exercícios

**9.2 Mapeie o esquema de banco de dados UNIVERSIDADE, mostrado na Figura 3.20, para um esquema de banco de dados relacional.**

![[Modelo_Relacional_Universidade.svg]]

**9.3 Tente mapear o esquema relacional da Figura 6.6 para um esquema ER. Isso faz parte de um processo conhecido como engenharia reversa, em que um esquema conceitual é criado a partir de um banco de dados já implementado. Indique quaisquer suposições que você fizer.**

![[Diagrama_Biblioteca_Engenharia_Reversa.svg]]

**9.4 A Figura 9.8 mostra um esquema ER para um banco de dados que pode ser usado para registrar navios de transporte e seus locais para autoridades marítimas. Mapeie esse esquema para um esquema relacional e especifique todas as chaves primárias e estrangeiras.**

![[Modelo_Relacional_Registro_Navio_Transporte.svg]]

**9.5 Mapeie o esquema ER BANCO do Exercício 3.23 (mostrado na Figura 3.22) para um esquema relacional. Especifique todas as chaves primárias e estrangeiras. Repita o procedimento para o esquema COMPANHIA_AEREA (Figura 3.21) do Exercício 3.19 e para os demais esquemas dos exercícios 3.16 a 3.24.**

![[Modelo_Relacional_Sistema_Bancario.svg]]

![[Modelo_Relacional_Companhia_Aerea.svg]]

![[Modelo_Relacional_Empresa.svg]]

![[Modelo_Relacional_Sistema_de_Suprimentos.svg]]

**9.6 Mapeie os diagramas EER das Figuras 4.9 e 4.12 para esquemas relacionais. Justifique sua escolha das opções de mapeamento.**

![[Modelo_Relacional_Universidade_de_EER.svg]]

![[Modelo_Relacional_Pequeno_Aeroporto_de_EER.svg]]

**9.7 É possível mapear com sucesso um tipo de relacionamento binário M:N sem exigir uma nova relação? Por quê?**

Não, pois, em um relacionamento M:N, várias instâncias de uma entidade podem estar associadas a várias instâncias da outra. A inclusão de uma única FK em uma das relações permitiria registrar apenas uma associação por tupla dessa relação.

**9.8 Considere o diagrama EER da Figura 9.9 para um revendedor de automóveis. Mapeie o esquema EER para um conjunto de relações. Para a generalização de VEICULO em CARRO, CAMINHAO e UTILITARIO, considere as quatro opções apresentadas na Seção 9.2.1 e mostre o projeto do esquema relacional correspondente a cada uma delas.**

![[Modelo_Relacional_Revendedor_Automoveis_de_EER.svg]]

**9.9 Usando os atributos que você forneceu para o diagrama EER do Exercício 4.27, mapeie o esquema completo para um conjunto de relações. Escolha uma opção apropriada entre 8A e 8D, apresentadas na Seção 9.2.1, para realizar o mapeamento das generalizações e justifique sua escolha.**

![[Modelo_Relacional_Sistema_Computadores_de_EER.svg]]

# Exercícios de laboratório

**9.10 Considere o projeto ER para o banco de dados UNIVERSIDADE, modelado com uma ferramenta como ERwin ou Rational Rose no Exercício de Laboratório 3.31. Utilizando o recurso de geração de esquemas SQL da ferramenta de modelagem, gere o esquema SQL para um banco de dados Oracle.**

```sql
-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-12-06 12:30:18 BRT
--   site:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE ALUNO 
    ( 
     Matricula        VARCHAR2 (20 CHAR)  NOT NULL , 
     Primeiro_nome    VARCHAR2 (80 CHAR) , 
     Nome_meio        VARCHAR2 (80 CHAR) , 
     Ultimo_nome      VARCHAR2 (80 CHAR) , 
     Data_nascimento  DATE , 
     Endereco         VARCHAR2 (300 CHAR) , 
     Telefone_aluno   VARCHAR2 (25 CHAR) , 
     Curso            VARCHAR2 (150 CHAR) , 
     Cod_departamento NUMBER (10) 
    ) 
    LOGGING 
;

ALTER TABLE ALUNO 
    ADD CONSTRAINT ALUNO_PK PRIMARY KEY ( Matricula ) ;

CREATE TABLE CURSA 
    ( 
     Matricula VARCHAR2 (20 CHAR)  NOT NULL , 
     Cod_turma NUMBER (10)  NOT NULL , 
     Nota      NUMBER (5,2) 
    ) 
    LOGGING 
;

ALTER TABLE CURSA 
    ADD CONSTRAINT CURSA_PK PRIMARY KEY ( Matricula, Cod_turma ) ;

CREATE TABLE DEPARTAMENTO 
    ( 
     Cod_departamento      NUMBER (10)  NOT NULL , 
     Nome_departamento     VARCHAR2 (150 CHAR)  NOT NULL , 
     Telefone_departamento VARCHAR2 (25 CHAR) , 
     Sala_departamento     VARCHAR2 (30 CHAR) , 
     Nome_faculdade        VARCHAR2 (150 CHAR)  NOT NULL , 
     Cod_diretor           NUMBER (10)  NOT NULL , 
     Data_inicio           DATE 
    ) 
    LOGGING 
;

ALTER TABLE DEPARTAMENTO 
    ADD CONSTRAINT DEPARTAMENTO_PK PRIMARY KEY ( Cod_departamento ) ;

ALTER TABLE DEPARTAMENTO 
    ADD CONSTRAINT DEPARTAMENTO_DIRETOR_UK UNIQUE ( Cod_diretor ) ;

ALTER TABLE DEPARTAMENTO 
    ADD CONSTRAINT DEPARTAMENTO_NOME_UK UNIQUE ( Nome_departamento ) ;

CREATE TABLE DISCIPLINA 
    ( 
     Cod_disciplina   NUMBER (10)  NOT NULL , 
     Nome_disciplina  VARCHAR2 (150 CHAR)  NOT NULL , 
     Descricao        VARCHAR2 (1000 CHAR) , 
     Creditos         NUMBER (4) , 
     Nivel            VARCHAR2 (50 CHAR) , 
     Cod_departamento NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE DISCIPLINA 
    ADD CONSTRAINT DISCIPLINA_PK PRIMARY KEY ( Cod_disciplina ) ;

ALTER TABLE DISCIPLINA 
    ADD CONSTRAINT DISCIPLINA_NOME_UK UNIQUE ( Nome_disciplina ) ;

CREATE TABLE FACULDADE 
    ( 
     Nome_faculdade     VARCHAR2 (150 CHAR)  NOT NULL , 
     Telefone_faculdade VARCHAR2 (25 CHAR) , 
     Sala_faculdade     VARCHAR2 (30 CHAR) , 
     Cod_reitor         NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE FACULDADE 
    ADD CONSTRAINT FACULDADE_PK PRIMARY KEY ( Nome_faculdade ) ;

ALTER TABLE FACULDADE 
    ADD CONSTRAINT FACULDADE_REITOR_UK UNIQUE ( Cod_reitor ) ;

CREATE TABLE PROFESSOR 
    ( 
     Cod_professor      NUMBER (10)  NOT NULL , 
     Nome_professor     VARCHAR2 (150 CHAR) , 
     Pontuacao          NUMBER (12,2) , 
     Sala_professor     VARCHAR2 (30 CHAR) , 
     Telefone_professor VARCHAR2 (25 CHAR) , 
     Cod_departamento   NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE PROFESSOR 
    ADD CONSTRAINT PROFESSOR_PK PRIMARY KEY ( Cod_professor ) ;

CREATE TABLE TURMA 
    ( 
     Cod_turma       NUMBER (10)  NOT NULL , 
     Numero_turma    NUMBER (10) , 
     Numero_sala     VARCHAR2 (30 CHAR) , 
     Predio          VARCHAR2 (100 CHAR) , 
     Ano             NUMBER (4) , 
     Horario_semanal VARCHAR2 (200 CHAR) , 
     Cod_disciplina  NUMBER (10)  NOT NULL , 
     Cod_professor   NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE TURMA 
    ADD CONSTRAINT TURMA_PK PRIMARY KEY ( Cod_turma ) ;

ALTER TABLE ALUNO 
    ADD CONSTRAINT ALUNO_DEPARTAMENTO_FK FOREIGN KEY 
    ( 
     Cod_departamento
    ) 
    REFERENCES DEPARTAMENTO 
    ( 
     Cod_departamento
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE CURSA 
    ADD CONSTRAINT CURSA_ALUNO_FK FOREIGN KEY 
    ( 
     Matricula
    ) 
    REFERENCES ALUNO 
    ( 
     Matricula
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE CURSA 
    ADD CONSTRAINT CURSA_TURMA_FK FOREIGN KEY 
    ( 
     Cod_turma
    ) 
    REFERENCES TURMA 
    ( 
     Cod_turma
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE DEPARTAMENTO 
    ADD CONSTRAINT DEPARTAMENTO_DIRETOR_FK FOREIGN KEY 
    ( 
     Cod_diretor
    ) 
    REFERENCES PROFESSOR 
    ( 
     Cod_professor
    ) 
    DEFERRABLE INITIALLY DEFERRED 
;

ALTER TABLE DEPARTAMENTO 
    ADD CONSTRAINT DEPARTAMENTO_FACULDADE_FK FOREIGN KEY 
    ( 
     Nome_faculdade
    ) 
    REFERENCES FACULDADE 
    ( 
     Nome_faculdade
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE DISCIPLINA 
    ADD CONSTRAINT DISCIPLINA_DEPARTAMENTO_FK FOREIGN KEY 
    ( 
     Cod_departamento
    ) 
    REFERENCES DEPARTAMENTO 
    ( 
     Cod_departamento
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE FACULDADE 
    ADD CONSTRAINT FACULDADE_REITOR_FK FOREIGN KEY 
    ( 
     Cod_reitor
    ) 
    REFERENCES PROFESSOR 
    ( 
     Cod_professor
    ) 
    DEFERRABLE INITIALLY DEFERRED 
;

ALTER TABLE PROFESSOR 
    ADD CONSTRAINT PROFESSOR_DEPARTAMENTO_FK FOREIGN KEY 
    ( 
     Cod_departamento
    ) 
    REFERENCES DEPARTAMENTO 
    ( 
     Cod_departamento
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE TURMA 
    ADD CONSTRAINT TURMA_DISCIPLINA_FK FOREIGN KEY 
    ( 
     Cod_disciplina
    ) 
    REFERENCES DISCIPLINA 
    ( 
     Cod_disciplina
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE TURMA 
    ADD CONSTRAINT TURMA_PROFESSOR_FK FOREIGN KEY 
    ( 
     Cod_professor
    ) 
    REFERENCES PROFESSOR 
    ( 
     Cod_professor
    ) 
    NOT DEFERRABLE 
;



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             7
-- CREATE INDEX                             0
-- ALTER TABLE                             21
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0

```

**9.11 Considere o projeto ER para o banco de dados COMPRA_CATALOGO, modelado com uma ferramenta como ERwin ou Rational Rose no Exercício de Laboratório 3.32. Utilizando o recurso de geração de esquemas SQL da ferramenta de modelagem, gere o esquema SQL para um banco de dados Oracle.**

```sql
-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-12-06 12:40:48 BRT
--   site:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE CLIENTE 
    ( 
     Numero_cliente NUMBER (10)  NOT NULL , 
     Primeiro_nome  VARCHAR2 (100 CHAR) , 
     Nome_meio      VARCHAR2 (100 CHAR) , 
     Ultimo_nome    VARCHAR2 (100 CHAR) , 
     CEP            VARCHAR2 (9 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE CLIENTE 
    ADD CONSTRAINT CLIENTE_PK PRIMARY KEY ( Numero_cliente ) ;

CREATE TABLE CONTEM 
    ( 
     Numero_pedido     NUMBER (10)  NOT NULL , 
     Numero_peca       NUMBER (10)  NOT NULL , 
     Quantidade_pedida NUMBER (10) 
    ) 
    LOGGING 
;

ALTER TABLE CONTEM 
    ADD CONSTRAINT CONTEM_PK PRIMARY KEY ( Numero_pedido, Numero_peca ) ;

CREATE TABLE FUNCIONARIO 
    ( 
     Numero_funcionario NUMBER (10)  NOT NULL , 
     Primeiro_nome      VARCHAR2 (100 CHAR) , 
     Nome_meio          VARCHAR2 (100 CHAR) , 
     Ultimo_nome        VARCHAR2 (100 CHAR) , 
     CEP                VARCHAR2 (9 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE FUNCIONARIO 
    ADD CONSTRAINT FUNCIONARIO_PK PRIMARY KEY ( Numero_funcionario ) ;

CREATE TABLE PECA 
    ( 
     Numero_peca     NUMBER (10)  NOT NULL , 
     Nome_peca       VARCHAR2 (150 CHAR) , 
     Quantidade_peca NUMBER (10) , 
     Preco           NUMBER (12,2) 
    ) 
    LOGGING 
;

ALTER TABLE PECA 
    ADD CONSTRAINT PECA_PK PRIMARY KEY ( Numero_peca ) ;

CREATE TABLE PEDIDO 
    ( 
     Numero_pedido         NUMBER (10)  NOT NULL , 
     Data_recebimento      DATE , 
     Data_entrega_estimada DATE , 
     Data_entrega          DATE , 
     Numero_cliente        NUMBER (10)  NOT NULL , 
     Numero_funcionario    NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_PK PRIMARY KEY ( Numero_pedido ) ;

ALTER TABLE CONTEM 
    ADD CONSTRAINT CONTEM_PECA_FK FOREIGN KEY 
    ( 
     Numero_peca
    ) 
    REFERENCES PECA 
    ( 
     Numero_peca
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE CONTEM 
    ADD CONSTRAINT CONTEM_PEDIDO_FK FOREIGN KEY 
    ( 
     Numero_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     Numero_pedido
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_CLIENTE_FK FOREIGN KEY 
    ( 
     Numero_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     Numero_cliente
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_FUNCIONARIO_FK FOREIGN KEY 
    ( 
     Numero_funcionario
    ) 
    REFERENCES FUNCIONARIO 
    ( 
     Numero_funcionario
    ) 
    NOT DEFERRABLE 
;



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             5
-- CREATE INDEX                             0
-- ALTER TABLE                              9
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
```

**9.12 Considere o projeto ER para o banco de dados REVISAO_CONFERENCIA, modelado com uma ferramenta como ERwin ou Rational Rose no Exercício de Laboratório 3.34. Utilizando o recurso de geração de esquemas SQL da ferramenta de modelagem, gere o esquema SQL para um banco de dados Oracle.**

```sql
-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-12-06 12:49:35 BRT
--   site:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE ARTIGO 
    ( 
     Id_artigo               NUMBER (10)  NOT NULL , 
     Titulo                  VARCHAR2 (300 CHAR) , 
     Resumo                  CLOB , 
     Nome_arquivo_eletronico VARCHAR2 (255 CHAR) , 
     E_mail_autor_contato    VARCHAR2 (254 CHAR)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE ARTIGO 
    ADD CONSTRAINT PK_ARTIGO PRIMARY KEY ( Id_artigo ) ;

CREATE TABLE AUTOR 
    ( 
     E_mail    VARCHAR2 (254 CHAR)  NOT NULL , 
     Nome      VARCHAR2 (100 CHAR) , 
     Sobrenome VARCHAR2 (100 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE AUTOR 
    ADD CONSTRAINT PK_AUTOR PRIMARY KEY ( E_mail ) ;

CREATE TABLE AVALIA 
    ( 
     Id_artigo              NUMBER (10)  NOT NULL , 
     E_mail_revisor         VARCHAR2 (254 CHAR)  NOT NULL , 
     Merito_tecnico         NUMBER (2) , 
     Legibilidade           NUMBER (2) , 
     Originalidade          NUMBER (2) , 
     Relevancia_conferencia NUMBER (2) , 
     Recomendacao_geral     VARCHAR2 (100 CHAR) , 
     Comentario_comite      CLOB , 
     Comentario_autores     CLOB 
    ) 
    LOGGING 
;

ALTER TABLE AVALIA 
    ADD 
    CHECK (Merito_tecnico BETWEEN 1 AND 10) 
;

ALTER TABLE AVALIA 
    ADD 
    CHECK (Legibilidade BETWEEN 1 AND 10) 
;

ALTER TABLE AVALIA 
    ADD 
    CHECK (Originalidade BETWEEN 1 AND 10) 
;

ALTER TABLE AVALIA 
    ADD 
    CHECK (Relevancia_conferencia BETWEEN 1 AND 10) 
;

ALTER TABLE AVALIA 
    ADD CONSTRAINT PK_AVALIA PRIMARY KEY ( Id_artigo, E_mail_revisor ) ;

CREATE TABLE ESCREVE 
    ( 
     Id_artigo    NUMBER (10)  NOT NULL , 
     E_mail_autor VARCHAR2 (254 CHAR)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE ESCREVE 
    ADD CONSTRAINT PK_ESCREVE PRIMARY KEY ( Id_artigo, E_mail_autor ) ;

CREATE TABLE REVISOR 
    ( 
     E_mail          VARCHAR2 (254 CHAR)  NOT NULL , 
     Nome            VARCHAR2 (100 CHAR) , 
     Sobrenome       VARCHAR2 (100 CHAR) , 
     Afiliacao       VARCHAR2 (200 CHAR) , 
     Numero_telefone VARCHAR2 (30 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE REVISOR 
    ADD CONSTRAINT PK_REVISOR PRIMARY KEY ( E_mail ) ;

CREATE TABLE TOPICOS_INTERESSE 
    ( 
     E_mail_revisor   VARCHAR2 (254 CHAR)  NOT NULL , 
     Topico_interesse VARCHAR2 (200 CHAR)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE TOPICOS_INTERESSE 
    ADD CONSTRAINT PK_TOPICOS_INTERESSE PRIMARY KEY ( E_mail_revisor, Topico_interesse ) ;

ALTER TABLE ARTIGO 
    ADD CONSTRAINT FK_ARTIGO_AUTOR_CONTATO FOREIGN KEY 
    ( 
     E_mail_autor_contato
    ) 
    REFERENCES AUTOR 
    ( 
     E_mail
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE ARTIGO 
    ADD CONSTRAINT FK_ARTIGO_CONTATO_ESCREVE FOREIGN KEY 
    ( 
     Id_artigo,
     E_mail_autor_contato
    ) 
    REFERENCES ESCREVE 
    ( 
     Id_artigo,
     E_mail_autor
    ) 
    DEFERRABLE INITIALLY DEFERRED 
;

ALTER TABLE AVALIA 
    ADD CONSTRAINT FK_AVALIA_ARTIGO FOREIGN KEY 
    ( 
     Id_artigo
    ) 
    REFERENCES ARTIGO 
    ( 
     Id_artigo
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE AVALIA 
    ADD CONSTRAINT FK_AVALIA_REVISOR FOREIGN KEY 
    ( 
     E_mail_revisor
    ) 
    REFERENCES REVISOR 
    ( 
     E_mail
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE ESCREVE 
    ADD CONSTRAINT FK_ESCREVE_ARTIGO FOREIGN KEY 
    ( 
     Id_artigo
    ) 
    REFERENCES ARTIGO 
    ( 
     Id_artigo
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE ESCREVE 
    ADD CONSTRAINT FK_ESCREVE_AUTOR FOREIGN KEY 
    ( 
     E_mail_autor
    ) 
    REFERENCES AUTOR 
    ( 
     E_mail
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE TOPICOS_INTERESSE 
    ADD CONSTRAINT FK_TOPICOS_REVISOR FOREIGN KEY 
    ( 
     E_mail_revisor
    ) 
    REFERENCES REVISOR 
    ( 
     E_mail
    ) 
    NOT DEFERRABLE 
;



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             6
-- CREATE INDEX                             0
-- ALTER TABLE                             17
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
```

**9.13 Considere o projeto EER para o banco de dados DIARIO_NOTAS, modelado com uma ferramenta como ERwin ou Rational Rose no Exercício de Laboratório 4.28. Utilizando o recurso de geração de esquemas SQL da ferramenta de modelagem, gere o esquema SQL para um banco de dados Oracle.**

```sql
-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-12-06 12:51:39 BRT
--   site:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE ALUNO 
    ( 
     Id_aluno  NUMBER (10)  NOT NULL , 
     Nome      VARCHAR2 (100 CHAR) , 
     Sobrenome VARCHAR2 (100 CHAR) , 
     Email     VARCHAR2 (254 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE ALUNO 
    ADD CONSTRAINT PK_ALUNO PRIMARY KEY ( Id_aluno ) ;

CREATE TABLE COMPONENTE_AVALIACAO 
    ( 
     Numero_disciplina NUMBER (10)  NOT NULL , 
     Numero_secao      NUMBER (10)  NOT NULL , 
     Periodo           VARCHAR2 (20 CHAR)  NOT NULL , 
     Numero_componente NUMBER (10)  NOT NULL , 
     Nome              VARCHAR2 (150 CHAR) , 
     Max_pontos        NUMBER (10,2) , 
     Peso              NUMBER (10,4) 
    ) 
    LOGGING 
;

ALTER TABLE COMPONENTE_AVALIACAO 
    ADD CONSTRAINT PK_COMPONENTE_AVALIACAO PRIMARY KEY ( Numero_disciplina, Numero_secao, Periodo, Numero_componente ) ;

CREATE TABLE DISCIPLINA 
    ( 
     Numero_disciplina NUMBER (10)  NOT NULL , 
     Numero_secao      NUMBER (10)  NOT NULL , 
     Periodo           VARCHAR2 (20 CHAR)  NOT NULL , 
     Min_A             NUMBER (10,2) , 
     Min_B             NUMBER (10,2) , 
     Min_C             NUMBER (10,2) , 
     Min_D             NUMBER (10,2) , 
     Min_F             NUMBER (10,2) , 
     Id_professor      NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE DISCIPLINA 
    ADD CONSTRAINT PK_DISCIPLINA PRIMARY KEY ( Numero_disciplina, Numero_secao, Periodo ) ;

CREATE TABLE MATRICULADO 
    ( 
     Id_aluno          NUMBER (10)  NOT NULL , 
     Numero_disciplina NUMBER (10)  NOT NULL , 
     Numero_secao      NUMBER (10)  NOT NULL , 
     Periodo           VARCHAR2 (20 CHAR)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE MATRICULADO 
    ADD CONSTRAINT PK_MATRICULADO PRIMARY KEY ( Id_aluno, Numero_disciplina, Numero_secao, Periodo ) ;

CREATE TABLE OBTEM 
    ( 
     Id_aluno          NUMBER (10)  NOT NULL , 
     Numero_disciplina NUMBER (10)  NOT NULL , 
     Numero_secao      NUMBER (10)  NOT NULL , 
     Periodo           VARCHAR2 (20 CHAR)  NOT NULL , 
     Numero_componente NUMBER (10)  NOT NULL , 
     Pontos_ganhos     NUMBER (10,2) 
    ) 
    LOGGING 
;

ALTER TABLE OBTEM 
    ADD CONSTRAINT PK_OBTEM PRIMARY KEY ( Id_aluno, Numero_disciplina, Numero_secao, Periodo, Numero_componente ) ;

CREATE TABLE PROFESSOR 
    ( 
     Id_professor NUMBER (10)  NOT NULL , 
     Nome         VARCHAR2 (150 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE PROFESSOR 
    ADD CONSTRAINT PK_PROFESSOR PRIMARY KEY ( Id_professor ) ;

ALTER TABLE COMPONENTE_AVALIACAO 
    ADD CONSTRAINT FK_COMPONENTE_DISCIPLINA FOREIGN KEY 
    ( 
     Numero_disciplina,
     Numero_secao,
     Periodo
    ) 
    REFERENCES DISCIPLINA 
    ( 
     Numero_disciplina,
     Numero_secao,
     Periodo
    ) 
    ON DELETE CASCADE 
    NOT DEFERRABLE 
;

ALTER TABLE DISCIPLINA 
    ADD CONSTRAINT FK_DISCIPLINA_PROFESSOR FOREIGN KEY 
    ( 
     Id_professor
    ) 
    REFERENCES PROFESSOR 
    ( 
     Id_professor
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE MATRICULADO 
    ADD CONSTRAINT FK_MATRICULADO_ALUNO FOREIGN KEY 
    ( 
     Id_aluno
    ) 
    REFERENCES ALUNO 
    ( 
     Id_aluno
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE MATRICULADO 
    ADD CONSTRAINT FK_MATRICULADO_DISCIPLINA FOREIGN KEY 
    ( 
     Numero_disciplina,
     Numero_secao,
     Periodo
    ) 
    REFERENCES DISCIPLINA 
    ( 
     Numero_disciplina,
     Numero_secao,
     Periodo
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE OBTEM 
    ADD CONSTRAINT FK_OBTEM_ALUNO FOREIGN KEY 
    ( 
     Id_aluno
    ) 
    REFERENCES ALUNO 
    ( 
     Id_aluno
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE OBTEM 
    ADD CONSTRAINT FK_OBTEM_COMPONENTE FOREIGN KEY 
    ( 
     Numero_disciplina,
     Numero_secao,
     Periodo,
     Numero_componente
    ) 
    REFERENCES COMPONENTE_AVALIACAO 
    ( 
     Numero_disciplina,
     Numero_secao,
     Periodo,
     Numero_componente
    ) 
    NOT DEFERRABLE 
;



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             6
-- CREATE INDEX                             0
-- ALTER TABLE                             12
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
```

**9.14 Considere o projeto EER para o banco de dados LEILAO_ONLINE, modelado com uma ferramenta como ERwin ou Rational Rose no Exercício de Laboratório 4.29. Utilizando o recurso de geração de esquemas SQL da ferramenta de modelagem, gere o esquema SQL para um banco de dados Oracle.**

```sql
-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-12-06 12:53:28 BRT
--   site:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE AVALIACAO 
    ( 
     Id_transacao   NUMBER (10)  NOT NULL , 
     Tipo_avaliador VARCHAR2 (20 CHAR)  NOT NULL , 
     Pontuacao      NUMBER (10,2) , 
     Comentario     CLOB 
    ) 
    LOGGING 
;

ALTER TABLE AVALIACAO 
    ADD CONSTRAINT PK_AVALIACAO PRIMARY KEY ( Id_transacao, Tipo_avaliador ) ;

CREATE TABLE CLASSIFICACAO 
    ( 
     Id_classificacao     NUMBER (10)  NOT NULL , 
     Nome                 VARCHAR2 (150 CHAR) , 
     Id_classificacao_pai NUMBER (10) 
    ) 
    LOGGING 
;

ALTER TABLE CLASSIFICACAO 
    ADD CONSTRAINT PK_CLASSIFICACAO PRIMARY KEY ( Id_classificacao ) ;

CREATE TABLE COMPRADOR 
    ( 
     Id_membro        NUMBER (10)  NOT NULL , 
     Endereco_entrega VARCHAR2 (300 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE COMPRADOR 
    ADD CONSTRAINT PK_COMPRADOR PRIMARY KEY ( Id_membro ) ;

CREATE TABLE ITEM 
    ( 
     Id_item          NUMBER (10)  NOT NULL , 
     Titulo           VARCHAR2 (200 CHAR) , 
     Descricao        CLOB , 
     Preco_inicial    NUMBER (14,2) , 
     Incremento_lance NUMBER (14,2) , 
     Data_inicial     DATE , 
     Data_final       DATE , 
     Id_vendedor      NUMBER (10)  NOT NULL , 
     Id_classificacao NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE ITEM 
    ADD CONSTRAINT PK_ITEM PRIMARY KEY ( Id_item ) ;

CREATE TABLE LANCE 
    ( 
     Id_lance     NUMBER (10)  NOT NULL , 
     Preco        NUMBER (14,2) , 
     Data_hora    TIMESTAMP , 
     Id_comprador NUMBER (10)  NOT NULL , 
     Id_item      NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE LANCE 
    ADD CONSTRAINT PK_LANCE PRIMARY KEY ( Id_lance ) ;

CREATE TABLE MEMBRO 
    ( 
     Id_membro            NUMBER (10)  NOT NULL , 
     Email                VARCHAR2 (254 CHAR) , 
     Nome                 VARCHAR2 (150 CHAR) , 
     Senha                VARCHAR2 (255 CHAR) , 
     Endereco_residencial VARCHAR2 (300 CHAR) , 
     Telefone             VARCHAR2 (30 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE MEMBRO 
    ADD CONSTRAINT PK_MEMBRO PRIMARY KEY ( Id_membro ) ;

CREATE TABLE TRANSACAO 
    ( 
     Id_transacao     NUMBER (10)  NOT NULL , 
     Data_transacao   DATE , 
     Status           VARCHAR2 (40 CHAR) , 
     Id_lance         NUMBER (10)  NOT NULL , 
     Id_classificacao NUMBER (10)  NOT NULL 
    ) 
    LOGGING 
;

ALTER TABLE TRANSACAO 
    ADD CONSTRAINT PK_TRANSACAO PRIMARY KEY ( Id_transacao ) ;

ALTER TABLE TRANSACAO 
    ADD CONSTRAINT UQ_TRANSACAO_CLASS UNIQUE ( Id_classificacao ) ;

ALTER TABLE TRANSACAO 
    ADD CONSTRAINT UQ_TRANSACAO_LANCE UNIQUE ( Id_lance ) ;

CREATE TABLE VENDEDOR 
    ( 
     Id_membro             NUMBER (10)  NOT NULL , 
     Numero_conta          VARCHAR2 (40 CHAR) , 
     Numero_encaminhamento VARCHAR2 (40 CHAR) 
    ) 
    LOGGING 
;

ALTER TABLE VENDEDOR 
    ADD CONSTRAINT PK_VENDEDOR PRIMARY KEY ( Id_membro ) ;

ALTER TABLE AVALIACAO 
    ADD CONSTRAINT FK_AVALIACAO_TRANSACAO FOREIGN KEY 
    ( 
     Id_transacao
    ) 
    REFERENCES TRANSACAO 
    ( 
     Id_transacao
    ) 
    ON DELETE CASCADE 
    NOT DEFERRABLE 
;

ALTER TABLE CLASSIFICACAO 
    ADD CONSTRAINT FK_CLASS_PAI FOREIGN KEY 
    ( 
     Id_classificacao_pai
    ) 
    REFERENCES CLASSIFICACAO 
    ( 
     Id_classificacao
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE COMPRADOR 
    ADD CONSTRAINT FK_COMPRADOR_MEMBRO FOREIGN KEY 
    ( 
     Id_membro
    ) 
    REFERENCES MEMBRO 
    ( 
     Id_membro
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE ITEM 
    ADD CONSTRAINT FK_ITEM_CLASS FOREIGN KEY 
    ( 
     Id_classificacao
    ) 
    REFERENCES CLASSIFICACAO 
    ( 
     Id_classificacao
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE ITEM 
    ADD CONSTRAINT FK_ITEM_VENDEDOR FOREIGN KEY 
    ( 
     Id_vendedor
    ) 
    REFERENCES VENDEDOR 
    ( 
     Id_membro
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE LANCE 
    ADD CONSTRAINT FK_LANCE_COMPRADOR FOREIGN KEY 
    ( 
     Id_comprador
    ) 
    REFERENCES COMPRADOR 
    ( 
     Id_membro
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE LANCE 
    ADD CONSTRAINT FK_LANCE_ITEM FOREIGN KEY 
    ( 
     Id_item
    ) 
    REFERENCES ITEM 
    ( 
     Id_item
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE TRANSACAO 
    ADD CONSTRAINT FK_TRANSACAO_CLASS FOREIGN KEY 
    ( 
     Id_classificacao
    ) 
    REFERENCES CLASSIFICACAO 
    ( 
     Id_classificacao
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE TRANSACAO 
    ADD CONSTRAINT FK_TRANSACAO_LANCE FOREIGN KEY 
    ( 
     Id_lance
    ) 
    REFERENCES LANCE 
    ( 
     Id_lance
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE VENDEDOR 
    ADD CONSTRAINT FK_VENDEDOR_MEMBRO FOREIGN KEY 
    ( 
     Id_membro
    ) 
    REFERENCES MEMBRO 
    ( 
     Id_membro
    ) 
    NOT DEFERRABLE 
;



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             8
-- CREATE INDEX                             0
-- ALTER TABLE                             20
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
```
