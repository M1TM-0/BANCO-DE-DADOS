-- UNIVERSIDADE - modelo relacional para importacao no Oracle SQL Developer Data Modeler
-- Fonte: Diagrama_Universidade.svg (modelo ER).
-- Tipos, tamanhos e nulabilidade dos atributos nao-chave sao escolhas de implementacao.
-- Cod_departamento e Cod_disciplina foram escolhidos como PK; os nomes sao chaves alternativas.
-- Nomes compostos de ALUNO e Sala_de_aula de TURMA foram decompostos.
-- CURSA: cada TURMA deve ter pelo menos 5 alunos. Essa restricao interlinhas
-- nao e garantida por PK, FK, UNIQUE ou CHECK comuns; requer validacao adicional.

CREATE TABLE FACULDADE (
    Nome_faculdade      VARCHAR2(150 CHAR) NOT NULL,
    Telefone_faculdade  VARCHAR2(25 CHAR),
    Sala_faculdade      VARCHAR2(30 CHAR),
    Cod_reitor          NUMBER(10) NOT NULL,
    CONSTRAINT FACULDADE_PK PRIMARY KEY (Nome_faculdade),
    CONSTRAINT FACULDADE_REITOR_UK UNIQUE (Cod_reitor)
);

CREATE TABLE DEPARTAMENTO (
    Cod_departamento     NUMBER(10) NOT NULL,
    Nome_departamento    VARCHAR2(150 CHAR) NOT NULL,
    Telefone_departamento VARCHAR2(25 CHAR),
    Sala_departamento    VARCHAR2(30 CHAR),
    Nome_faculdade       VARCHAR2(150 CHAR) NOT NULL,
    Cod_diretor          NUMBER(10) NOT NULL,
    Data_inicio          DATE,
    CONSTRAINT DEPARTAMENTO_PK PRIMARY KEY (Cod_departamento),
    CONSTRAINT DEPARTAMENTO_NOME_UK UNIQUE (Nome_departamento),
    CONSTRAINT DEPARTAMENTO_DIRETOR_UK UNIQUE (Cod_diretor)
);

CREATE TABLE PROFESSOR (
    Cod_professor        NUMBER(10) NOT NULL,
    Nome_professor       VARCHAR2(150 CHAR),
    Pontuacao            NUMBER(12,2),
    Sala_professor       VARCHAR2(30 CHAR),
    Telefone_professor   VARCHAR2(25 CHAR),
    Cod_departamento     NUMBER(10) NOT NULL,
    CONSTRAINT PROFESSOR_PK PRIMARY KEY (Cod_professor)
);

CREATE TABLE DISCIPLINA (
    Cod_disciplina       NUMBER(10) NOT NULL,
    Nome_disciplina      VARCHAR2(150 CHAR) NOT NULL,
    Descricao            VARCHAR2(1000 CHAR),
    Creditos             NUMBER(4),
    Nivel                VARCHAR2(50 CHAR),
    Cod_departamento     NUMBER(10) NOT NULL,
    CONSTRAINT DISCIPLINA_PK PRIMARY KEY (Cod_disciplina),
    CONSTRAINT DISCIPLINA_NOME_UK UNIQUE (Nome_disciplina)
);

CREATE TABLE ALUNO (
    Matricula            VARCHAR2(20 CHAR) NOT NULL,
    Primeiro_nome        VARCHAR2(80 CHAR),
    Nome_meio            VARCHAR2(80 CHAR),
    Ultimo_nome          VARCHAR2(80 CHAR),
    Data_nascimento      DATE,
    Endereco             VARCHAR2(300 CHAR),
    Telefone_aluno       VARCHAR2(25 CHAR),
    Curso                VARCHAR2(150 CHAR),
    Cod_departamento     NUMBER(10),
    CONSTRAINT ALUNO_PK PRIMARY KEY (Matricula)
);

CREATE TABLE TURMA (
    Cod_turma            NUMBER(10) NOT NULL,
    Numero_turma         NUMBER(10),
    Numero_sala          VARCHAR2(30 CHAR),
    Predio               VARCHAR2(100 CHAR),
    Ano                  NUMBER(4),
    Horario_semanal      VARCHAR2(200 CHAR),
    Cod_disciplina       NUMBER(10) NOT NULL,
    Cod_professor        NUMBER(10) NOT NULL,
    CONSTRAINT TURMA_PK PRIMARY KEY (Cod_turma)
);

CREATE TABLE CURSA (
    Matricula            VARCHAR2(20 CHAR) NOT NULL,
    Cod_turma            NUMBER(10) NOT NULL,
    Nota                 NUMBER(5,2),
    CONSTRAINT CURSA_PK PRIMARY KEY (Matricula, Cod_turma)
);

-- As FKs sao declaradas depois de todas as tabelas devido as referencias ciclicas.
-- As duas FKs abaixo sao adiaveis para permitir inserir faculdade, departamento
-- e professor na mesma transacao, preservando as participacoes obrigatorias.
ALTER TABLE FACULDADE ADD CONSTRAINT FACULDADE_REITOR_FK
    FOREIGN KEY (Cod_reitor) REFERENCES PROFESSOR (Cod_professor)
    DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE DEPARTAMENTO ADD CONSTRAINT DEPARTAMENTO_DIRETOR_FK
    FOREIGN KEY (Cod_diretor) REFERENCES PROFESSOR (Cod_professor)
    DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE DEPARTAMENTO ADD CONSTRAINT DEPARTAMENTO_FACULDADE_FK
    FOREIGN KEY (Nome_faculdade) REFERENCES FACULDADE (Nome_faculdade);

ALTER TABLE PROFESSOR ADD CONSTRAINT PROFESSOR_DEPARTAMENTO_FK
    FOREIGN KEY (Cod_departamento) REFERENCES DEPARTAMENTO (Cod_departamento);

ALTER TABLE DISCIPLINA ADD CONSTRAINT DISCIPLINA_DEPARTAMENTO_FK
    FOREIGN KEY (Cod_departamento) REFERENCES DEPARTAMENTO (Cod_departamento);

ALTER TABLE ALUNO ADD CONSTRAINT ALUNO_DEPARTAMENTO_FK
    FOREIGN KEY (Cod_departamento) REFERENCES DEPARTAMENTO (Cod_departamento);

ALTER TABLE TURMA ADD CONSTRAINT TURMA_DISCIPLINA_FK
    FOREIGN KEY (Cod_disciplina) REFERENCES DISCIPLINA (Cod_disciplina);

ALTER TABLE TURMA ADD CONSTRAINT TURMA_PROFESSOR_FK
    FOREIGN KEY (Cod_professor) REFERENCES PROFESSOR (Cod_professor);

ALTER TABLE CURSA ADD CONSTRAINT CURSA_ALUNO_FK
    FOREIGN KEY (Matricula) REFERENCES ALUNO (Matricula);

ALTER TABLE CURSA ADD CONSTRAINT CURSA_TURMA_FK
    FOREIGN KEY (Cod_turma) REFERENCES TURMA (Cod_turma);
