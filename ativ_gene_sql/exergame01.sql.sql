-- CRIA O BANCO DE DADOS
CREATE DATABASE db_generation_game_online;

-- REFERÊNCIA/SELECIONA O BANCO DE DADOS
USE db_generation_game_online;

-- CRIANDO A TABELA CLASSES
CREATE TABLE tb_classes(
	id INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
    funcao VARCHAR(255) NOT NULL
);

-- CADASTRAR DADOS DA TABELA CATEGORIAS
INSERT INTO tb_classes (nome, funcao) VALUES
("Lutador","Combate corpo a corpo"),("Atirador","Ataque a distância"),("Rei das cartas","Ataque explosivo"),("Vampiro","Recupera energia"),("Assassino","Ataque fulminante"),("Sem alma","Recupera dano rápido");

-- SELECIONAR OS DADOS
SELECT * FROM tb_classes;

-- CRIANDO TABELA DE PERSONAGENS
CREATE TABLE tb_personagens(
    id INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	ataque INT NOT NULL,
    defesa INT NOT NULL,
	nivel INT NOT NULL,
    classesid INT,
    
    FOREIGN KEY (classesid) REFERENCES tb_classes(id)
);

INSERT INTO tb_personagens(nome, ataque, defesa, nivel, classesid) VALUES
("Yuri", 3000, 2400, 25, 1),("Riu", 1500, 2700, 20, 2),("Jack", 2300, 1900, 30, 3),("Mali", 1800, 3000, 28, 4),("Tura", 2850, 1200, 22, 1),("Tchoco", 2600, 1100, 18, 2),("Ciriu", 3100, 900, 27, 5),("Capo", 1900, 2400, 19, 3);

-- PERSONAGENS COM ATAQUE > 2000
SELECT * FROM tb_personagens WHERE ataque > 2000;
-- PERSONAGENS COM DEFESA ENTRE 1000 e 2000
SELECT * FROM tb_personagens WHERE defesa BETWEEN 1000 AND 2000;
-- NOME CONTENDO LETRA C
SELECT * FROM tb_personagens WHERE nome LIKE "%C%";

SELECT tb_personagens.nome, ataque, defesa, tb_classes.nome, tb_classes.funcao
FROM tb_personagens INNER JOIN tb_classes 
ON tb_personagens.classesid = tb_classes.id;

SELECT tb_personagens.nome, ataque, defesa, tb_classes.nome, tb_classes.funcao
FROM tb_personagens INNER JOIN tb_classes 
ON tb_personagens.classesid = tb_classes.id
WHERE tb_classes.nome = "Assassino";