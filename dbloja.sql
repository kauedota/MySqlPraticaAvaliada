CREATE DATABASE db_loja;

USE db_loja;

CREATE TABLE tb_categoria (
	id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE tb_produto (
	id_produto BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    id_categoria BIGINT,
    PRIMARY KEY (id_produto),
    FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id)
);

INSERT INTO tb_categoria (nome) VALUES ("Informática");
INSERT INTO tb_categoria (nome) VALUES ("Eletrodomésticos");
INSERT INTO tb_categoria (nome) VALUES ("Móveis");
INSERT INTO tb_categoria (nome) VALUES ("Games");
INSERT INTO tb_categoria (nome) VALUES ("Escritório");


INSERT INTO tb_produto (nome, preco, id_categoria) VALUES ("Teclado", 120.00, 1);
INSERT INTO tb_produto (nome, preco, id_categoria) VALUES ("Mouse", 80.00, 1);
INSERT INTO tb_produto (nome, preco, id_categoria) VALUES ("Geladeira", 2500.00, 2);
INSERT INTO tb_produto (nome, preco, id_categoria) VALUES ("Sofá", 1500.00, 3);
INSERT INTO tb_produto (nome, preco, id_categoria) VALUES ("PlayStation 5", 4500.00, 4);
INSERT INTO tb_produto (nome, preco, id_categoria) VALUES ("Cadeira Gamer", 900.00, 4);
INSERT INTO tb_produto (nome, preco, id_categoria) VALUES ("Mesa de Escritório", 700.00, 5);
INSERT INTO tb_produto (nome, preco, id_categoria) VALUES ("Monitor", 800.00, 1);

SELECT * FROM tb_categoria;
SELECT * FROM tb_produto;

SELECT * FROM tb_produto ORDER BY preco;

UPDATE tb_produto SET preco = 1200.00 WHERE id_produto = 6;

DELETE FROM tb_produto WHERE id_produto = 8;

SELECT
tb_produto.nome AS nome,
tb_produto.preco,
tb_categoria.nome AS categoria
FROM tb_produto
INNER JOIN tb_categoria
ON tb_produto.id_categoria = tb_categoria.id;

