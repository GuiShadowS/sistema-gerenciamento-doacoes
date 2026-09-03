CREATE DATABASE IF NOT EXISTS doagestao;

USE doagestao;

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255)
);

CREATE TABLE doadores (
    id_doador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(150),
    data_cadastro DATE NOT NULL
);

CREATE TABLE itens (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT,
    quantidade INT NOT NULL DEFAULT 0,
    condicao VARCHAR(50),
    id_categoria INT NOT NULL,

    CONSTRAINT fk_item_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
);

CREATE TABLE doacoes (
    id_doacao INT AUTO_INCREMENT PRIMARY KEY,
    data_doacao DATE NOT NULL,
    observacao TEXT,
    id_doador INT NOT NULL,

    CONSTRAINT fk_doacao_doador
        FOREIGN KEY (id_doador)
        REFERENCES doadores(id_doador)
);

CREATE TABLE itens_doacao (
    id_item_doacao INT AUTO_INCREMENT PRIMARY KEY,
    quantidade INT NOT NULL,
    id_doacao INT NOT NULL,
    id_item INT NOT NULL,

    CONSTRAINT fk_item_doacao
        FOREIGN KEY (id_doacao)
        REFERENCES doacoes(id_doacao),

    CONSTRAINT fk_item_doacao_item
        FOREIGN KEY (id_item)
        REFERENCES itens(id_item)
);

CREATE TABLE movimentacoes (
    id_movimentacao INT AUTO_INCREMENT PRIMARY KEY,
    tipo_movimentacao VARCHAR(20) NOT NULL,
    quantidade INT NOT NULL,
    data_movimentacao DATETIME NOT NULL,
    observacao TEXT,
    id_item INT NOT NULL,

    CONSTRAINT fk_movimentacao_item
        FOREIGN KEY (id_item)
        REFERENCES itens(id_item)
);