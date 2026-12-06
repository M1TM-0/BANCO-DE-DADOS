-- Diario de notas - Oracle Database 21c
-- Os tres atributos sublinhados de DISCIPLINA foram tratados como PK composta.
-- Tipos, tamanhos e nulabilidade de atributos comuns foram escolhidos para a importacao.

CREATE TABLE PROFESSOR (
    Id_professor NUMBER(10) NOT NULL,
    Nome VARCHAR2(150 CHAR),
    CONSTRAINT PK_PROFESSOR PRIMARY KEY (Id_professor)
);

CREATE TABLE ALUNO (
    Id_aluno NUMBER(10) NOT NULL,
    Nome VARCHAR2(100 CHAR),
    Sobrenome VARCHAR2(100 CHAR),
    Email VARCHAR2(254 CHAR),
    CONSTRAINT PK_ALUNO PRIMARY KEY (Id_aluno)
);

CREATE TABLE DISCIPLINA (
    Numero_disciplina NUMBER(10) NOT NULL,
    Numero_secao NUMBER(10) NOT NULL,
    Periodo VARCHAR2(20 CHAR) NOT NULL,
    Min_A NUMBER(10,2),
    Min_B NUMBER(10,2),
    Min_C NUMBER(10,2),
    Min_D NUMBER(10,2),
    Min_F NUMBER(10,2),
    Id_professor NUMBER(10) NOT NULL,
    CONSTRAINT PK_DISCIPLINA PRIMARY KEY (Numero_disciplina, Numero_secao, Periodo)
);

-- COMPONENTE_AVALIACAO e entidade fraca, identificada por DISCIPLINA
-- e pela chave parcial Numero_componente.
CREATE TABLE COMPONENTE_AVALIACAO (
    Numero_disciplina NUMBER(10) NOT NULL,
    Numero_secao NUMBER(10) NOT NULL,
    Periodo VARCHAR2(20 CHAR) NOT NULL,
    Numero_componente NUMBER(10) NOT NULL,
    Nome VARCHAR2(150 CHAR),
    Max_pontos NUMBER(10,2),
    Peso NUMBER(10,4),
    CONSTRAINT PK_COMPONENTE_AVALIACAO PRIMARY KEY (Numero_disciplina, Numero_secao, Periodo, Numero_componente)
);

CREATE TABLE MATRICULADO (
    Id_aluno NUMBER(10) NOT NULL,
    Numero_disciplina NUMBER(10) NOT NULL,
    Numero_secao NUMBER(10) NOT NULL,
    Periodo VARCHAR2(20 CHAR) NOT NULL,
    CONSTRAINT PK_MATRICULADO PRIMARY KEY (Id_aluno, Numero_disciplina, Numero_secao, Periodo)
);

CREATE TABLE OBTEM (
    Id_aluno NUMBER(10) NOT NULL,
    Numero_disciplina NUMBER(10) NOT NULL,
    Numero_secao NUMBER(10) NOT NULL,
    Periodo VARCHAR2(20 CHAR) NOT NULL,
    Numero_componente NUMBER(10) NOT NULL,
    Pontos_ganhos NUMBER(10,2),
    CONSTRAINT PK_OBTEM PRIMARY KEY (Id_aluno, Numero_disciplina, Numero_secao, Periodo, Numero_componente)
);

ALTER TABLE DISCIPLINA ADD CONSTRAINT FK_DISCIPLINA_PROFESSOR FOREIGN KEY (Id_professor) REFERENCES PROFESSOR (Id_professor);
ALTER TABLE COMPONENTE_AVALIACAO ADD CONSTRAINT FK_COMPONENTE_DISCIPLINA FOREIGN KEY (Numero_disciplina, Numero_secao, Periodo) REFERENCES DISCIPLINA (Numero_disciplina, Numero_secao, Periodo) ON DELETE CASCADE;
ALTER TABLE MATRICULADO ADD CONSTRAINT FK_MATRICULADO_ALUNO FOREIGN KEY (Id_aluno) REFERENCES ALUNO (Id_aluno);
ALTER TABLE MATRICULADO ADD CONSTRAINT FK_MATRICULADO_DISCIPLINA FOREIGN KEY (Numero_disciplina, Numero_secao, Periodo) REFERENCES DISCIPLINA (Numero_disciplina, Numero_secao, Periodo);
ALTER TABLE OBTEM ADD CONSTRAINT FK_OBTEM_ALUNO FOREIGN KEY (Id_aluno) REFERENCES ALUNO (Id_aluno);
ALTER TABLE OBTEM ADD CONSTRAINT FK_OBTEM_COMPONENTE FOREIGN KEY (Numero_disciplina, Numero_secao, Periodo, Numero_componente) REFERENCES COMPONENTE_AVALIACAO (Numero_disciplina, Numero_secao, Periodo, Numero_componente);

-- Restricao complementar: cada DISCIPLINA deve possuir ao menos um componente.
-- O SVG nao estabelece explicitamente que OBTEM depende de MATRICULADO.
