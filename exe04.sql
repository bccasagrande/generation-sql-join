-- ============================================
-- ATIVIDADE 04 - Açougue
-- ============================================

CREATE DATABASE IF NOT EXISTS db_cidade_das_carnes;
USE db_cidade_das_carnes;

-- TABELA PAI: categorias
CREATE TABLE IF NOT EXISTS tb_categorias (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    descricao VARCHAR(255)
);

-- TABELA FILHA: produtos (tem FK para tb_categorias)
CREATE TABLE IF NOT EXISTS tb_produtos (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    nome         VARCHAR(100)  NOT NULL,
    preco        DECIMAL(10,2) NOT NULL,
    peso_kg      DECIMAL(5,2)  NOT NULL,
    origem       VARCHAR(80),
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- Inserindo 5 categorias
INSERT INTO tb_categorias (nome, descricao) VALUES
('Bovinos',  'Carnes de boi e vaca'),
('Suínos',   'Carnes de porco'),
('Aves',     'Frango, pato, peru'),
('Embutidos','Linguiças, salames, presuntos'),
('Especiais','Cortes premium e importados');

-- Inserindo 8 produtos com categoria_id preenchido
INSERT INTO tb_produtos (nome, preco, peso_kg, origem, categoria_id) VALUES
('Picanha',          89.90, 1.20, 'Brasil',    1),
('Costela Bovina',   45.00, 2.00, 'Brasil',    1),
('Contra-filé',      62.00, 1.00, 'Brasil',    1),
('Linguiça Toscana', 28.50, 0.50, 'Brasil',    4),
('Frango Inteiro',   19.90, 1.80, 'Brasil',    3),
('Costelinha Suína', 38.00, 1.00, 'Brasil',    2),
('Wagyu A5',        350.00, 0.50, 'Japão',     5),
('Peito de Peru',    55.00, 1.20, 'Brasil',    3);

-- SELECT 1: produtos com valor MAIOR que R$ 50,00
SELECT * FROM tb_produtos
WHERE preco > 50.00;

-- SELECT 2: produtos com valor ENTRE R$ 50,00 e R$ 150,00
SELECT * FROM tb_produtos
WHERE preco BETWEEN 50.00 AND 150.00;

-- SELECT 3: produtos com a letra C no nome (LIKE)
SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

-- SELECT 4: INNER JOIN - traz produtos com o nome da categoria
SELECT tb_produtos.nome AS produto,
       tb_produtos.preco,
       tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

-- SELECT 5: INNER JOIN - apenas as AVES
SELECT tb_produtos.nome AS produto,
       tb_produtos.preco,
       tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = 'Aves';

-- UPDATE: atualiza o preço da Picanha
UPDATE tb_produtos
SET preco = 94.90
WHERE id = 1;