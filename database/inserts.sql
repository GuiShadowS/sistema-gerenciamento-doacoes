USE doagestao;

INSERT INTO categorias (nome, descricao)
VALUES
('Roupas', 'Peças de vestuário recebidas como doação'),
('Calçados', 'Calçados recebidos como doação'),
('Brinquedos', 'Brinquedos destinados à doação'),
('Móveis', 'Móveis recebidos pela instituição'),
('Eletrodomésticos', 'Eletrodomésticos recebidos como doação'),
('Outros', 'Itens que não se enquadram nas categorias anteriores');

INSERT INTO doadores 
(nome, telefone, email, data_cadastro)
VALUES
('João da Silva', '(67) 99999-1111', 'joao@email.com', CURRENT_DATE),
('Maria Oliveira', '(67) 99999-2222', 'maria@email.com', CURRENT_DATE),
('Empresa Solidária', '(67) 99999-3333', 'contato@empresa.com', CURRENT_DATE);

INSERT INTO itens
(nome, descricao, quantidade, condicao, id_categoria)
VALUES
('Camiseta', 'Camiseta masculina tamanho M', 20, 'Bom', 1),
('Calça Jeans', 'Calça jeans tamanho 42', 10, 'Bom', 1),
('Tênis', 'Tênis adulto', 5, 'Bom', 2),
('Bicicleta infantil', 'Bicicleta para crianças', 2, 'Usado', 3),
('Mesa', 'Mesa de madeira', 3, 'Bom', 4);

INSERT INTO doacoes
(data_doacao, observacao, id_doador)
VALUES
(CURRENT_DATE, 'Doação de roupas e calçados', 1),
(CURRENT_DATE, 'Doação de brinquedos', 2),
(CURRENT_DATE, 'Doação de móveis', 3);

INSERT INTO itens_doacao
(quantidade, id_doacao, id_item)
VALUES
(20, 1, 1),
(10, 1, 2),
(5, 1, 3),
(2, 2, 4),
(3, 3, 5);

INSERT INTO movimentacoes
(tipo_movimentacao, quantidade, data_movimentacao, observacao, id_item)
VALUES
('Entrada', 20, NOW(), 'Entrada referente à doação recebida', 1),
('Entrada', 10, NOW(), 'Entrada referente à doação recebida', 2),
('Entrada', 5, NOW(), 'Entrada referente à doação recebida', 3),
('Entrada', 2, NOW(), 'Entrada referente à doação recebida', 4),
('Entrada', 3, NOW(), 'Entrada referente à doação recebida', 5);