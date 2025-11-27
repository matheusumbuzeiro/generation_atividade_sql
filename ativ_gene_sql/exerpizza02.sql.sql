-- CRIA O BANCO DE DADOS
CREATE DATABASE db_pizzaria_legal;

-- REFERÊNCIA/SELECIONA O BANCO DE DADOS
USE db_pizzaria_legal;

-- CRIANDO A TABELA CATEGORIAS
CREATE TABLE tb_categorias(
	id INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

-- CADASTRAR DADOS DA TABELA CATEGORIAS
INSERT INTO tb_categorias (nome, descricao) VALUES
("Doce","Pizzas doces e guloseimas"),("Salgada","Pizzas tradicionais salgadas"),("Completa","Pizzas da casa"),("Nobre","Ingredientes especiais"),("Vegetariana","Pizzas sem carne");

-- SELECIONAR OS DADOS
SELECT * FROM tb_categorias;

-- CRIANDO TABELA DE PIZZAS
CREATE TABLE tb_pizzas(
    id INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	preco DECIMAL(6,2) NOT NULL,
    tamanho VARCHAR(255) NOT NULL,
	ingredientes VARCHAR(255),
    categoriasid INT,
    
    FOREIGN KEY (categoriasid) REFERENCES tb_categorias(id)
);

INSERT INTO tb_pizzas (nome, preco, tamanho, ingredientes, categoriasid) VALUES
("Mussarela", 45.00, "Média", "Queijo e molho", 2),("Calabresa", 50.00, "Grande", "Calabresa e cebola", 2),("Frango com Catupiry", 65.00, "Grande", "Frango e catupiry", 3),("Chocolate", 55.00, "Média", "Chocolate", 1),("Romeu e Julieta", 60.00, "Média", "Goiabada e queijo", 1),("Marguerita", 48.00, "Média", "Manjericão e tomate", 5),("Camarão Especial", 95.00, "Grande", "Camarão e queijo", 4),("Moda da Casa", 75.00, "Grande", "Ingredientes especiais", 3);


-- PREÇO MAIOR QUE 45
SELECT * FROM tb_pizzas WHERE preco > 45;
-- PIZZAS ENTRE 50 E 100
SELECT * FROM tb_pizzas WHERE preco BETWEEN 50 AND 100;
-- PIZZAS CONTENDO LETRA M
SELECT * FROM tb_pizzas WHERE nome LIKE "%M%";

SELECT tb_pizzas.nome, tb_pizzas.preco, tb_pizzas.tamanho, tb_categorias.nome
FROM tb_pizzas INNER JOIN tb_categorias 
ON tb_pizzas.categoriasid = tb_categorias.id;

SELECT tb_pizzas.nome, tb_pizzas.preco, tb_pizzas.tamanho, tb_categorias.nome
FROM tb_pizzas INNER JOIN tb_categorias 
ON tb_pizzas.categoriasid = tb_categorias.id
WHERE tb_categorias.nome = "Nobre";