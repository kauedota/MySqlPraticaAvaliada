# Exercícios de Banco de Dados – Generation Brasil

Este repositório contém três exercícios práticos de modelagem e manipulação de dados em **MySQL**, desenvolvidos como parte dos estudos de Banco de Dados.

---

## 📘 Exercício 1 – Sistema de Cursos e Alunos

### Objetivo
Criar um banco de dados para gerenciar cursos e alunos, com relacionamento entre eles.

### Estrutura
- **Banco:** `db_cursos`
- **Tabelas:**
  - `tb_cursos` (id, nome, carga_horaria)
  - `tb_alunos` (id, nome, idade, id_curso)

### Operações realizadas
1. Criação do banco e tabelas.  
2. Inserção de 10 cursos e 10 alunos.  
3. Listagem de registros.  
4. Filtro de alunos maiores de idade.  
5. Atualização de carga horária de curso.  
6. Remoção de aluno.  
7. Consulta com **JOIN** relacionando alunos e cursos.

### Exemplo de saída (JOIN)

Aluno: Ana Silva | Idade: 20 | Curso: Java | Carga Horária: 400 
Aluno: Carlos Souza | Idade: 17 | Curso: Python | Carga Horária: 300



---

## 📘 Exercício 2 – Sistema de Funcionários e Departamentos

### Objetivo
Criar um banco de dados para gerenciar funcionários e departamentos.

### Estrutura
- **Banco:** `db_empresa`
- **Tabelas:**
  - `tb_departamento` (id, nome)
  - `tb_funcionario` (id_funcionario, nome, salario, id_departamento)

### Operações realizadas
1. Criação do banco e tabelas.  
2. Inserção de departamentos e funcionários.  
3. Listagem de funcionários.  
4. Filtro por salário.  
5. Atualização de salário.  
6. Remoção de funcionário.  
7. Consulta com **JOIN** relacionando funcionários e departamentos.

### Exemplo de saída (JOIN)

Funcionário: Carlos | Salário: 3500.00 | Departamento: Tecnologia

Funcionário: Ana | Salário: 4200.00 | Departamento: Recursos Humanos



---

## 📘 Exercício 3 – Sistema de Produtos e Categorias

### Objetivo
Criar um banco de dados para gerenciar produtos e categorias.

### Estrutura
- **Banco:** `db_loja`
- **Tabelas:**
  - `tb_categoria` (id, nome)
  - `tb_produto` (id, nome, preco, id_categoria)

### Operações realizadas
1. Criação do banco e tabelas.  
2. Inserção de categorias e produtos.  
3. Listagem de produtos.  
4. Filtro por preço.  
5. Atualização de preço.  
6. Remoção de produto.  
7. Consulta com **JOIN** relacionando produtos e categorias.

### Exemplo de saída (JOIN)

Produto: Teclado | Preço: 120.00 | Categoria: Informática

Produto: Geladeira | Preço: 2500.00 | Categoria: Eletrodomésticos



---

## 🚀 Tecnologias utilizadas
- **MySQL Workbench**  
- **SQL (Structured Query Language)**  

---

## 📂 Organização
Cada exercício segue o mesmo padrão:
1. Criação do banco.  
2. Criação das tabelas.  
3. Inserção de registros.  
4. Operações de consulta, filtro, atualização e remoção.  
5. Consulta com **JOIN** para relacionar tabelas.  

---

✍️ Autor: *Kaue*  