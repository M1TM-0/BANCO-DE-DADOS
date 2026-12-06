-- Compra por catalogo - Oracle Database 21c
-- Modelo relacional derivado de Diagrama_Compra_Catalogo.svg.
-- Tipos de dados e tamanhos escolhidos para o mapeamento (nao definidos no ER).
-- Nome_completo foi decomposto em seus tres atributos simples.

CREATE TABLE FUNCIONARIO (
    Numero_funcionario NUMBER(10) NOT NULL,
    Primeiro_nome VARCHAR2(100 CHAR),
    Nome_meio VARCHAR2(100 CHAR),
    Ultimo_nome VARCHAR2(100 CHAR),
    CEP VARCHAR2(9 CHAR),
    CONSTRAINT FUNCIONARIO_PK PRIMARY KEY (Numero_funcionario)
);

CREATE TABLE CLIENTE (
    Numero_cliente NUMBER(10) NOT NULL,
    Primeiro_nome VARCHAR2(100 CHAR),
    Nome_meio VARCHAR2(100 CHAR),
    Ultimo_nome VARCHAR2(100 CHAR),
    CEP VARCHAR2(9 CHAR),
    CONSTRAINT CLIENTE_PK PRIMARY KEY (Numero_cliente)
);

CREATE TABLE PECA (
    Numero_peca NUMBER(10) NOT NULL,
    Nome_peca VARCHAR2(150 CHAR),
    Quantidade_peca NUMBER(10),
    Preco NUMBER(12,2),
    CONSTRAINT PECA_PK PRIMARY KEY (Numero_peca)
);

-- FAZ e RECEBE: relacionamentos 1:N, com participacao total de PEDIDO.
CREATE TABLE PEDIDO (
    Numero_pedido NUMBER(10) NOT NULL,
    Data_recebimento DATE,
    Data_entrega_estimada DATE,
    Data_entrega DATE,
    Numero_cliente NUMBER(10) NOT NULL,
    Numero_funcionario NUMBER(10) NOT NULL,
    CONSTRAINT PEDIDO_PK PRIMARY KEY (Numero_pedido)
);

-- CONTEM: relacionamento N:N com atributo Quantidade_pedida.
CREATE TABLE CONTEM (
    Numero_pedido NUMBER(10) NOT NULL,
    Numero_peca NUMBER(10) NOT NULL,
    Quantidade_pedida NUMBER(10),
    CONSTRAINT CONTEM_PK PRIMARY KEY (Numero_pedido, Numero_peca)
);

ALTER TABLE PEDIDO ADD CONSTRAINT PEDIDO_CLIENTE_FK
    FOREIGN KEY (Numero_cliente) REFERENCES CLIENTE (Numero_cliente);

ALTER TABLE PEDIDO ADD CONSTRAINT PEDIDO_FUNCIONARIO_FK
    FOREIGN KEY (Numero_funcionario) REFERENCES FUNCIONARIO (Numero_funcionario);

ALTER TABLE CONTEM ADD CONSTRAINT CONTEM_PEDIDO_FK
    FOREIGN KEY (Numero_pedido) REFERENCES PEDIDO (Numero_pedido);

ALTER TABLE CONTEM ADD CONSTRAINT CONTEM_PECA_FK
    FOREIGN KEY (Numero_peca) REFERENCES PECA (Numero_peca);

-- A participacao total de PEDIDO em CONTEM exige pelo menos uma peca
-- por pedido. Essa restricao nao e garantida apenas por PK/FK;
-- deve ser verificada por logica transacional complementar.
-- A obrigatoriedade dos demais atributos nao e indicada no diagrama.
