-- CRIA O BANCO DE DADOS
CREATE DATABASE db_farmacia_bem_estar;

-- REFERÊNCIA/SELECIONA O BANCO DE DADOS
USE db_farmacia_bem_estar;

-- CRIANDO A TABELA CATEGORIAS
CREATE TABLE tb_categorias(
	id INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

-- CADASTRAR DADOS DA TABELA CATEGORIAS
INSERT INTO tb_categorias (nome, descricao) VALUES
("Medicamentos", "Remédios em geral"),("Higiene", "Produtos de higiene pessoal"),("Cosméticos", "Beleza e estética"),("Vitaminas", "Suplementos"),("Infantil", "Produtos para crianças");

-- SELECIONAR OS DADOS
SELECT * FROM tb_categorias;

-- CRIANDO TABELA DE PRODUTOS
CREATE TABLE tb_produtos(
    id INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	preco DECIMAL(6,2) NOT NULL,
    quantidade INT NOT NULL,
	fabricante VARCHAR(255),
    categoriasid INT,
    
    FOREIGN KEY (categoriasid) REFERENCES tb_categorias(id)
);

INSERT INTO tb_produtos (nome, preco, quantidade, fabricante, categoriasid) VALUES
("Paracetamol", 12.50, 100, "EMS", 1),("Shampoo Anticaspa", 28.00, 50, "Clear", 2),("Vitamina C", 35.00, 40, "Centrum", 4),("Protetor Solar", 65.00, 30, "Neutrogena", 3),("Fralda Infantil", 48.00, 60, "Pampers", 5),("Amoxicilina", 55.00, 20, "Medley", 1),("Creme Facial", 75.00, 25, "Nivea", 3), ("Colônia Baby", 22.00, 35, "Johnson", 5);

-- PREÇO MAIOR QUE 50
SELECT * FROM tb_produtos WHERE preco > 50;
-- PRODUTOS ENTRE 5 E 60
SELECT * FROM tb_pizzas WHERE preco BETWEEN 5 AND 60;
-- PRODUTOS CONTENDO LETRA C
SELECT * FROM tb_pizzas WHERE nome LIKE "%C%";

SELECT tb_produtos.nome, tb_produtos.preco, tb_produtos.quantidade, tb_categorias.nome
FROM tb_produtos INNER JOIN tb_categorias 
ON tb_produtos.categoriasid = tb_categorias.id;

SELECT tb_produtos.nome, tb_produtos.preco, tb_categorias.nome
FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoriasid = tb_categorias.id
WHERE tb_categorias.nome = "Cosméticos";