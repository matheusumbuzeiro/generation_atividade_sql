-- ATIVIDADE 2
CREATE DATABASE e_commerce;

USE e_commerce;

CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT,
	nome VARCHAR(255) NOT NULL,
	fabricante VARCHAR(255),
    categoria VARCHAR(255),
	preco DECIMAL NOT NULL,
    estoque INT,
    PRIMARY KEY (id)
);

INSERT INTO tb_produtos(nome, fabricante, categoria, preco, estoque)
VALUES ("Iphone 17 128gb","APPLE", "celular", 5000.00, 16);
INSERT INTO tb_produtos(nome, fabricante, categoria, preco, estoque) 
VALUES ("Iphone 15 pro max 256gb","APPLE", "celular", 5500.00, 8);
INSERT INTO tb_produtos(nome, fabricante, categoria, preco, estoque)
VALUES ("Macbook Air 256gb","APPLE", "notebook", 4150.00, 9);
INSERT INTO tb_produtos(nome, fabricante, categoria, preco, estoque) 
VALUES ("Airpods 4","APPLE", "fone", 950.00, 48);
INSERT INTO tb_produtos(nome, fabricante, categoria, preco, estoque) 
VALUES ("Airpods PRO","APPLE", "fone", 1300.00, 33);
INSERT INTO tb_produtos(nome, fabricante, categoria, preco, estoque) 
VALUES ("Pencil 1","APPLE", "caneta", 450.00, 25);
INSERT INTO tb_produtos(nome, fabricante, categoria, preco, estoque) 
VALUES ("Ipad 11 64GB","APPLE", "tablet", 2500.00, 15);
INSERT INTO tb_produtos(nome, fabricante, categoria, preco, estoque) 
VALUES ("Apple Watch s9 45mm","APPLE", "relógio", 2900.00, 10);

SELECT * FROM tb_produtos; 
SELECT * FROM tb_produtos WHERE preco > 500;
SELECT * FROM tb_produtos WHERE preco < 500;
UPDATE tb_produtos SET preco = 1050.00 WHERE id = 4;