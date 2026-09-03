USE doagestao;

-- Listar todos os doadores
SELECT * FROM doadores;

-- Listar todas as categorias
SELECT * FROM categorias;

-- Listar os itens do estoque
SELECT * FROM itens;

-- Listar itens com suas categorias
SELECT
    i.id_item,
    i.nome AS item,
    i.quantidade,
    i.condicao,
    c.nome AS categoria
FROM itens i
INNER JOIN categorias c
    ON i.id_categoria = c.id_categoria;

-- Listar doações com seus respectivos doadores
SELECT
    d.id_doacao,
    d.data_doacao,
    do.nome AS doador,
    d.observacao
FROM doacoes d
INNER JOIN doadores do
    ON d.id_doador = do.id_doador;

-- Listar os itens de cada doação
SELECT
    d.id_doacao,
    do.nome AS doador,
    i.nome AS item,
    id.quantidade
FROM itens_doacao id
INNER JOIN doacoes d
    ON id.id_doacao = d.id_doacao
INNER JOIN doadores do
    ON d.id_doador = do.id_doador
INNER JOIN itens i
    ON id.id_item = i.id_item;

-- Consultar movimentações do estoque
SELECT
    m.id_movimentacao,
    i.nome AS item,
    m.tipo_movimentacao,
    m.quantidade,
    m.data_movimentacao
FROM movimentacoes m
INNER JOIN itens i
    ON m.id_item = i.id_item;

-- Atualizar quantidade de um item
UPDATE itens
SET quantidade = 25
WHERE id_item = 1;

-- Exemplo de remoção
-- DELETE FROM categorias WHERE id_categoria = 6;