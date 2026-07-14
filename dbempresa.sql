CREATE DATABASE db_empresa;

USE db_empresa;

-- Criar a tabela de departamentos
CREATE TABLE tb_departamento (
	id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

-- Criar a tabela de funcionários
CREATE TABLE tb_funcionario (
    id_funcionario BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    id_departamento BIGINT,
    PRIMARY KEY (id_funcionario),
    FOREIGN KEY (id_departamento) REFERENCES tb_departamento(id)
);
 
 -- Funcionarios
INSERT INTO tb_funcionario (nome, salario, id_departamento) VALUES ("Carlos", 3500.00, 1);
INSERT INTO tb_funcionario (nome, salario, id_departamento) VALUES ("Ana", 4200.00, 2);
INSERT INTO tb_funcionario (nome, salario, id_departamento) VALUES ("Mariana", 2800.00, 3);
INSERT INTO tb_funcionario (nome, salario, id_departamento) VALUES ("João", 5000.00, 1);
INSERT INTO tb_funcionario (nome, salario, id_departamento) VALUES ("Fernanda", 3100.00, 4);
 
 
 -- Departamento
INSERT INTO tb_departamento (nome) VALUES ("Tecnologia");
INSERT INTO tb_departamento (nome) VALUES ("Recursos Humanos");
INSERT INTO tb_departamento (nome) VALUES ("Financeiro");
INSERT INTO tb_departamento (nome) VALUES ("Marketing");

-- Consultas
SELECT * FROM tb_funcionario;
SELECT * FROM tb_departamento;

-- Filtrar funcionários com salário maior que 3200
SELECT * FROM tb_funcionario WHERE salario >= 3200;

-- Atualizar salário de um funcionário
UPDATE tb_funcionario SET salario = 3400.00 WHERE id_departamento = 1;

-- Aqui eu deletei 2 funcionarios, porque ambos tinha o mesmo ID
DELETE FROM tb_funcionario WHERE id_departamento = 1;

-- Consulta relacionando funcionário e departamento (JOIN)
SELECT
	tb_funcionario.nome AS funcionario,
    tb_funcionario.salario,
    tb_departamento.nome AS departamento
FROM tb_funcionario
INNER JOIN tb_departamento
ON tb_funcionario.id_departamento = tb_departamento.id;    
    


