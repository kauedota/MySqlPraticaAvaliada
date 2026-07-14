CREATE DATABASE db_cursos;

USE db_cursos;

-- Tabela de cursos
CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    carga_horaria INT NOT NULL,
    PRIMARY KEY (id)
);

-- Tabela de alunos
CREATE TABLE tb_alunos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    idade INT NOT NULL,
    id_curso BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (id_curso) REFERENCES tb_cursos(id)
);

-- Cursos
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("Java", 400);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("Python", 300);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("MySql", 250);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("Service Now", 150);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("React", 100);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("Data Science", 100);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("Node.js", 100);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("HTML", 100);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("AWS", 100);
INSERT INTO tb_cursos (nome, carga_horaria) VALUES ("Inteligência Artificial", 100);

-- Alunos
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Ana Silva", 20, 1);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Carlos Souza", 17, 2);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Mariana Oliveira", 22, 3);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("João Santos", 19, 4);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Fernanda Costa", 18, 5);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Pedro Almeida", 21, 6);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Luiza Martins", 23, 7);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Rafael Gomes", 16, 8);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Beatriz Lima", 20, 9);
INSERT INTO tb_alunos (nome, idade, id_curso) VALUES ("Guilherme Rocha", 24, 10);

-- Consultas de teste
SELECT * FROM tb_cursos;
SELECT * FROM tb_alunos;

-- Filtrar os alunos maiores de idade
SELECT * FROM tb_alunos WHERE idade >= 18;

-- Mudar a carga horária de um curso
UPDATE tb_cursos SET carga_horaria = 500 WHERE id = 1;

-- Excluir um aluno pelo ID
DELETE FROM tb_alunos WHERE id = 3;

-- Consulta relacionando alunos e cursos (JOIN)
SELECT 
    tb_alunos.nome AS aluno, 
    tb_alunos.idade, 
    tb_cursos.nome AS curso, 
    tb_cursos.carga_horaria
FROM tb_alunos
INNER JOIN tb_cursos
ON tb_alunos.id_curso = tb_cursos.id;




