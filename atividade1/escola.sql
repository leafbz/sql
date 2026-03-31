CREATE DATABASE escola;

USE escola;

CREATE TABLE pessoainstrutora(codigo INT PRIMARY KEY, nome VARCHAR(200) NOT NULL, endereco VARCHAR(500) NOT NULL, telefone VARCHAR(20) NOT NULL);

CREATE TABLE disciplina(codigo INT PRIMARY KEY, nome VARCHAR(200));

CREATE TABLE estudante(codigo INT PRIMARY KEY, nome VARCHAR(200) NOT NULL, endereco VARCHAR(500) NOT NULL, telefone VARCHAR(20) NOT NULL);

ALTER TABLE pessoainstrutora 
MODIFY nome nomepessoainstrutora VARCHAR(200);

ALTER TABLE disciplina 
MODIFY nome nomedisciplina VARCHAR(200);

ALTER TABLE estudante 
MODIFY nome nomeestudante VARCHAR(200);

INSERT INTO pessoainstrutora(codigo, nomepessoainstrutora, endereco, telefone)
VALUES(01, "Gabriel Claumann", "Rua X 567 Vila Mariana São Paulo", "1133678946");

INSERT INTO disciplina(codigo, nomedisciplina)
VALUES(01, "Controle de Wave e Rotação");

UPDATE pessoainstrutora SET telefone = "11987654321"
WHERE codigo = 01;

DELETE FROM disciplina
WHERE codigo = 01;

DROP TABLE pessoainstrutora;

DROP TABLE disciplina;

DROP TABLE estudante;

DROP DATABASE escola;