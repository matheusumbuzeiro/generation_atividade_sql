-- ATIVIDADE 1
CREATE DATABASE rh_empresa;

USE rh_empresa;

CREATE TABLE tb_funcionarios(
    id BIGINT AUTO_INCREMENT,
	nome VARCHAR(255) NOT NULL,
	cargo VARCHAR(255),
	salario DECIMAL NOT NULL,
    setor VARCHAR(255),
    PRIMARY KEY (id)
);

INSERT INTO tb_funcionarios(nome, cargo, salario, setor) 
VALUES ("Matheus Gabriel","Analista de RH", 2000.00, "Administrativo");
INSERT INTO tb_funcionarios(nome, cargo, salario, setor) 
VALUES ("Karen Gabriely","Deselvolvedor", 5000.00, "TI");
INSERT INTO tb_funcionarios(nome, cargo, salario, setor) 
VALUES ("Jussara Barbosa","Gerente", 10000.00, "Diretoria");
INSERT INTO tb_funcionarios(nome, cargo, salario, setor) 
VALUES ("Rene Primo","Estagiário", 1500.00, "Marketing");
INSERT INTO tb_funcionarios(nome, cargo, salario, setor) 
VALUES ("Michel Vinicius","CEO", 35000.00, "Geral");

SELECT * FROM tb_funcionarios; 
SELECT * FROM tb_funcionarios WHERE salario > 2000;
SELECT * FROM tb_funcionarios WHERE salario < 2000;
UPDATE tb_funcionarios SET salario = 2800.00 WHERE id = 1;