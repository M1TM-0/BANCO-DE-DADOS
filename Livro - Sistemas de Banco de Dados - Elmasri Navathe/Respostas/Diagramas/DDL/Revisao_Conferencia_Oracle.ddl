-- Revisao de conferencia - Oracle Database 21c
-- Tipos, tamanhos e nulabilidade de atributos comuns foram escolhidos para a importacao.

CREATE TABLE AUTOR (
    E_mail VARCHAR2(254 CHAR) NOT NULL,
    Nome VARCHAR2(100 CHAR),
    Sobrenome VARCHAR2(100 CHAR),
    CONSTRAINT PK_AUTOR PRIMARY KEY (E_mail)
);

CREATE TABLE REVISOR (
    E_mail VARCHAR2(254 CHAR) NOT NULL,
    Nome VARCHAR2(100 CHAR),
    Sobrenome VARCHAR2(100 CHAR),
    Afiliacao VARCHAR2(200 CHAR),
    Numero_telefone VARCHAR2(30 CHAR),
    CONSTRAINT PK_REVISOR PRIMARY KEY (E_mail)
);

CREATE TABLE ARTIGO (
    Id_artigo NUMBER(10) NOT NULL,
    Titulo VARCHAR2(300 CHAR),
    Resumo CLOB,
    Nome_arquivo_eletronico VARCHAR2(255 CHAR),
    E_mail_autor_contato VARCHAR2(254 CHAR) NOT NULL,
    CONSTRAINT PK_ARTIGO PRIMARY KEY (Id_artigo)
);

-- Topicos_interesse e atributo multivalorado de REVISOR.
CREATE TABLE TOPICOS_INTERESSE (
    E_mail_revisor VARCHAR2(254 CHAR) NOT NULL,
    Topico_interesse VARCHAR2(200 CHAR) NOT NULL,
    CONSTRAINT PK_TOPICOS_INTERESSE PRIMARY KEY (E_mail_revisor, Topico_interesse)
);

CREATE TABLE ESCREVE (
    Id_artigo NUMBER(10) NOT NULL,
    E_mail_autor VARCHAR2(254 CHAR) NOT NULL,
    CONSTRAINT PK_ESCREVE PRIMARY KEY (Id_artigo, E_mail_autor)
);

CREATE TABLE AVALIA (
    Id_artigo NUMBER(10) NOT NULL,
    E_mail_revisor VARCHAR2(254 CHAR) NOT NULL,
    Merito_tecnico NUMBER(2) CHECK (Merito_tecnico BETWEEN 1 AND 10),
    Legibilidade NUMBER(2) CHECK (Legibilidade BETWEEN 1 AND 10),
    Originalidade NUMBER(2) CHECK (Originalidade BETWEEN 1 AND 10),
    Relevancia_conferencia NUMBER(2) CHECK (Relevancia_conferencia BETWEEN 1 AND 10),
    Recomendacao_geral VARCHAR2(100 CHAR),
    Comentario_comite CLOB,
    Comentario_autores CLOB,
    CONSTRAINT PK_AVALIA PRIMARY KEY (Id_artigo, E_mail_revisor)
);

ALTER TABLE TOPICOS_INTERESSE ADD CONSTRAINT FK_TOPICOS_REVISOR FOREIGN KEY (E_mail_revisor) REFERENCES REVISOR (E_mail);
ALTER TABLE ESCREVE ADD CONSTRAINT FK_ESCREVE_ARTIGO FOREIGN KEY (Id_artigo) REFERENCES ARTIGO (Id_artigo);
ALTER TABLE ESCREVE ADD CONSTRAINT FK_ESCREVE_AUTOR FOREIGN KEY (E_mail_autor) REFERENCES AUTOR (E_mail);
ALTER TABLE AVALIA ADD CONSTRAINT FK_AVALIA_ARTIGO FOREIGN KEY (Id_artigo) REFERENCES ARTIGO (Id_artigo);
ALTER TABLE AVALIA ADD CONSTRAINT FK_AVALIA_REVISOR FOREIGN KEY (E_mail_revisor) REFERENCES REVISOR (E_mail);
ALTER TABLE ARTIGO ADD CONSTRAINT FK_ARTIGO_AUTOR_CONTATO FOREIGN KEY (E_mail_autor_contato) REFERENCES AUTOR (E_mail);

-- O autor de contato deve estar entre os autores do mesmo artigo.
-- A FK composta complementar e adiada ate COMMIT para permitir a insercao
-- de ARTIGO e ESCREVE na mesma transacao, apesar da dependencia circular.
ALTER TABLE ARTIGO ADD CONSTRAINT FK_ARTIGO_CONTATO_ESCREVE FOREIGN KEY (Id_artigo, E_mail_autor_contato) REFERENCES ESCREVE (Id_artigo, E_mail_autor) DEFERRABLE INITIALLY DEFERRED;

-- Restricoes complementares nao garantidas apenas por PK/FK:
-- cada artigo deve ter de dois a quatro revisores;
-- cada autor deve escrever ao menos um artigo.
-- Comentario_comite e reservado ao comite; Comentario_autores e destinado
-- aos autores. Implementar essa visibilidade por permissoes/views/aplicacao.
