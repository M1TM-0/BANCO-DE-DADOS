-- Leilao online - Oracle Database 21c
-- Mapeamento do diagrama ER/EER fornecido.
-- Tipos, tamanhos e nulabilidade de atributos comuns foram escolhidos para a importacao.
-- Especializacao total e sobreposta de MEMBRO: opcao 8A.
-- Cada membro deve ser COMPRADOR, VENDEDOR ou ambos; exige restricao complementar.
-- CLASSIFICA e ORIGINA seguem as cardinalidades do SVG, inclusive a ligacao
-- de TRANSACAO a CLASSIFICACAO (nao a ITEM).

CREATE TABLE MEMBRO (
    Id_membro NUMBER(10) NOT NULL,
    Email VARCHAR2(254 CHAR),
    Nome VARCHAR2(150 CHAR),
    Senha VARCHAR2(255 CHAR),
    Endereco_residencial VARCHAR2(300 CHAR),
    Telefone VARCHAR2(30 CHAR),
    CONSTRAINT PK_MEMBRO PRIMARY KEY (Id_membro)
);

CREATE TABLE COMPRADOR (
    Id_membro NUMBER(10) NOT NULL,
    Endereco_entrega VARCHAR2(300 CHAR),
    CONSTRAINT PK_COMPRADOR PRIMARY KEY (Id_membro)
);

CREATE TABLE VENDEDOR (
    Id_membro NUMBER(10) NOT NULL,
    Numero_conta VARCHAR2(40 CHAR),
    Numero_encaminhamento VARCHAR2(40 CHAR),
    CONSTRAINT PK_VENDEDOR PRIMARY KEY (Id_membro)
);

CREATE TABLE CLASSIFICACAO (
    Id_classificacao NUMBER(10) NOT NULL,
    Nome VARCHAR2(150 CHAR),
    Id_classificacao_pai NUMBER(10),
    CONSTRAINT PK_CLASSIFICACAO PRIMARY KEY (Id_classificacao)
);

CREATE TABLE ITEM (
    Id_item NUMBER(10) NOT NULL,
    Titulo VARCHAR2(200 CHAR),
    Descricao CLOB,
    Preco_inicial NUMBER(14,2),
    Incremento_lance NUMBER(14,2),
    Data_inicial DATE,
    Data_final DATE,
    Id_vendedor NUMBER(10) NOT NULL,
    Id_classificacao NUMBER(10) NOT NULL,
    CONSTRAINT PK_ITEM PRIMARY KEY (Id_item)
);

CREATE TABLE LANCE (
    Id_lance NUMBER(10) NOT NULL,
    Preco NUMBER(14,2),
    Data_hora TIMESTAMP,
    Id_comprador NUMBER(10) NOT NULL,
    Id_item NUMBER(10) NOT NULL,
    CONSTRAINT PK_LANCE PRIMARY KEY (Id_lance)
);

CREATE TABLE TRANSACAO (
    Id_transacao NUMBER(10) NOT NULL,
    Data_transacao DATE,
    Status VARCHAR2(40 CHAR),
    Id_lance NUMBER(10) NOT NULL,
    Id_classificacao NUMBER(10) NOT NULL,
    CONSTRAINT PK_TRANSACAO PRIMARY KEY (Id_transacao),
    CONSTRAINT UQ_TRANSACAO_LANCE UNIQUE (Id_lance),
    CONSTRAINT UQ_TRANSACAO_CLASS UNIQUE (Id_classificacao)
);

-- AVALIACAO e entidade fraca: Tipo_avaliador e a chave parcial.
-- O losango duplo POSSUI liga AVALIACAO a TRANSACAO.
CREATE TABLE AVALIACAO (
    Id_transacao NUMBER(10) NOT NULL,
    Tipo_avaliador VARCHAR2(20 CHAR) NOT NULL,
    Pontuacao NUMBER(10,2),
    Comentario CLOB,
    CONSTRAINT PK_AVALIACAO PRIMARY KEY (Id_transacao, Tipo_avaliador)
);

ALTER TABLE COMPRADOR ADD CONSTRAINT FK_COMPRADOR_MEMBRO FOREIGN KEY (Id_membro) REFERENCES MEMBRO (Id_membro);
ALTER TABLE VENDEDOR ADD CONSTRAINT FK_VENDEDOR_MEMBRO FOREIGN KEY (Id_membro) REFERENCES MEMBRO (Id_membro);
ALTER TABLE CLASSIFICACAO ADD CONSTRAINT FK_CLASS_PAI FOREIGN KEY (Id_classificacao_pai) REFERENCES CLASSIFICACAO (Id_classificacao);
ALTER TABLE ITEM ADD CONSTRAINT FK_ITEM_VENDEDOR FOREIGN KEY (Id_vendedor) REFERENCES VENDEDOR (Id_membro);
ALTER TABLE ITEM ADD CONSTRAINT FK_ITEM_CLASS FOREIGN KEY (Id_classificacao) REFERENCES CLASSIFICACAO (Id_classificacao);
ALTER TABLE LANCE ADD CONSTRAINT FK_LANCE_COMPRADOR FOREIGN KEY (Id_comprador) REFERENCES COMPRADOR (Id_membro);
ALTER TABLE LANCE ADD CONSTRAINT FK_LANCE_ITEM FOREIGN KEY (Id_item) REFERENCES ITEM (Id_item);
ALTER TABLE TRANSACAO ADD CONSTRAINT FK_TRANSACAO_LANCE FOREIGN KEY (Id_lance) REFERENCES LANCE (Id_lance);
ALTER TABLE TRANSACAO ADD CONSTRAINT FK_TRANSACAO_CLASS FOREIGN KEY (Id_classificacao) REFERENCES CLASSIFICACAO (Id_classificacao);
ALTER TABLE AVALIACAO ADD CONSTRAINT FK_AVALIACAO_TRANSACAO FOREIGN KEY (Id_transacao) REFERENCES TRANSACAO (Id_transacao) ON DELETE CASCADE;

-- Restricoes complementares: no maximo duas avaliacoes por transacao.
-- O dominio de Tipo_avaliador nao foi especificado no SVG; se limitado a
-- COMPRADOR e VENDEDOR, um CHECK nesses dois valores garante esse limite.
-- A totalidade da especializacao tambem exige verificacao entre tabelas.
