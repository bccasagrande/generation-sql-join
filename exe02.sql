-- ============================================
-- ATIVIDADE 02 - Pizzaria
-- ============================================

CREATE DATABASE IF NOT EXISTS db_pizzaria_legal;
USE db_pizzaria_legal;

-- TABELA PAI: categorias
CREATE TABLE IF NOT EXISTS tb_categorias (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    descricao VARCHAR(255)
);

-- TABELA FILHA: pizzas (tem FK para tb_categorias)
CREATE TABLE IF NOT EXISTS tb_pizzas (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    nome         VARCHAR(100)  NOT NULL,
    preco        DECIMAL(10,2) NOT NULL,
    tamanho      VARCHAR(30)   NOT NULL,
    ingredientes VARCHAR(255),
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- Inserindo 5 categorias
INSERT INTO tb_categorias (nome, descricao) VALUES
('Salgada',     'Pizzas com recheios salgados tradicionais'),
('Doce',        'Pizzas com recheios doces'),
('Vegana',      'Pizzas sem ingredientes de origem animal'),
('Especial',    'Pizzas premium com ingredientes importados'),
('Sem Glúten',  'Pizzas com massa sem glúten');

-- Inserindo 8 pizzas com categoria_id preenchido
INSERT INTO tb_pizzas (nome, preco, tamanho, ingredientes, categoria_id) VALUES
('Margherita',        39.90, 'Média',  'Molho, mussarela, manjericão',          1),
('Calabresa',         45.00, 'Grande', 'Molho, calabresa, cebola',              1),
('Quatro Queijos',    65.00, 'Grande', 'Molho, mussarela, parmesão, gorgonzola',4),
('Chocolate',         55.00, 'Média',  'Nutella, morango, leite condensado',    2),
('Banana Nevada',     48.00, 'Média',  'Banana, canela, açúcar, leite condensado',2),
('Vegana Primavera',  52.00, 'Grande', 'Molho, cogumelo, tomate, rúcula',       3),
('Trufada',           98.00, 'Grande', 'Molho trufado, cogumelo, parmesão',     4),
('Sem Glúten Frango', 59.00, 'Média',  'Frango, catupiry, milho',               5);

-- SELECT 1: pizzas com valor MAIOR que R$ 45,00
SELECT * FROM tb_pizzas
WHERE preco > 45.00;

-- SELECT 2: pizzas com valor ENTRE R$ 50,00 e R$ 100,00
SELECT * FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00;

-- SELECT 3: pizzas com a letra M no nome (LIKE)
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

-- SELECT 4: INNER JOIN - traz pizzas com o nome da categoria
SELECT tb_pizzas.nome AS pizza,
       tb_pizzas.preco,
       tb_categorias.nome AS categoria
FROM tb_pizzas
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id;

-- SELECT 5: INNER JOIN - apenas as pizzas DOCES (categoria_id = 2)
SELECT tb_pizzas.nome AS pizza,
       tb_pizzas.preco,
       tb_categorias.nome AS categoria
FROM tb_pizzas
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = 'Doce';

-- UPDATE: atualiza o preço da Margherita
UPDATE tb_pizzas
SET preco = 42.90
WHERE id = 1;