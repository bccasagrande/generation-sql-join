-- ============================================
-- ATIVIDADE 03 - Farmácia
-- ============================================

CREATE DATABASE IF NOT EXISTS db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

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
    estoque      INT           NOT NULL,
    validade     DATE          NOT NULL,
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- Inserindo 5 categorias
INSERT INTO tb_categorias (nome, descricao) VALUES
('Medicamentos',  'Remédios e medicamentos em geral'),
('Cosméticos',    'Produtos de beleza e cuidados pessoais'),
('Suplementos',   'Vitaminas e suplementos alimentares'),
('Higiene',       'Produtos de higiene pessoal'),
('Infantil',      'Produtos voltados para crianças');

-- Inserindo 8 produtos com categoria_id preenchido
INSERT INTO tb_produtos (nome, preco, estoque, validade, categoria_id) VALUES
('Dipirona 500mg',      8.90,  200, '2026-01-01', 1),
('Creme Hidratante',   32.50,   80, '2025-08-15', 2),
('Vitamina C 1g',      45.00,  150, '2025-12-01', 3),
('Shampoo Anticaspa',  22.90,  100, '2025-10-10', 4),
('Fralda Pampers G',   65.00,   60, '2026-06-01', 5),
('Protetor Solar FPS60',89.90,  90, '2025-09-30', 2),
('Colágeno em Pó',     110.00,  40, '2025-11-01', 3),
('Curativo Adesivo',    12.50, 300, '2027-01-01', 1);

-- SELECT 1: produtos com valor MAIOR que R$ 50,00
SELECT * FROM tb_produtos
WHERE preco > 50.00;

-- SELECT 2: produtos com valor ENTRE R$ 5,00 e R$ 60,00
SELECT * FROM tb_produtos
WHERE preco BETWEEN 5.00 AND 60.00;

-- SELECT 3: produtos com a letra C no nome (LIKE)
SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

-- SELECT 4: INNER JOIN - traz produtos com o nome da categoria
SELECT tb_produtos.nome AS produto,
       tb_produtos.preco,
       tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

-- SELECT 5: INNER JOIN - apenas os produtos COSMÉTICOS
SELECT tb_produtos.nome AS produto,
       tb_produtos.preco,
       tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = 'Cosméticos';

-- UPDATE: atualiza o estoque do Colágeno
UPDATE tb_produtos
SET estoque = 55
WHERE id = 7;